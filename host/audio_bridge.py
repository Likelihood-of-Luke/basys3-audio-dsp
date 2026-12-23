#!/usr/bin/env python3
"""Laptop side of the Basys3 UART audio DSP link.

The FPGA is a clock-agnostic sample-in/sample-out stage: every sample sent is
answered by exactly one processed sample. The laptop's audio clock paces the
whole system, so no resampling or drift correction is needed here.

Wire format (16-bit mono, 3 bytes per sample, 2 Mbaud 8N1):
    byte 0 : 1 0 0 0 0 0 s15 s14     (bit 7 set = frame start)
    byte 1 : 0 s13 .. s7
    byte 2 : 0 s6  .. s0

Modes:
    test   send random samples, check they come back bit-exact, report
           throughput and round-trip latency (no audio hardware needed)
    audio  stream the default (or chosen) input device through the FPGA to
           the output device in real time

Examples:
    python3 host/audio_bridge.py test
    python3 host/audio_bridge.py audio --rate 48000 --block 128
    python3 host/audio_bridge.py --list-devices

Requires: pyserial, numpy, and sounddevice (audio mode only).
"""

import argparse
import glob
import os
import queue
import sys
import threading
import time

import numpy as np
import serial
import serial.tools.list_ports

BAUD = 2_000_000
BYTES_PER_SAMPLE = 3
# colibri uart_tx sends 11 bit times per byte -> ~60.6 ksamples/s max
MAX_RATE = BAUD / (11 * BYTES_PER_SAMPLE)

FTDI_VID = 0x0403
FT2232_PID = 0x6010


# ---------------------------------------------------------------------------
# Framing
# ---------------------------------------------------------------------------

def encode(samples: np.ndarray) -> bytes:
    """int16 samples -> wire bytes."""
    u = samples.astype(np.int16).view(np.uint16).astype(np.uint32)
    out = np.empty((u.size, 3), dtype=np.uint8)
    out[:, 0] = 0x80 | (u >> 14)
    out[:, 1] = (u >> 7) & 0x7F
    out[:, 2] = u & 0x7F
    return out.tobytes()


class Deframer:
    """Stateful wire bytes -> int16 samples, resyncs on header bytes."""

    def __init__(self):
        self.pos = 0
        self.acc = 0
        self.sync_errors = 0

    def feed(self, data: bytes) -> np.ndarray:
        out = []
        for b in data:
            if b & 0x80:
                if self.pos != 0:
                    self.sync_errors += 1
                self.acc = (b & 0x03) << 14
                self.pos = 1
            elif self.pos == 1:
                self.acc |= (b & 0x7F) << 7
                self.pos = 2
            elif self.pos == 2:
                self.acc |= b & 0x7F
                self.pos = 0
                out.append(self.acc)
            else:
                self.sync_errors += 1
        return np.array(out, dtype=np.uint16).view(np.int16)


# ---------------------------------------------------------------------------
# Serial port helpers
# ---------------------------------------------------------------------------

def find_port() -> str:
    """Basys3 FT2232: interface 0 is JTAG, interface 1 is the UART."""
    ports = [p for p in serial.tools.list_ports.comports()
             if p.vid == FTDI_VID and p.pid == FT2232_PID]
    if not ports:
        sys.exit("No FT2232 found. Is the Basys3 plugged in? Use --port.")
    ports.sort(key=lambda p: p.device)
    # the UART is the second interface; on Linux usually the higher ttyUSB
    for p in ports:
        if p.location and p.location.endswith(".1"):
            return p.device
    return ports[-1].device


def check_latency_timer(port: str) -> None:
    name = os.path.basename(port)
    for path in glob.glob(f"/sys/bus/usb-serial/devices/{name}/latency_timer"):
        try:
            val = int(open(path).read().strip())
        except OSError:
            return
        if val > 1:
            print(f"warning: FTDI latency_timer is {val} ms (adds up to {val} ms per read).\n"
                  f"         For low latency run: echo 1 | sudo tee {path}",
                  file=sys.stderr)


def open_port(port: str) -> serial.Serial:
    ser = serial.Serial(port, BAUD, timeout=0.05, write_timeout=1)
    ser.reset_input_buffer()
    ser.reset_output_buffer()
    return ser


# ---------------------------------------------------------------------------
# Test mode
# ---------------------------------------------------------------------------

def run_test(ser: serial.Serial, n: int, block: int) -> int:
    rng = np.random.default_rng()
    tx = rng.integers(-32768, 32768, n, dtype=np.int16)
    tx[:6] = [0, -1, 32767, -32768, 0x5555, -0x5556]

    deframer = Deframer()
    rx_chunks = []
    rx_count = 0
    done = threading.Event()

    def reader():
        nonlocal rx_count
        deadline = None
        while not done.is_set():
            data = ser.read(4096)
            if data:
                s = deframer.feed(data)
                rx_chunks.append(s)
                rx_count += s.size
                deadline = None
                if rx_count >= n:
                    break
            elif tx_done.is_set():
                deadline = deadline or time.monotonic() + 1.0
                if time.monotonic() > deadline:
                    break

    # round-trip latency of a single sample on an idle link
    lat = []
    for _ in range(20):
        ser.reset_input_buffer()
        t0 = time.perf_counter()
        ser.write(encode(np.array([1234], dtype=np.int16)))
        got = b""
        while len(got) < 3 and time.perf_counter() - t0 < 1:
            got += ser.read(3 - len(got))
        if len(got) == 3:
            lat.append((time.perf_counter() - t0) * 1e3)
    if lat:
        print(f"single-sample round trip: median {np.median(lat):.2f} ms, "
              f"max {np.max(lat):.2f} ms ({len(lat)}/20 answered)")
    else:
        print("no answer from FPGA - check bitstream, port and baud rate")
        return 1

    ser.reset_input_buffer()
    tx_done = threading.Event()
    th = threading.Thread(target=reader, daemon=True)
    th.start()
    t0 = time.perf_counter()
    for i in range(0, n, block):
        ser.write(encode(tx[i:i + block]))
    ser.flush()
    tx_done.set()
    th.join(timeout=n / MAX_RATE + 5)
    done.set()
    dt = time.perf_counter() - t0

    rx = np.concatenate(rx_chunks) if rx_chunks else np.array([], dtype=np.int16)
    ok = rx.size == n and np.array_equal(rx, tx)
    print(f"bulk: sent {n}, received {rx.size} samples in {dt:.2f} s "
          f"({rx.size / dt / 1e3:.1f} ksamples/s, link max {MAX_RATE / 1e3:.1f})")
    print(f"sync errors: {deframer.sync_errors}")
    if not ok:
        m = min(rx.size, n)
        bad = np.nonzero(rx[:m] != tx[:m])[0]
        if bad.size:
            print(f"first mismatch at {bad[0]}: sent {tx[bad[0]]}, got {rx[bad[0]]}")
    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


# ---------------------------------------------------------------------------
# Audio mode
# ---------------------------------------------------------------------------

def run_audio(ser: serial.Serial, args) -> int:
    import sounddevice as sd

    if args.rate * 1.1 > MAX_RATE:
        sys.exit(f"{args.rate} Hz needs more than the UART can carry "
                 f"(~{MAX_RATE:.0f} samples/s); use 48000 or lower.")

    deframer = Deframer()
    tx_q: "queue.Queue[bytes]" = queue.Queue()
    # jitter buffer of returned samples
    rx_buf = np.zeros(0, dtype=np.int16)
    rx_lock = threading.Lock()
    prefill = args.block * args.prefill
    primed = False
    stats = {"underruns": 0}
    running = threading.Event()
    running.set()

    def writer():
        while running.is_set():
            try:
                ser.write(tx_q.get(timeout=0.1))
            except queue.Empty:
                pass

    def reader():
        nonlocal rx_buf
        while running.is_set():
            data = ser.read(4096)
            if data:
                s = deframer.feed(data)
                with rx_lock:
                    rx_buf = np.concatenate((rx_buf, s))

    def callback(indata, outdata, frames, _time, status):
        nonlocal rx_buf, primed
        if status:
            print(status, file=sys.stderr)
        tx_q.put(encode(indata[:, 0]))
        with rx_lock:
            if not primed and rx_buf.size >= prefill:
                primed = True
            if primed and rx_buf.size >= frames:
                outdata[:, 0] = rx_buf[:frames]
                rx_buf = rx_buf[frames:]
                return
            if primed:
                stats["underruns"] += 1
                primed = False
        outdata.fill(0)

    threading.Thread(target=writer, daemon=True).start()
    threading.Thread(target=reader, daemon=True).start()

    with sd.Stream(samplerate=args.rate, blocksize=args.block, dtype="int16",
                   channels=1, device=(args.input, args.output),
                   latency="low", callback=callback) as stream:
        lat_in, lat_out = stream.latency
        est = (lat_in + lat_out) * 1e3 + prefill / args.rate * 1e3
        print(f"streaming {args.rate} Hz mono through the FPGA, block {args.block}; "
              f"estimated latency ~{est:.0f} ms + USB. Ctrl-C to stop.")
        try:
            while True:
                time.sleep(1)
                with rx_lock:
                    depth = rx_buf.size
                print(f"\rjitter buffer {depth:5d} samples  underruns {stats['underruns']}  "
                      f"sync errors {deframer.sync_errors}   ", end="", flush=True)
        except KeyboardInterrupt:
            print()
    running.clear()
    return 0


# ---------------------------------------------------------------------------

def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("mode", nargs="?", choices=["test", "audio"], default="test")
    ap.add_argument("--port", help="serial port (default: auto-detect Basys3 UART)")
    ap.add_argument("--samples", type=int, default=48_000, help="test mode sample count")
    ap.add_argument("--rate", type=int, default=48_000, help="audio sample rate")
    ap.add_argument("--block", type=int, default=128, help="samples per block")
    ap.add_argument("--prefill", type=int, default=2,
                    help="audio jitter buffer prefill, in blocks")
    ap.add_argument("--input", default=None, help="input device (name or index)")
    ap.add_argument("--output", default=None, help="output device (name or index)")
    ap.add_argument("--list-devices", action="store_true")
    args = ap.parse_args()

    if args.list_devices:
        import sounddevice as sd
        print(sd.query_devices())
        return 0

    for attr in ("input", "output"):
        v = getattr(args, attr)
        if v is not None and v.isdigit():
            setattr(args, attr, int(v))

    port = args.port or find_port()
    print(f"using {port} at {BAUD} baud")
    check_latency_timer(port)
    with open_port(port) as ser:
        if args.mode == "test":
            return run_test(ser, args.samples, args.block)
        return run_audio(ser, args)


if __name__ == "__main__":
    sys.exit(main())

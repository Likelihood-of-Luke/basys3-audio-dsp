# basys3-audio-dsp

Real-time, bidirectional audio streaming between a laptop and a Digilent
Basys3, over the board's single micro-USB cable (FT2232 USB-UART). The FPGA
acts as a **clock-agnostic sample-in / sample-out DSP stage**: every sample
the laptop sends comes back processed, so the laptop's audio clock paces the
whole system. The FPGA has no audio clock, so there is no drift to correct.

```
laptop audio in ─► audio_bridge.py ─► USB-UART ─► RsRx ─► uart_rx ─► sample_deframer ─► dsp_stage ─► fifo ─► sample_framer ─► uart_tx ─► RsTx ─► USB-UART ─► audio_bridge.py ─► laptop audio out
```

`dsp_stage` is currently a registered feed-through. Replace its architecture
with your filter or other processing (see the contract at the top of
[src/dsp_stage.vhdl](src/dsp_stage.vhdl)).

## Link

| Parameter | Value |
|---|---|
| UART | 2 Mbaud 8N1, exact divider at 100 MHz |
| Samples | 16-bit signed, mono |
| Max sample rate | ~60 ksamples/s (colibri `uart_tx` uses 11 bit times per byte), so 48 kHz fits with headroom |

Wire format, 3 bytes per sample. Bit 7 marks the frame start, so a lost byte
costs one sample and the receiver resyncs immediately:

```
byte 0 : 1 0 0 0 0 0 s15 s14   (bits 6..2 reserved, send 0)
byte 1 : 0 s13 .. s7
byte 2 : 0 s6  .. s0
```

## Dependencies

- [colibri](https://gitlab.cern.ch/colibri/colibri) as a git submodule in
  `colibri/`, with its own UVVM and vhdl_style_guide submodules. Clone with:
  ```bash
  git clone --recursive https://github.com/Likelihood-of-Luke/basys3-audio-dsp.git
  ```
  or, in an existing clone, run `git submodule update --init --recursive`.
  colibri is imported per its readme: `utils/vivado/colibri.tcl` for Vivado,
  and the same files compiled into library `colibri` (VHDL-2008) for
  simulation. Used here: `uart`, `fifo`, `synchro`, `debouncer`,
  `powerup_reset`, `counter`, `heartbeat`. To develop against another colibri
  checkout, set `COLIBRI_PATH`. To move to a newer colibri:
  `git -C colibri pull origin master && git add colibri`, then rerun the sims.
- Vivado (tested with 2026.1), NVC + VUnit for simulation.
- Python 3 with `pip install -r host/requirements.txt`.

## Build

```bash
vivado -mode batch -source scripts/create_project.tcl    # creates vivado/basys3_audio.xpr
vivado -mode batch -source scripts/build_bitstream.tcl   # -> outputs/basys3_audio.bit
```

`RevisionControl/Scripts/build.tcl` is the project recreation script produced
by the Vivado revision-control flow. Run it from an empty directory:
`vivado -mode batch -source <repo>/RevisionControl/Scripts/build.tcl`.
It references sources in place (this repo's `src/`, `constr/` and the
`colibri/` submodule) and pins the colibri file list at export time. `scripts/create_project.tcl`
sources `colibri.tcl` directly, so it picks up colibri updates. Re-export
`RevisionControl/` after adding sources or changing project settings.
Two hand edits sit on top of the generated `project_settings.tcl`:
`AUTO_INCREMENTAL_CHECKPOINT` is set to `0` instead of `false`, and all VHDL
files are forced to VHDL-2008.

## Simulate

```bash
VUNIT_SIMULATOR=nvc python3 sim/run.py
```

The testbench drives RsRx with back-to-back UART bytes, the way the FT2232
delivers USB bursts, and checks that RsTx returns every sample bit-exact.
Tests: corner values, a 2000-sample burst (checks the FIFO absorbs the 10 vs
11 bit/byte rate difference), resync after stray or truncated bytes, and
48 kHz-paced sparse samples.

The same run also covers the filter testbenches in `sim/filter/` (plain VUnit
and UVVM, using UVVM from colibri's submodule).

## Filter work (in progress)

`src/filter/` holds FIR building blocks (systolic, even-symmetric systolic,
and a polyphase skeleton). They're compiled into the project and the sims but
not yet wired into `dsp_stage`. Before they can go into the DSP slot they need
a sample valid/clock enable (see the contract in `src/dsp_stage.vhdl`).
Their impulse tests don't pass yet.

## Style

RTL in `src/` and `sim/` follows colibri's VHDL style guide:

```bash
vsg -c colibri/vhdl_style_guide/colibri_vhdl_style.yaml vsg_file_list.yaml
```

The top-level port names follow the Digilent Basys-3 XDC (`clk`, `btnC`,
`RsRx`, `RsTx`, `led`). The port case and `_i`/`_o` suffix rules are waived
for that one port list with `vsg_off`/`vsg_on`. `src/filter/` and
`sim/filter/` aren't in the file list yet.

## Run on hardware

1. Program `outputs/basys3_audio.bit`. The board can stay on USB power
   (JP2 = USB).
2. Reduce the FTDI receive latency from the default 16 ms to 1 ms (the second
   ttyUSB is the UART):
   ```bash
   echo 1 | sudo tee /sys/bus/usb-serial/devices/ttyUSB1/latency_timer
   ```
3. Run a bit-exact loopback test (no audio hardware needed):
   ```bash
   python3 host/audio_bridge.py test
   ```
4. Stream live audio:
   ```bash
   python3 host/audio_bridge.py audio --rate 48000 --block 128
   ```

## LEDs

| LED | Meaning |
|---|---|
| LD0 | heartbeat |
| LD1 / LD2 | RX / TX activity |
| LD3 | framing error seen (sticky, cleared by BTNC) |
| LD4 | output FIFO overflow seen (sticky, cleared by BTNC) |
| LD15..LD8 | output FIFO fill level |

BTNC resets the design.

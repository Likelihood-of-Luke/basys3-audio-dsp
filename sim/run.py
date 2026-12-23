#!/usr/bin/env python3
"""VUnit runner for the basys3-audio-dsp testbenches.

Run with NVC:   VUNIT_SIMULATOR=nvc python3 sim/run.py
colibri is expected next to this repo (../colibri) or at $COLIBRI_PATH.
"""

import os
from pathlib import Path

from vunit import VUnit

ROOT = Path(__file__).resolve().parent.parent
COLIBRI = Path(os.environ.get("COLIBRI_PATH", ROOT.parent / "colibri")).resolve()

# colibri sources used by this design (compiled into library `colibri`)
COLIBRI_FILES = [
    "src/common/utils.vhdl",
    "src/common/types.vhdl",
    "src/common/counter.vhdl",
    "src/common/synchro.vhdl",
    "src/common/debouncer.vhdl",
    "src/comms/gearbox.vhdl",
    "src/memory/fifo.vhdl",
    "src/misc/powerup_reset.vhdl",
    "src/misc/heartbeat.vhdl",
    "src/io/uart/uart_rx.vhdl",
    "src/io/uart/uart_tx.vhdl",
    "src/io/uart/uart.vhdl",
]

vu = VUnit.from_argv(compile_builtins=False)
vu.add_vhdl_builtins()
vu.add_osvvm()

colibri = vu.add_library("colibri")
for f in COLIBRI_FILES:
    colibri.add_source_file(COLIBRI / f)

lib = vu.add_library("lib")
lib.add_source_files(ROOT / "src" / "*.vhdl")
lib.add_source_files(ROOT / "sim" / "*.vhdl")

vu.add_compile_option("nvc.a_flags", ["--relaxed"])
vu.set_sim_option("nvc.heap_size", "256m")
vu.set_sim_option("disable_ieee_warnings", True)

vu.main()

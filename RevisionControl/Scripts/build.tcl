#*******************************************************************************
# build.tcl - Project Recreation Script
# Generated: Wed Dec 23 13:07:52 2026
# Original Project: basys3_audio
#*******************************************************************************

set script_dir [file dirname [file normalize [info script]]]
set base_dir [file dirname $script_dir]
set proj_name basys3_audio

#─────────────────────────────────────────────────────────────────────────────────
# Step 1: Create Project
#─────────────────────────────────────────────────────────────────────────────────
create_project basys3_audio . -part xc7a35tcpg236-1 -force
catch {set_property ENABLE_LOGICAL_NOC_TOP {0} [current_project]}

#─────────────────────────────────────────────────────────────────────────────────
# Step 2: Add RTL Sources
#─────────────────────────────────────────────────────────────────────────────────
# Local sources — import into project for full portability
set rtl_files {}
catch {set rtl_files [glob $base_dir/Sources/RTL/*]}
if {[llength $rtl_files] > 0} {
    import_files $rtl_files
}

# Remote sources — referenced in-place at their original absolute location
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/utils.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/synchro.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/gearbox.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/counter.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/debouncer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/powerup_reset.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/io/uart/uart_rx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/io/uart/uart_tx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/io/uart/uart.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/sample_deframer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/dsp_stage.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/sample_framer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/heartbeat.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/basys3_audio_top.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/common.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/comparator.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/edge_detect.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/encoders.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/pipeline_buffer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/poly_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/pulse_stretcher.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/skid_buffer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/stream_buffer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/stream_buffer_generic.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/synchro_generic.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/synchro_handshake.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/synchro_pulse.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/synchro_reset.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/synchro_stream.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/common/types.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/bert.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/bit_shifter.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/cc_gearbox.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/crc.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/descrambler.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/packetizer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/scrambler.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/comms/slip_buffer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/endec/common_8b10b_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/endec/decode_8b10b.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/endec/encode_8b10b.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/endec/rle_decode.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/endec/rle_encode.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/memory_mapped/wb_ram.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_cdc.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_read.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_read_unaligned.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_write.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_write_unaligned.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_to_axis.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_width_converter.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/interfaces/stream/axis_to_avst.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/io/i2c/i2c_controller.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/io/jtag/jtag_serdes.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/io/spi/spi_master.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/io/spi/spi_slave.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/bicam.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/cc_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/cc_ram_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/fifo_pump.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/mem_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/muxed_ram_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/optimized/simple_dpram_altera.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/optimized/simple_dpram_xilinx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/optimized/true_dpram_altera.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/optimized/true_dpram_xilinx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/packet_cc_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/packet_cc_ram_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/packet_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/ram.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/ram_fifo_ctrl.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/ring_buffer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/rom.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/simple_dpram.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/simple_dpram_be.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/memory/true_dpram.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/be_add_lead.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/be_add_trail.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/be_remove_lead.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/be_remove_trail.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/frequency_counter.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/mmap_fifo.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/mmap_fifo_rx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/mmap_fifo_tx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/mmap_fifo_csr.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/mmap_fifo_csr_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/reg_utils.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/rxfifo_csr.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/rxfifo_csr_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/txfifo_csr.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/txfifo_csr_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/misc/stream_to_wbm.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/broadcaster.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/deinterleaver.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/header_add.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/header_remove.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/interleaver.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/packet_delay.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/packet_demux.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/packet/packet_join.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/pipes/arbiter.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/aurora_rx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/aurora_tx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/include/aurora_const_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/include/meta_buffer.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/optimized/aurora_opt_rx.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/optimized/channel_bond_opt.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/aurora_st_decoder.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/block_sync_fsm.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/cc_gearbox_up.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/channel_bond.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/gearbox_up.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/tx/aurora_st_encoder.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/filter/fir_pkg.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/filter/fir_generic_top.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/filter/fir_poly.vhdl}]]}
catch {add_files -quiet [file normalize [file join $base_dir {../src/filter/fir_syst_symm.vhdl}]]}

#─────────────────────────────────────────────────────────────────────────────────
# Step 3: Add Constraint Files
#─────────────────────────────────────────────────────────────────────────────────
set xdc_files {}
catch {set xdc_files [glob $base_dir/Sources/Constraints/*.xdc]}
# Include NoC constraints if present
catch {lappend xdc_files {*}[glob $base_dir/Sources/NoC/*.xdc]}
if {[llength $xdc_files] > 0} {
    import_files -fileset constrs_1 $xdc_files
}
# Remote constraints — referenced in-place at their original absolute location
catch {add_files -quiet -fileset constrs_1 [file normalize [file join $base_dir {../constr/basys3_audio.xdc}]]}


#─────────────────────────────────────────────────────────────────────────────────
# Step 4: Add Simulation Files
#─────────────────────────────────────────────────────────────────────────────────
set sim_files {}
catch {set sim_files [glob $base_dir/Sources/Simulation/*]}
if {[llength $sim_files] > 0} {
    import_files -fileset sim_1 $sim_files
}
# Remote simulation files — referenced in-place at their original absolute location
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/utils.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/synchro.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/gearbox.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/counter.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/debouncer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/powerup_reset.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/io/uart/uart_rx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/io/uart/uart_tx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/io/uart/uart.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/sample_deframer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/dsp_stage.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/sample_framer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/heartbeat.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/basys3_audio_top.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/common.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/comparator.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/edge_detect.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/encoders.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/pipeline_buffer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/poly_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/pulse_stretcher.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/skid_buffer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/stream_buffer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/stream_buffer_generic.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/synchro_generic.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/synchro_handshake.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/synchro_pulse.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/synchro_reset.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/synchro_stream.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/common/types.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/bert.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/bit_shifter.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/cc_gearbox.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/crc.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/descrambler.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/packetizer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/scrambler.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/comms/slip_buffer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/endec/common_8b10b_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/endec/decode_8b10b.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/endec/encode_8b10b.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/endec/rle_decode.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/endec/rle_encode.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/memory_mapped/wb_ram.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_cdc.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_read.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_read_unaligned.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_write.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_ram_write_unaligned.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_to_axis.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/avst_width_converter.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/interfaces/stream/axis_to_avst.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/io/i2c/i2c_controller.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/io/jtag/jtag_serdes.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/io/spi/spi_master.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/io/spi/spi_slave.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/bicam.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/cc_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/cc_ram_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/fifo_pump.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/mem_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/muxed_ram_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/optimized/simple_dpram_altera.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/optimized/simple_dpram_xilinx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/optimized/true_dpram_altera.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/optimized/true_dpram_xilinx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/packet_cc_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/packet_cc_ram_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/packet_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/ram.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/ram_fifo_ctrl.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/ring_buffer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/rom.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/simple_dpram.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/simple_dpram_be.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/memory/true_dpram.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/be_add_lead.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/be_add_trail.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/be_remove_lead.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/be_remove_trail.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/frequency_counter.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/mmap_fifo.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/mmap_fifo_rx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/mmap_fifo_tx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/mmap_fifo_csr.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/mmap_fifo_csr_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/reg_utils.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/rxfifo_csr.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/rxfifo_csr_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/txfifo_csr.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/mmap_fifo/vhdl_if/txfifo_csr_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/misc/stream_to_wbm.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/broadcaster.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/deinterleaver.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/header_add.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/header_remove.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/interleaver.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/packet_delay.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/packet_demux.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/packet/packet_join.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/pipes/arbiter.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/aurora_rx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/aurora_tx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/include/aurora_const_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/include/meta_buffer.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/optimized/aurora_opt_rx.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/optimized/channel_bond_opt.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/aurora_st_decoder.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/block_sync_fsm.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/cc_gearbox_up.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/channel_bond.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/rx/gearbox_up.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../colibri/src/proto/aurora_64b66b/tx/aurora_st_encoder.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/filter/fir_pkg.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/filter/fir_generic_top.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/filter/fir_poly.vhdl}]]}
catch {add_files -quiet -fileset sim_1 [file normalize [file join $base_dir {../src/filter/fir_syst_symm.vhdl}]]}


#─────────────────────────────────────────────────────────────────────────────────
# Step 5: Add Data Files (Memory init, config, etc.)
#─────────────────────────────────────────────────────────────────────────────────
proc _rc_collect_data_files {dir} {
    set files {}
    foreach path [glob -nocomplain -directory $dir *] {
        if {[file isdirectory $path]} {
            lappend files {*}[_rc_collect_data_files $path]
        } elseif {[file isfile $path]} {
            lappend files $path
        }
    }
    return $files
}
set data_files [_rc_collect_data_files [file join $base_dir Sources Data]]
if {[llength $data_files] > 0} {
    import_files $data_files
}
# Remote data files — referenced in-place at their original absolute location


#─────────────────────────────────────────────────────────────────────────────────
# Step 6: Recreate IP Cores
#─────────────────────────────────────────────────────────────────────────────────
set ip_tcls {}
catch {set ip_tcls [glob $base_dir/Sources/IP/*.tcl]}
foreach ip_tcl $ip_tcls {
    source $ip_tcl
}

# Create OOC synthesis runs for standalone IPs (outside Block Designs)
set standalone_ips [get_ips]
foreach ip $standalone_ips {
    set is_bd [get_property IS_BD_CONTEXT $ip]
    if {$is_bd ne "1" && $is_bd ne "true"} {
        catch {create_ip_run [get_ips [get_property NAME $ip]]}
    }
}

#─────────────────────────────────────────────────────────────────────────────────
# Step 7: Recreate Block Designs
# CRITICAL: BDC child BDs must be sourced BEFORE parent BDs that instantiate them.
# For DFX: RM Block Designs are skipped here — they are added to RM filesets in
#          Step 12 (dfx_define_partition) to prevent them from becoming independent BDs.
#─────────────────────────────────────────────────────────────────────────────────
proc _rc_source_bd_tcl {bd_tcl} {
    set fh [open $bd_tcl r]
    set txt [read $fh]
    close $fh
    set map {}
    foreach v [lsort -unique [regexp -all -inline {[A-Za-z0-9_.]+:[A-Za-z0-9_]+:[A-Za-z0-9_]+:[0-9]+(?:\.[0-9]+)*} $txt]] {
        if {[llength [get_ipdefs -quiet -all -filter "VLNV == $v"]] == 0} { continue }
        if {[llength [get_ipdefs -quiet -filter "VLNV == $v"]] > 0} { continue }
        lassign [split $v :] ven lib nam ver
        set cands [get_ipdefs -quiet -filter "VLNV =~ ${ven}:${lib}:${nam}:*"]
        if {[llength $cands] == 0} { continue }
        set newv [lindex [lsort -dictionary $cands] end]
        lappend map $v $newv
        puts "  WARNING: $v is not supported for part [get_property PART [current_project]]; using $newv in [file tail $bd_tcl]"
    }
    if {[llength $map] == 0} {
        uplevel \#0 [list source $bd_tcl]
        return
    }
    set tmp [file join [pwd] "_rc_patched_[file tail $bd_tcl]"]
    set fh [open $tmp w]
    puts -nonewline $fh [string map $map $txt]
    close $fh
    set rc [catch {uplevel \#0 [list source $tmp]} err opts]
    file delete -force $tmp
    if {$rc} { return -options $opts $err }
}

set _preserved_bd_names [list ]
set bd_tcls {}
catch {set bd_tcls [glob $base_dir/Sources/BD/*.tcl]}
foreach bd_tcl $bd_tcls {
    set bd_basename [file rootname [file tail $bd_tcl]]
    # Preserved BDs never get a Sources/BD/*.tcl written at export time (see
    # the add_files+.gen-restore path below), so this glob naturally never
    # sees them -- no skip needed here.
    set bd_is_rm_owned 0
    if {[info exists _rm_owned_bd_names]} {
        set bd_is_rm_owned [expr {[lsearch $_rm_owned_bd_names $bd_basename] >= 0}]
    }
    if {$bd_is_rm_owned} {
        puts "  Skipping BD (RM-owned): $bd_basename"
    } else {
        _rc_source_bd_tcl $bd_tcl
        if {[catch {validate_bd_design -force -design $bd_basename} _vbd_err]} {
            puts "  WARNING: validate_bd_design reported an error for $bd_basename: $_vbd_err"
            puts "  This is usually caused by locked/out-of-date IPs in the BD."
            puts "  On the ORIGINAL project: open_bd_design ${bd_basename}.bd; report_ip_status"
            puts "  then upgrade_ip the flagged IPs and re-run this export."
            puts "  NOTE: later commands (e.g. make_wrapper) may fail with 'failed due to"
            puts "  earlier errors' even though THIS is the real root cause."
        }
        catch {save_bd_design [get_bd_designs -quiet $bd_basename]}
    }
}
# Preserved BDs (remote cache mode): add_files their .bd restored from the cache
# in Step 1c, relying on the .gen restored there too to avoid regeneration.
# Step 1c already guarantees each preserved BD's source exists (it errors out
# the whole build otherwise), so no existence check is needed here.
array set _preserved_bd_rel_dir {}
foreach _bd_name $_preserved_bd_names {
    set _preserved_bd_src [file join ${proj_name}.srcs $_preserved_bd_rel_dir($_bd_name) "${_bd_name}.bd"]
    add_files -norecurse $_preserved_bd_src
    catch {generate_target all [get_files ${_bd_name}.bd]}
    catch {open_bd_design [get_files ${_bd_name}.bd]}
    catch {validate_bd_design -force -design $_bd_name}
    catch {save_bd_design [get_bd_designs -quiet $_bd_name]}
}

#─────────────────────────────────────────────────────────────────────────────────
# Step 8: Recreate Block Design wrappers (only if wrapper was present in project)
#─────────────────────────────────────────────────────────────────────────────────
# No BD wrappers were present in the original project - skipping

#─────────────────────────────────────────────────────────────────────────────────
# Step 9: Generate BD Targets and Create BD IP OOC Runs
# NOTE: Only operate on top-level user BDs from sources_1 fileset.
#       Nested sub-designs (e.g., inside Versal CIPS) are auto-generated by
#       their parent IP and MUST NOT be generated independently.
#       Using FILE_TYPE filter + .srcs path check to exclude them.
#─────────────────────────────────────────────────────────────────────────────────
set bd_files {}
catch {set bd_files [get_files -filter {FILE_TYPE == "Block Designs"} -of_objects [get_filesets sources_1]]}
foreach bd $bd_files {
    set bd_norm [file normalize $bd]
    # Skip nested sub-designs in .gen/ (auto-generated by parent IPs like Versal CIPS)
    if {[string match "*/.gen/*" $bd_norm]} {
        puts "  Skipping nested sub-design: [file tail $bd]"
        continue
    }
    # Skip generated BDs
    if {[get_property IS_GENERATED $bd] eq "1"} {
        puts "  Skipping generated BD: [file tail $bd]"
        continue
    }
    puts "  Generating targets for: [file tail $bd]"
    if {[catch {generate_target all $bd} _gt_err]} {
        # A BD Container with marked-debug nets can fail the first generate_target on a
        # freshly recreated design but succeed after the targets are reset (verified on
        # the IPI BDC examples): retry once before reporting.
        catch {reset_target all $bd}
        if {![catch {generate_target all $bd}]} {
            puts "  Recovered: generate_target succeeded for [file tail $bd] after reset_target (first attempt: $_gt_err)"
            continue
        }
        puts "  ERROR: generate_target failed for [file tail $bd]: $_gt_err"
        puts "  Check the ERROR/CRITICAL WARNING lines just above for the real root"
        puts "  cause. Two known classes seen in this skill's own validation:"
        puts "    1) Debug-net (mark_debug/ILA) connections routed through a Block"
        puts "       Design Container failing to resolve on a freshly recreated"
        puts "       design ('Could not find the cell' errors) -- not an export"
        puts "       issue. Workaround: remove debug cores from the BD before"
        puts "       export, or manually regenerate targets for [file tail $bd]"
        puts "       in the GUI."
        puts "    2) A NoC memory-controller PHY IP (e.g. noc_mc_ddr5_phy_v1_0)"
        puts "       failing to generate simulation BFM outputs due to a missing"
        puts "       file under this Vivado install's own"
        puts "       data/ip/xilinx/<ip>/hdl/bfm/ tree ('Failed to copy file ..."
        puts "       it does not exist' CRITICAL WARNING) -- a Vivado installation"
        puts "       gap, not something export/rebuild can fix; report it to your"
        puts "       Vivado install owner."
    }
}

# Create OOC runs for IPs within top-level Block Designs only
foreach bd $bd_files {
    set bd_norm [file normalize $bd]
    if {[string match "*/.gen/*" $bd_norm]} { continue }
    if {[get_property IS_GENERATED $bd] eq "1"} { continue }
    catch {create_ip_run [get_ips -of_objects [get_files $bd]]}
}

#─────────────────────────────────────────────────────────────────────────────────
# Step 10: Add Hook Scripts to utils_1 fileset
#─────────────────────────────────────────────────────────────────────────────────
set hook_scripts {}
catch {set hook_scripts [glob $base_dir/Sources/Scripts/*.tcl]}
if {[llength $hook_scripts] > 0} {
    import_files -fileset utils_1 $hook_scripts
}

#─────────────────────────────────────────────────────────────────────────────────
# Step 11: Apply Captured Project Settings
#─────────────────────────────────────────────────────────────────────────────────
source $script_dir/project_settings.tcl
update_compile_order -fileset sources_1

#─────────────────────────────────────────────────────────────────────────────────
# Step 11b: Restore fileset source ordering (if captured)
#─────────────────────────────────────────────────────────────────────────────────
proc _rc_restore_fileset_order {fileset_name ordered_tails} {
    if {[llength [get_filesets -quiet $fileset_name]] == 0} { return }
    set last_file ""
    foreach tail $ordered_tails {
        set match {}
        catch {set match [get_files -quiet -of_objects [get_filesets $fileset_name] -filter "NAME =~ *${tail}"]}
        if {[llength $match] == 0} { continue }
        set f [lindex $match 0]
        if {$last_file eq ""} {
            catch {reorder_files -fileset $fileset_name -front $f}
        } else {
            catch {reorder_files -fileset $fileset_name -after $last_file $f}
        }
        set last_file $f
    }
    catch {update_compile_order -fileset $fileset_name}
}

#─────────────────────────────────────────────────────────────────────────────────
# Step 13: Finalize Project
#─────────────────────────────────────────────────────────────────────────────────
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts "──────────────────────────────────────────────────────────────────────────"
puts "Project recreated successfully!"
puts "──────────────────────────────────────────────────────────────────────────"

################################################################################
# project_settings.tcl - Captured Project Configuration
# Generated: Wed Dec 23 13:07:52 2026
# Project: basys3_audio
# Device: xc7a35tcpg236-1
################################################################################

# Derive base_dir for referencing exported files (e.g., hook scripts)
set base_dir [file dirname [file dirname [file normalize [info script]]]]

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# PROJECT SETTINGS
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
set_property PART xc7a35tcpg236-1 [current_project]
set_property TARGET_LANGUAGE {VHDL} [current_project]
set_property IP_CACHE_PERMISSIONS {read write} [current_project]
catch {set_property SIMULATOR_LANGUAGE {VHDL} [current_project]}
catch {set_property ENABLE_LOGICAL_NOC_TOP {0} [current_project]}

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# FILESET SETTINGS
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
set_property TOP {basys3_audio_top} [get_filesets sources_1]
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/utils.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/gearbox.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/counter.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/debouncer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/powerup_reset.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/uart_rx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/uart_tx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/uart.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/heartbeat.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/common.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/comparator.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/edge_detect.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/encoders.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/pipeline_buffer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/poly_pkg.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/pulse_stretcher.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/skid_buffer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/stream_buffer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/stream_buffer_generic.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_generic.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_handshake.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_pulse.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_reset.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_stream.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/types.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/bert.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/bit_shifter.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_gearbox.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/crc.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/descrambler.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packetizer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/scrambler.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/slip_buffer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/common_8b10b_pkg.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/decode_8b10b.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/encode_8b10b.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rle_decode.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rle_encode.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/wb_ram.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_cdc.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_read.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_read_unaligned.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_write.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_write_unaligned.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_to_axis.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_width_converter.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/axis_to_avst.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/i2c_controller.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/jtag_serdes.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/spi_master.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/spi_slave.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/bicam.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_ram_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fifo_pump.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mem_pkg.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/muxed_ram_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram_altera.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram_xilinx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/true_dpram_altera.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/true_dpram_xilinx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_cc_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_cc_ram_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/ram.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/ram_fifo_ctrl.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/ring_buffer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rom.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram_be.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/true_dpram.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_add_lead.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_add_trail.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_remove_lead.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_remove_trail.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/frequency_counter.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_rx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_tx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_csr.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_csr_pkg.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/reg_utils.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rxfifo_csr.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rxfifo_csr_pkg.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/txfifo_csr.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/txfifo_csr_pkg.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/stream_to_wbm.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/broadcaster.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/deinterleaver.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/header_add.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/header_remove.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/interleaver.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_delay.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_demux.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_join.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/arbiter.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_rx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_tx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_const_pkg.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/meta_buffer.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_opt_rx.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/channel_bond_opt.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_st_decoder.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/block_sync_fsm.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_gearbox_up.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/channel_bond.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/gearbox_up.vhdl"}]}
catch {set_property LIBRARY {colibri} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_st_encoder.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/utils.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/gearbox.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/counter.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/debouncer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/powerup_reset.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/uart_rx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/uart_tx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/uart.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/sample_deframer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/dsp_stage.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/sample_framer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/heartbeat.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/basys3_audio_top.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/common.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/comparator.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/edge_detect.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/encoders.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/pipeline_buffer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/poly_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/pulse_stretcher.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/skid_buffer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/stream_buffer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/stream_buffer_generic.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_generic.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_handshake.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_pulse.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_reset.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/synchro_stream.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/types.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/bert.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/bit_shifter.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_gearbox.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/crc.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/descrambler.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packetizer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/scrambler.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/slip_buffer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/common_8b10b_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/decode_8b10b.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/encode_8b10b.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rle_decode.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rle_encode.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/wb_ram.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_cdc.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_read.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_read_unaligned.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_write.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_ram_write_unaligned.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_to_axis.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/avst_width_converter.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/axis_to_avst.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/i2c_controller.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/jtag_serdes.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/spi_master.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/spi_slave.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/bicam.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_ram_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fifo_pump.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mem_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/muxed_ram_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram_altera.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram_xilinx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/true_dpram_altera.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/true_dpram_xilinx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_cc_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_cc_ram_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/ram.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/ram_fifo_ctrl.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/ring_buffer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rom.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/simple_dpram_be.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/true_dpram.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_add_lead.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_add_trail.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_remove_lead.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/be_remove_trail.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/frequency_counter.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_rx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_tx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_csr.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/mmap_fifo_csr_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/reg_utils.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rxfifo_csr.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/rxfifo_csr_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/txfifo_csr.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/txfifo_csr_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/stream_to_wbm.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/broadcaster.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/deinterleaver.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/header_add.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/header_remove.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/interleaver.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_delay.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_demux.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/packet_join.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/arbiter.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_rx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_tx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_const_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/meta_buffer.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_opt_rx.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/channel_bond_opt.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_st_decoder.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/block_sync_fsm.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/cc_gearbox_up.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/channel_bond.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/gearbox_up.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/aurora_st_encoder.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fir_pkg.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fir_generic_top.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fir_poly.vhdl"}]}
catch {set_property USED_IN {synthesis simulation} [get_files -quiet -of_objects [get_filesets sources_1] -filter {NAME =~ "*/fir_syst_symm.vhdl"}]}

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# SYNTHESIS SETTINGS (non-default only)
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
set_property AUTO_INCREMENTAL_CHECKPOINT 0 [get_runs synth_1]

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# IMPLEMENTATION SETTINGS (non-default only)
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# All implementation settings are at defaults — nothing to restore

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# TCL HOOK SCRIPTS (pre/post hooks)
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# No hook scripts configured

puts "Project settings restored from saved configuration"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# FILE TYPES (added by hand: the export does not capture FILE_TYPE)
# colibri and this design require VHDL-2008.
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
set_property FILE_TYPE {VHDL 2008} [get_files -of_objects [get_filesets sources_1] -filter {FILE_TYPE == VHDL}]

# Create the basys3_audio Vivado project.
#
#   vivado -mode batch -source scripts/create_project.tcl
#
# colibri is imported as described in the colibri readme, by sourcing
# <colibri>/utils/vivado/colibri.tcl (all files into library `colibri`, VHDL-2008).
# colibri comes from the ./colibri git submodule
# (git submodule update --init --recursive); override with COLIBRI_PATH.

set repo_dir [file normalize [file join [file dirname [info script]] ..]]
set proj_name basys3_audio
set proj_dir  [file join $repo_dir vivado]
set part      xc7a35tcpg236-1

if {[info exists ::env(COLIBRI_PATH)]} {
    set colibri_dir [file normalize $::env(COLIBRI_PATH)]
} else {
    set colibri_dir [file join $repo_dir colibri]
}
if {![file exists [file join $colibri_dir utils vivado colibri.tcl]]} {
    error "colibri not found at $colibri_dir: run 'git submodule update --init --recursive' (or set COLIBRI_PATH)"
}

create_project $proj_name $proj_dir -part $part -force
set_property target_language VHDL [current_project]
set_property simulator_language VHDL [current_project]

# --- colibri library (per colibri readme) ---------------------------------
source [file join $colibri_dir utils vivado colibri.tcl]

# --- design sources (top level + filter work, library xil_defaultlib) -------
set rtl [concat [glob [file join $repo_dir src *.vhdl]] \
                [glob [file join $repo_dir src filter *.vhdl]]]
add_files -norecurse -fileset sources_1 $rtl
set_property file_type {VHDL 2008} [get_files $rtl]

# --- constraints ------------------------------------------------------------
add_files -norecurse -fileset constrs_1 [file join $repo_dir constr basys3_audio.xdc]

# --- simulation sources (VUnit testbench; run with NVC via sim/run.py) ------
# The testbench depends on VUnit/OSVVM, so it is not added to sim_1.

set_property top basys3_audio_top [get_filesets sources_1]
update_compile_order -fileset sources_1

puts "Created [file join $proj_dir $proj_name.xpr]"

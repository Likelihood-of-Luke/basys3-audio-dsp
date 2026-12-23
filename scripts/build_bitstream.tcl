# Run synthesis, implementation and bitstream generation.
#
#   vivado -mode batch -source scripts/build_bitstream.tcl
#
# Creates the project first if it does not exist.

set repo_dir [file normalize [file join [file dirname [info script]] ..]]
set xpr      [file join $repo_dir vivado basys3_audio.xpr]

if {![file exists $xpr]} {
    source [file join $repo_dir scripts create_project.tcl]
} else {
    open_project $xpr
}

set jobs [expr {min(8, [exec nproc])}]

reset_run synth_1
launch_runs synth_1 -jobs $jobs
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {
    error "synth_1 failed"
}

launch_runs impl_1 -to_step write_bitstream -jobs $jobs
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {
    error "impl_1 failed"
}

open_run impl_1
set rpt_dir [file join $repo_dir vivado reports]
file mkdir $rpt_dir
report_utilization    -file [file join $rpt_dir utilization.rpt]
report_timing_summary -file [file join $rpt_dir timing_summary.rpt]

set bit [glob [file join $repo_dir vivado basys3_audio.runs impl_1 *.bit]]
file mkdir [file join $repo_dir outputs]
file copy -force $bit [file join $repo_dir outputs basys3_audio.bit]

set wns [get_property STATS.WNS [get_runs impl_1]]
set whs [get_property STATS.WHS [get_runs impl_1]]
puts "BUILD DONE: WNS=$wns WHS=$whs bitstream=outputs/basys3_audio.bit"

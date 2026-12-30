# KS3 core with the recogniser and the 1080p test picture: size and timing first
# runs its own synth_1/impl_1 strategies. usage: vivado -mode batch -source build_ks3_stock.tcl -tclargs <xpr> <outdir>
lassign $argv xpr out
file mkdir $out
open_project $xpr
report_ip_status -file $out/ip_status.rpt
set locked [get_ips -filter {IS_LOCKED == 1 || UPGRADE_VERSIONS != ""}]
puts "IP to upgrade: $locked"
if {[llength $locked]} { upgrade_ip $locked }
puts "top [get_property top [current_fileset]] part [get_property part [current_project]]"
add_files [glob [file dirname $xpr]/../../src/glyph/*.vhd]
set_property file_type {VHDL 2008} [get_files -regexp {.*/glyph/.*[.]vhd}]
add_files -fileset constrs_1 [glob [file dirname $xpr]/../../src/glyph/*.xdc]
set_property PROCESSING_ORDER LATE [get_files *hd1080.xdc]
set_property top n3_nextgl [current_fileset]
update_compile_order -fileset sources_1
reset_run synth_1
reset_run impl_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
puts "impl_1: [get_property STATUS [get_runs impl_1]] [get_property PROGRESS [get_runs impl_1]]"
open_run impl_1
report_utilization -file $out/util.rpt
report_utilization -hierarchical -hierarchical_depth 3 -file $out/util_hier.rpt
report_timing_summary -max_paths 5 -file $out/timing.rpt
report_clocks -file $out/clocks.rpt
report_clock_interaction -file $out/clkint.rpt
report_timing -max_paths 3 -nworst 1 -group [get_clocks -of_objects [get_pins HDCLK/pll_a/CLKOUT0]] -file $out/hd_a.rpt
report_drc -file $out/drc.rpt
report_clock_utilization -file $out/clkutil.rpt
puts "WNS [get_property STATS.WNS [get_runs impl_1]] WHS [get_property STATS.WHS [get_runs impl_1]]"
puts DONE

report_ram_utilization -file $out/ram.rpt
set f [open $out/cut.txt w]
# paths the exclusive clock groups hide: between the stock HDMI logic (CLK_HDMI) and the pixel clock's registers
set old [filter [all_registers] {NAME =~ hdmi_frame/* || NAME =~ hdmi/* || NAME =~ tdms*}]
foreach {n a b} [list "stock logic -> 1080p clock" $old [get_cells -hier -filter {(NAME =~ HDBUF/* || NAME =~ HDOUT/* || NAME =~ HDSER/* || NAME =~ pix_*) && IS_SEQUENTIAL}] ] { puts $f "$n: [lsort -unique [get_property ENDPOINT_PIN [get_timing_paths -from $a -to $b -max_paths 5000 -nworst 1 -unique_pins]]]"; puts $f "back: [lsort -unique [get_property ENDPOINT_PIN [get_timing_paths -from $b -to $a -max_paths 5000 -nworst 1 -unique_pins]]]" }
close $f

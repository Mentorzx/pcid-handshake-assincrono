# Audit the post-route timing paths after parasitic extraction.
set clk_a [get_clocks CLK_A]
set clk_b [get_clocks CLK_B]
set payloads [get_cells -quiet -regexp {^(u_sender\.payload|cdc_data)\[[0-9]+\]\$_DFF.*$}]
if {[llength $payloads] != 16} {
    error "CDC audit expected 16 launch flops, found [llength $payloads]"
}
foreach payload $payloads {
    if {[llength [find_timing_paths -path_delay max -from $payload -to $clk_b]] == 0} {
        error "CDC audit found no CLK_B max-delay path from [get_full_name $payload]"
    }
}

if {[llength [find_timing_paths -path_delay min -from $clk_a -to $clk_b]] != 0} {
    error "CDC audit found an unexpected CLK_A to CLK_B hold path"
}
if {[llength [find_timing_paths -path_delay min_max -from $clk_b -to $clk_a]] != 0} {
    error "CDC audit found an unexpected CLK_B to CLK_A timing path"
}

foreach synchronizer {u_req u_ack} {
    set meta [get_cells -quiet -regexp [format {^%s\.meta\$_DFF.*$} $synchronizer]]
    set settled [get_cells -quiet -regexp [format {^%s\.settled\$_DFF.*$} $synchronizer]]
    if {[llength $meta] != 1 || [llength $settled] != 1} {
        error "CDC audit could not identify both flops in $synchronizer"
    }
    if {[llength [find_timing_paths -path_delay min_max -from $meta -to $settled]] == 0} {
        error "CDC audit found no timed path between the flops in $synchronizer"
    }
}

set cdc_report [file join $::env(REPORTS_DIR) 6_cdc_bundled.rpt]
set report_file [open $cdc_report w]
puts $report_file "CLK_A to CLK_B max-delay path present for all 16 payload launch flops."
puts $report_file "Cross-domain hold paths and CLK_B to CLK_A timing paths are excluded."
puts $report_file "Intra-domain timing is active between the REQ and ACK synchronizer stages."
puts $report_file ""
close $report_file
report_checks -path_delay max -from $clk_a -to $clk_b \
    -format full_clock_expanded -digits 4 >> $cdc_report

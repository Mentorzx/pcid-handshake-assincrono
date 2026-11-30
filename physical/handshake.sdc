# Periods and delays in ns. The two external interfaces are synchronous to
# their respective clocks. The I/O delays are timing assumptions for this core.
create_clock -name CLK_A -period 10.0 -waveform {0.0 5.0} [get_ports CLK_A]
create_clock -name CLK_B -period 14.0 -waveform {0.0 7.0} [get_ports CLK_B]

set input_a [get_ports {DATA_IN[*] IN_VALID}]
set input_b [get_ports OUT_READY]
set output_a [get_ports IN_READY]
set output_b [get_ports {DATA_OUT[*] RX_DONE OUT_VALID OUT_DONE}]

set_input_delay -clock CLK_A -max 1.0 $input_a
set_input_delay -clock CLK_A -min 0.1 $input_a
set_input_delay -clock CLK_B -max 1.0 $input_b
set_input_delay -clock CLK_B -min 0.1 $input_b
set_output_delay -clock CLK_A -max 1.0 $output_a
set_output_delay -clock CLK_A -min 0.0 $output_a
set_output_delay -clock CLK_B -max 1.0 $output_b
set_output_delay -clock CLK_B -min 0.0 $output_b

# Raw RESET asserts asynchronously. Release is synchronized independently
# in each domain and paths from the domain-local reset registers stay timed.
set_false_path -from [get_ports RESET]

# ORFS flattens hierarchy and Yosys names mapped flops after their RTL nets.
# Check counts so a naming change cannot silently drop a CDC exception.
proc engg56_cdc_cells {label pattern expected} {
    set cells [get_cells -quiet -regexp $pattern]
    if {[llength $cells] != $expected} {
        error "CDC $label: expected $expected mapped flops, found [llength $cells]"
    }
    return $cells
}

set clk_a [get_clocks CLK_A]
set clk_b [get_clocks CLK_B]
set req_meta [engg56_cdc_cells REQ {^u_req\.meta\$_DFF.*$} 1]
set ack_meta [engg56_cdc_cells ACK {^u_ack\.meta\$_DFF.*$} 1]
set bundled_launch [engg56_cdc_cells payload {^(u_sender\.payload|cdc_data)\[[0-9]+\]\$_DFF.*$} 16]

# Only the input to stage one of each control synchronizer is asynchronous.
# Stage one to stage two remains timed in the receiving domain.
set_false_path -from $clk_a -to $req_meta
set_false_path -from $clk_b -to $ack_meta

# Require the data to travel from the launch registers to CLK_B registers in
# at most one CLK_B period, independent of either clock tree's insertion delay.
# The handshake keeps the payload stable across the capture edge. A relative
# hold check based on the two clock waveforms has no physical meaning here.
set_max_delay -ignore_clock_latency -from $bundled_launch -to $clk_b 14.0
set_false_path -hold -from $bundled_launch -to $clk_b

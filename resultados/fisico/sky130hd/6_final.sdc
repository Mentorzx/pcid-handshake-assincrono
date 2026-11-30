###############################################################################
# Created by write_sdc
###############################################################################
current_design asic_handshake
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name CLK_A -period 10.0000 [get_ports {CLK_A}]
set_propagated_clock [get_clocks {CLK_A}]
create_clock -name CLK_B -period 14.0000 [get_ports {CLK_B}]
set_propagated_clock [get_clocks {CLK_B}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[0]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[0]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[10]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[10]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[11]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[11]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[12]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[12]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[13]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[13]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[14]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[14]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[15]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[15]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[1]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[1]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[2]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[2]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[3]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[3]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[4]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[4]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[5]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[5]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[6]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[6]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[7]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[7]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[8]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[8]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {DATA_IN[9]}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {DATA_IN[9]}]
set_input_delay 0.1000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {IN_VALID}]
set_input_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {IN_VALID}]
set_input_delay 0.1000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {OUT_READY}]
set_input_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {OUT_READY}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[0]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[0]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[10]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[10]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[11]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[11]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[12]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[12]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[13]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[13]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[14]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[14]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[15]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[15]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[1]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[1]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[2]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[2]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[3]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[3]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[4]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[4]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[5]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[5]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[6]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[6]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[7]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[7]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[8]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[8]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {DATA_OUT[9]}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {DATA_OUT[9]}]
set_output_delay 0.0000 -clock [get_clocks {CLK_A}] -min -add_delay [get_ports {IN_READY}]
set_output_delay 1.0000 -clock [get_clocks {CLK_A}] -max -add_delay [get_ports {IN_READY}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {OUT_DONE}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {OUT_DONE}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {OUT_VALID}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {OUT_VALID}]
set_output_delay 0.0000 -clock [get_clocks {CLK_B}] -min -add_delay [get_ports {RX_DONE}]
set_output_delay 1.0000 -clock [get_clocks {CLK_B}] -max -add_delay [get_ports {RX_DONE}]
set_max_delay -ignore_clock_latency\
    -from [list [get_cells {u_sender.payload[0]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[10]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[11]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[12]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[13]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[14]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[15]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[1]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[2]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[3]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[4]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[5]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[6]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[7]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[8]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[9]$_DFFE_PP0P_}]]\
    -to [get_clocks {CLK_B}] 14.0000
set_false_path -hold\
    -from [list [get_cells {u_sender.payload[0]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[10]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[11]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[12]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[13]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[14]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[15]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[1]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[2]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[3]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[4]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[5]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[6]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[7]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[8]$_DFFE_PP0P_}]\
           [get_cells {u_sender.payload[9]$_DFFE_PP0P_}]]\
    -to [get_clocks {CLK_B}]
set_false_path\
    -from [get_clocks {CLK_A}]\
    -to [get_cells {u_req.meta$_DFF_PP0_}]
set_false_path\
    -from [get_clocks {CLK_B}]\
    -to [get_cells {u_ack.meta$_DFF_PP0_}]
set_false_path\
    -from [get_ports {RESET}]
###############################################################################
# Environment
###############################################################################
###############################################################################
# Design Rules
###############################################################################

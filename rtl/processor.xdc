##  Clock — 50 MHz onboard oscillator
set_property PACKAGE_PIN Y9   [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

## Clock constraint — tells timing engine your clock period is 20 ns (50 MHz)
create_clock -period 20.000 -name sys_clk [get_ports clk]


##  Reset — BTNC (centre button, active HIGH)
set_property PACKAGE_PIN P16  [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

set_property PACKAGE_PIN T22  [get_ports {pc_monitor[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[0]}]

set_property PACKAGE_PIN T21  [get_ports {pc_monitor[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[1]}]

set_property PACKAGE_PIN U22  [get_ports {pc_monitor[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[2]}]

set_property PACKAGE_PIN U21  [get_ports {pc_monitor[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[3]}]

set_property PACKAGE_PIN V22  [get_ports {pc_monitor[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[4]}]

set_property PACKAGE_PIN W22  [get_ports {pc_monitor[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[5]}]

set_property PACKAGE_PIN U19  [get_ports {pc_monitor[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[6]}]

set_property PACKAGE_PIN U14  [get_ports {pc_monitor[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {pc_monitor[7]}]
##  pc_monitor[31:8] — upper bits unused (no pins left on ZedBoard for them)
set_false_path -from [get_ports reset]

set_property SEVERITY {Warning} [get_drc_checks NSTD-1]
set_property SEVERITY {Warning} [get_drc_checks UCIO-1]


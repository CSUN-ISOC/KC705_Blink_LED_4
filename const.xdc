## Differential Clock Input (200 MHz system clock)
#should use this clock for FMC-DSP
set_property PACKAGE_PIN AD12 [get_ports clk_p] 
set_property PACKAGE_PIN AD11 [get_ports clk_n]
set_property IOSTANDARD LVDS [get_ports {clk_p clk_n}]
set_property DIFF_TERM TRUE [get_ports {clk_p clk_n}]

set_property PACKAGE_PIN AE26 [get_ports led]  #GPIO LED4 
set_property IOSTANDARD LVCMOS25 [get_ports led]



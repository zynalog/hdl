# zgad65d14C

set_property -dict {PACKAGE_PIN L3 IOSTANDARD LVCMOS18} [get_ports adc_clk_in]

set_property -dict {PACKAGE_PIN T8 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[0]}]
set_property -dict {PACKAGE_PIN R8 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[1]}]
set_property -dict {PACKAGE_PIN N6 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[2]}]
set_property -dict {PACKAGE_PIN N7 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[3]}]
set_property -dict {PACKAGE_PIN T6 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[4]}]
set_property -dict {PACKAGE_PIN R6 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[5]}]
set_property -dict {PACKAGE_PIN V9 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[6]}]
set_property -dict {PACKAGE_PIN U9 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[7]}]
set_property -dict {PACKAGE_PIN H8 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[8]}]
set_property -dict {PACKAGE_PIN H9 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[9]}]
set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[10]}]
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[11]}]
set_property -dict {PACKAGE_PIN L6 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[12]}]
set_property -dict {PACKAGE_PIN L7 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[13]}]
# OF bit
set_property -dict {PACKAGE_PIN J4 IOSTANDARD LVCMOS18} [get_ports {adc_data_in[14]}]

set_property -dict {PACKAGE_PIN J9 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[0]}]
set_property -dict {PACKAGE_PIN K9 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[1]}]
set_property -dict {PACKAGE_PIN H6 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[2]}]
set_property -dict {PACKAGE_PIN J6 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[3]}]
set_property -dict {PACKAGE_PIN H7 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[4]}]
set_property -dict {PACKAGE_PIN J7 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[5]}]
set_property -dict {PACKAGE_PIN K7 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[6]}]
set_property -dict {PACKAGE_PIN K8 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[7]}]
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[8]}]
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[9]}]
set_property -dict {PACKAGE_PIN Y8 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[10]}]
set_property -dict {PACKAGE_PIN W8 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[11]}]
set_property -dict {PACKAGE_PIN T7 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[12]}]
set_property -dict {PACKAGE_PIN R7 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[13]}]
# OF bit
set_property -dict {PACKAGE_PIN J5 IOSTANDARD LVCMOS18} [get_ports {adc_data2_in[14]}]

## spi

set_property -dict {PACKAGE_PIN E4 IOSTANDARD LVCMOS18} [get_ports spi_cs]
set_property -dict {PACKAGE_PIN G3 IOSTANDARD LVCMOS18} [get_ports spi_clk]
set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS18} [get_ports spi_mosi]
#set_property -dict {PACKAGE_PIN C6 IOSTANDARD LVCMOS18} [get_ports spi_miso]

# clocks 65M
create_clock -period 15.385 -name adc_clk [get_ports adc_clk_in]

## I2C
set_property -dict {PACKAGE_PIN AC12 IOSTANDARD LVCMOS33} [get_ports iic_scl]
set_property PULLUP true [get_ports iic_scl]
set_property -dict {PACKAGE_PIN AD12 IOSTANDARD LVCMOS33} [get_ports iic_sda]
set_property PULLUP true [get_ports iic_sda]

## System Clock
set_property -dict {PACKAGE_PIN AE5 IOSTANDARD DIFF_SSTL12} [get_ports sys_clk_p]
set_property -dict {PACKAGE_PIN AF5 IOSTANDARD DIFF_SSTL12} [get_ports sys_clk_n]
create_clock -period 5.000 -name sys_clk [get_ports sys_clk_p]
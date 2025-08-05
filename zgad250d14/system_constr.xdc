# zgad250d14

set_property -dict {PACKAGE_PIN L3 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports adc_clk_in_p]

set_property -dict {PACKAGE_PIN J5 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports adc_data_or_p]
set_property -dict {PACKAGE_PIN R8 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data_in_p[0]}]
set_property -dict {PACKAGE_PIN N7 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data_in_p[1]}]
set_property -dict {PACKAGE_PIN R6 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data_in_p[2]}]
set_property -dict {PACKAGE_PIN U9 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data_in_p[3]}]
set_property -dict {PACKAGE_PIN H9 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data_in_p[4]}]
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data_in_p[5]}]
set_property -dict {PACKAGE_PIN L7 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data_in_p[6]}]

set_property -dict {PACKAGE_PIN K9 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data2_in_p[0]}]
set_property -dict {PACKAGE_PIN J6 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data2_in_p[1]}]
set_property -dict {PACKAGE_PIN J7 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data2_in_p[2]}]
set_property -dict {PACKAGE_PIN K8 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data2_in_p[3]}]
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data2_in_p[4]}]
set_property -dict {PACKAGE_PIN W8 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data2_in_p[5]}]
set_property -dict {PACKAGE_PIN R7 IOSTANDARD LVDS DIFF_TERM_ADV TERM_100} [get_ports {adc_data2_in_p[6]}]

## spi

set_property -dict {PACKAGE_PIN E4 IOSTANDARD LVCMOS18} [get_ports spi_cs]
set_property -dict {PACKAGE_PIN G3 IOSTANDARD LVCMOS18} [get_ports spi_clk]
set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS18} [get_ports spi_mosi]
#set_property -dict {PACKAGE_PIN C6 IOSTANDARD LVCMOS18} [get_ports spi_miso]

# clocks 250M
create_clock -period 4.000 -name adc_clk [get_ports adc_clk_in_p]

## I2C
set_property -dict {PACKAGE_PIN AC12 IOSTANDARD LVCMOS33} [get_ports iic_scl]
set_property PULLUP true [get_ports iic_scl]
set_property -dict {PACKAGE_PIN AD12 IOSTANDARD LVCMOS33} [get_ports iic_sda]
set_property PULLUP true [get_ports iic_sda]

## System Clock
set_property -dict {PACKAGE_PIN AE5 IOSTANDARD DIFF_SSTL12} [get_ports sys_clk_p]
set_property -dict {PACKAGE_PIN AF5 IOSTANDARD DIFF_SSTL12} [get_ports sys_clk_n]
create_clock -period 5.000 -name sys_clk [get_ports sys_clk_p]
























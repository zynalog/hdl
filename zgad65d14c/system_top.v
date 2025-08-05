/// ***************************************************************************
//                    NDA AND NEED-TO-KNOW REQUIRED
// ***************************************************************************
// Copyright (C) 2022 - 2025 Zynalog Co.Ltd. All rights reserved.
//
// This file contains information that is proprietary to Zynalog
// Co.Ltd ("Zynalog"). The holder of this file shall treat all
// information contained herein as confidential, shall use the
// information only for its intended purpose, and shall not duplicate,
// disclose, or disseminate any of this information in any manner unless
// Zynalog has otherwise provided express, written permission.
// Use of the materials may require a license of intellectual property
// from a third party or from Zynalog. Receipt or possession of this
// file conveys no express or implied licenses to any intellectual
// property rights belonging to Zynalog.
//
// ***************************************************************************

`timescale 1ns/100ps

module system_top (

    input           adc_clk_in,
    input  [14:0]   adc_data_in,
    input  [14:0]   adc_data2_in,
    inout           iic_scl,
    inout           iic_sda,
    input           sys_clk_p,
    input           sys_clk_n,
    output          spi_clk,
    output          spi_mosi,
    output          spi_cs);

    wire            div_clk_50m;
    wire            adc_overflow_buf;
    wire            adc_overflow_buf2;
    wire            adc_clk;
    wire    [15:0]  adc_data_buf;
    wire    [15:0]  adc_data2_buf;

    wire            rst_s;

    (* dont_touch = "TRUE" *)reg  [15:0] adc_data;
    (* dont_touch = "TRUE" *)reg  [15:0] adc_data2;

    always@(posedge adc_clk)begin
        adc_data = adc_data_buf;
        adc_data2 = adc_data2_buf;
    end

    system_clkgen i_clkgen( 
        .sys_clk_p(sys_clk_p),
        .sys_clk_n(sys_clk_n),
        .div_clk_50(div_clk_50m),
        .rst_s(rst_s));

    si549_set i_si549_set(
        .clk(div_clk_50m),
        .rst_n(~rst_s),
        .scl(iic_scl),
        .sda(iic_sda));

    adc_spi i_adc_spi(
        .clk(div_clk_50m),
        .rst_n(~rst_s),
        .spi_clk(spi_clk),
        .spi_mosi(spi_mosi),
        .spi_cs(spi_cs));

    axi_zgad65d14c i_zgad65d14c (
        .adc_clk_in(adc_clk_in),
        .adc_data_in(adc_data_in),
        .adc_data2_in(adc_data2_in),
        .adc_data(adc_data_buf),
        .adc_data2(adc_data2_buf),             
        .adc_clk(adc_clk),                
        .adc_or(adc_overflow_buf),
        .adc_or2(adc_overflow_buf));        
        
endmodule

// ***************************************************************************
// ***************************************************************************

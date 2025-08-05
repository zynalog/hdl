// ***************************************************************************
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

// This is CMOS interface

`timescale 1ns/100ps

module axi_zgad65d14c #() (

  // adc interface (clk, data+over-range)

  input                   adc_clk_in,
  input       [14:0]      adc_data_in,
  input       [14:0]      adc_data2_in,

  // interface outputs

  output                  adc_clk,
  output  reg [15:0]      adc_data,
  output  reg             adc_or,
  output  reg [15:0]      adc_data2,
  output  reg             adc_or2); 

 // internal signals

  wire    [14:0]  adc_data_s;
  wire    [14:0]  adc_data2_s;

  genvar i;
   
  always @(posedge adc_clk) begin
 
    adc_data[15] <= 1'b0;
    adc_data[14] <= 1'b0;
    adc_data[13] <= adc_data_s[13];
    adc_data[12] <= adc_data_s[12];
    adc_data[11] <= adc_data_s[11];
    adc_data[10] <= adc_data_s[10];
    adc_data[ 9] <= adc_data_s[ 9];
    adc_data[ 8] <= adc_data_s[ 8];
    adc_data[ 7] <= adc_data_s[ 7];
    adc_data[ 6] <= adc_data_s[ 6];
    adc_data[ 5] <= adc_data_s[ 5];
    adc_data[ 4] <= adc_data_s[ 4];
    adc_data[ 3] <= adc_data_s[ 3];
    adc_data[ 2] <= adc_data_s[ 2];
    adc_data[ 1] <= adc_data_s[ 1];
    adc_data[ 0] <= adc_data_s[ 0];
 
    adc_or <= adc_data_s[14];

    adc_data2[15] <= 1'b0;
    adc_data2[14] <= 1'b0;
    adc_data2[13] <= adc_data2_s[13];
    adc_data2[12] <= adc_data2_s[12];
    adc_data2[11] <= adc_data2_s[11];
    adc_data2[10] <= adc_data2_s[10];
    adc_data2[ 9] <= adc_data2_s[ 9];
    adc_data2[ 8] <= adc_data2_s[ 8];
    adc_data2[ 7] <= adc_data2_s[ 7];
    adc_data2[ 6] <= adc_data2_s[ 6];
    adc_data2[ 5] <= adc_data2_s[ 5];
    adc_data2[ 4] <= adc_data2_s[ 4];
    adc_data2[ 3] <= adc_data2_s[ 3];
    adc_data2[ 2] <= adc_data2_s[ 2];
    adc_data2[ 1] <= adc_data2_s[ 1];
    adc_data2[ 0] <= adc_data2_s[ 0];
 
    adc_or <= adc_data2_s[14];
    
  end  

  // data interface
  generate
    for (i = 0; i <= 14; i = i + 1) begin : i_adc
      ad_data_par #()
        i_adc_data (
          .adc_clk (adc_clk),
          .adc_data_in(adc_data_in[i]),
          .adc_data(adc_data_s[i]));

      ad_data_par #()
        i_adc_data2 (
          .adc_clk (adc_clk),
          .adc_data_in(adc_data2_in[i]),
          .adc_data(adc_data2_s[i]));
    end
  endgenerate

  // clock
  generate
    ad_clk_par#()
      i_adc_clk (
        .clk_in_p (adc_clk_in),
        .clk (adc_clk));
  endgenerate

endmodule
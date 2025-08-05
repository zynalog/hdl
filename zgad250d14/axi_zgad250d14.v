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

// This is DDR LVDS interface

`timescale 1ns/100ps

module axi_zgad250d14 #() (

  // adc interface (clk, data+over-range)

  input                   adc_clk_in_p,
  input                   adc_clk_in_n,
  input       [ 6:0]      adc_data_in_p,
  input       [ 6:0]      adc_data_in_n,
  input       [ 6:0]      adc_data2_in_p,
  input       [ 6:0]      adc_data2_in_n,
  input                   adc_data_or_p,
  input                   adc_data_or_n,

  // interface outputs

  output                  adc_clk,
  output  reg [15:0]      adc_data,
  output  reg [15:0]      adc_data2,  
  output  reg             adc_or,
  output  reg             adc_or2); 

 // internal registers

  reg     [ 6:0]  adc_ch_a = 'd0;
  reg     [ 6:0]  adc_ch_b = 'd0;
  reg     [ 6:0]  adc_ch2_a = 'd0;
  reg     [ 6:0]  adc_ch2_b = 'd0;

   // internal signals
  wire            adc_or_p_s ;
  wire            adc_or_n_s ;
  wire    [ 6:0]  adc_data_p_s;
  wire    [ 6:0]  adc_data_n_s;
  wire    [ 6:0]  adc_data2_p_s;
  wire    [ 6:0]  adc_data2_n_s;

  genvar  i;
   
  always @(posedge adc_clk) begin
  //Channel A
    adc_ch_a <=  adc_data_p_s;
    adc_ch_b <=  adc_data_n_s;
 
    adc_data[15] <= 1'b0;
    adc_data[14] <= 1'b0;
    adc_data[13] <= adc_ch_a[6];
    adc_data[12] <= adc_ch_b[6];
    adc_data[11] <= adc_ch_a[5];
    adc_data[10] <= adc_ch_b[5];
    adc_data[ 9] <= adc_ch_a[4];
    adc_data[ 8] <= adc_ch_b[4];
    adc_data[ 7] <= adc_ch_a[3];
    adc_data[ 6] <= adc_ch_b[3];
    adc_data[ 5] <= adc_ch_a[2];
    adc_data[ 4] <= adc_ch_b[2];
    adc_data[ 3] <= adc_ch_a[1];
    adc_data[ 2] <= adc_ch_b[1];
    adc_data[ 1] <= adc_ch_a[0];
    adc_data[ 0] <= adc_ch_b[0];

  //Channel B
    adc_ch2_a <= adc_data2_p_s;
    adc_ch2_b <= adc_data2_n_s;

    adc_data2[15] <= 1'b0;
    adc_data2[14] <= 1'b0;
    adc_data2[13] <= adc_ch2_a[6];
    adc_data2[12] <= adc_ch2_b[6];
    adc_data2[11] <= adc_ch2_a[5];
    adc_data2[10] <= adc_ch2_b[5];
    adc_data2[ 9] <= adc_ch2_a[4];
    adc_data2[ 8] <= adc_ch2_b[4];
    adc_data2[ 7] <= adc_ch2_a[3];
    adc_data2[ 6] <= adc_ch2_b[3];
    adc_data2[ 5] <= adc_ch2_a[2];
    adc_data2[ 4] <= adc_ch2_b[2];
    adc_data2[ 3] <= adc_ch2_a[1];
    adc_data2[ 2] <= adc_ch2_b[1];
    adc_data2[ 1] <= adc_ch2_a[0];
    adc_data2[ 0] <= adc_ch2_b[0];
 
  // adc_or
    adc_or <= adc_or_n_s;
    adc_or2 <= adc_or_p_s;
    
  end  

  // data interface
  generate
  for (i = 0; i <= 6; i = i + 1) begin : i_adc
    //Channel A
    ad_data_par #()
      i_adc_data (
        .adc_clk (adc_clk),
        .adc_data_in_p (adc_data_in_p[i]),
        .adc_data_in_n (adc_data_in_n[i]),
        .adc_data_p (adc_data_p_s[i]),
        .adc_data_n (adc_data_n_s[i]));
  //Channel B
    ad_data_par #()
      i_adc_data2 (
        .adc_clk (adc_clk),
        .adc_data_in_p (adc_data2_in_p[i]),
        .adc_data_in_n (adc_data2_in_n[i]),
        .adc_data_p (adc_data2_p_s[i]),
        .adc_data_n (adc_data2_n_s[i]));
  end
  endgenerate

  generate
    ad_data_par #()
      i_adc_or (
        .adc_clk (adc_clk),
        .adc_data_in_p (adc_data_or_p),
        .adc_data_in_n (adc_data_or_n),
        .adc_data_p (adc_or_p_s),
        .adc_data_n (adc_or_n_s));
  endgenerate
    // clock
    
  generate
    ad_clk_par#()
      i_adc_clk (
        .clk_in_p (adc_clk_in_p),
        .clk_in_n (adc_clk_in_n),
        .clk (adc_clk));
  endgenerate

endmodule
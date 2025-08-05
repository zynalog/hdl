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

// This is 50MHz clock & reset output

`timescale 1ns/100ps

module system_clkgen #()(
  
    input                   sys_clk_p,
    input                   sys_clk_n,
    output                  div_clk_50,
    output reg              rst_s);
    
    wire        clk_in_s;
      
    reg   [7:0]  rst_cnt;
    
    generate
    IBUFGDS i_clk_in_ibuf (
      .I (sys_clk_p),
      .IB (sys_clk_n),
      .O (clk_in_s));
    endgenerate
    
    generate      
    BUFR #(.BUFR_DIVIDE(4)) i_div_clk_buf (
      .CLR (1'b0),
      .CE (1'b1),
      .I (clk_in_s),
      .O (div_clk_50));     
    endgenerate
    
    always@(posedge div_clk_50) begin
      if(rst_cnt <='d250)
          rst_cnt <=rst_cnt+'d1;
      else
          rst_cnt<=rst_cnt;
    end
    
    always@(posedge div_clk_50) begin
      if(rst_cnt >'d100 & rst_cnt <='d150)
          rst_s <= 1'b1;
      else
          rst_s <= 1'b0;
      end
    
endmodule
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

// This is ADC Register SPI Write.

`timescale 1ns/100ps

module  adc_spi(
    input           clk,
    input           rst_n,
    output  reg     spi_cs,
    output  reg     spi_clk,
    output  reg     spi_mosi
);

    reg     [8:0]cnt_bit;
    reg     [3:0]cnt_ctrl;
    reg     [6:0]state;

    localparam  idle       = 7'b0_000_001;
    localparam  setup_time = 7'b0_000_010;
    localparam  ctrl       = 7'b0_000_100;
    localparam  hold_time  = 7'b0_001_000;
    localparam  wait_time  = 7'b0_010_000;
    localparam  compare    = 7'b0_100_000;
    localparam  stop       = 7'b1_000_000;

    wire    [15:0]data_reg;

    /* ADC register set */
    assign  data_reg = {1'b0,7'h00,8'h80};   // soft reset

    always @(posedge clk or negedge rst_n) begin
        if(~rst_n)
            state <= idle;
        else
        begin
        case(state)
            idle:state <= setup_time;
            setup_time:state <= ctrl;
            ctrl:
                if((cnt_ctrl == 15)&&(cnt_bit == 399))
                    state <= hold_time;
                else
                    state <= state;
            hold_time:state <= wait_time;
            wait_time:state <= compare;
            compare:state <= stop;
            stop:state <= stop;
        endcase
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if(~rst_n)
            cnt_bit <= 0;    
        else if((state == setup_time)||(state == ctrl)||(state == hold_time))
            cnt_bit <= cnt_bit + 1'b1;
        else
            cnt_bit <= 0;
    end

    always @(posedge clk or negedge rst_n) begin
        if(~rst_n)
            cnt_ctrl <= 0;
        else if((cnt_ctrl == 15)&&(cnt_bit == 399))
            cnt_ctrl <= 0;
        else if((state == ctrl)&&(cnt_bit == 399))
            cnt_ctrl <= cnt_ctrl + 1'b1;
        else
            cnt_ctrl <= cnt_ctrl;
    end


    always @(posedge clk or negedge rst_n) begin
        if(~rst_n)
            spi_cs <= 1;
        else if((state == setup_time)||(state == ctrl)||(state == hold_time))
            spi_cs <= 0;
        else
            spi_cs <= 1;
    end

    always @(posedge clk or negedge rst_n) begin
        if(~rst_n)
            spi_clk <= 0;
        else if(cnt_bit == 0)
            spi_clk <= 0;
        else if(cnt_bit == 199)
            spi_clk <= 1;
        else
            spi_clk <= spi_clk;
    end

    always @(posedge clk or negedge rst_n) begin
        if(~rst_n)
            spi_mosi <= 0;
        else if(state != ctrl)
            spi_mosi <= 0;
        else if((data_reg[15] == 1)&&(cnt_ctrl > 7))
            spi_mosi <= 1'bz;
        else if((data_reg[15] == 0)||(data_reg[15] == 1))
            spi_mosi <= data_reg[15-cnt_ctrl];
        else
            spi_mosi <= spi_mosi;
    end

endmodule
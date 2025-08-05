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

`timescale 1ns/100ps

module ad_data_par #() (

  // data interface
  input               adc_clk,
  input               adc_data_in,
  output              adc_data);

  // internal signals
  wire                adc_data_ibuf_s;

  generate
    IBUF i_adc_data_ibuf (
      .I (adc_data_in),
      .O (adc_data_ibuf_s));
  endgenerate

  assign adc_data = adc_data_ibuf_s;

endmodule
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

module au5612_set(
    input           clk,
    input           rst_n,
    output  reg     scl,
    inout           sda
);

	localparam  cnt_clk_max = 10'd599;
	localparam  data1 = 8'b11010010;

	wire    [7:0]data2[0:156];
	wire    [7:0]data3[0:156];

	/* 65MHz parameter */  
	assign  data2[0]  = 8'hff;
	assign  data2[1]  = 8'hbd;
	assign  data2[2]  = 8'h3a;
	assign  data2[3]  = 8'h0f;
	assign  data2[4]  = 8'h57;
	assign  data2[5]  = 8'hff;
	assign  data2[6]  = 8'hbd;
	assign  data2[7]  = 8'hec;
	assign  data2[8]  = 8'h10;
	assign  data2[9]  = 8'h11;
	assign  data2[10] = 8'h12;
	assign  data2[11] = 8'h13;
	assign  data2[12] = 8'h14;
	assign  data2[13] = 8'h15;
	assign  data2[14] = 8'h16;
	assign  data2[15] = 8'h17;
	assign  data2[16] = 8'h18;
	assign  data2[17] = 8'h1a;
	assign  data2[18] = 8'h1b;
	assign  data2[19] = 8'h1c;
	assign  data2[20] = 8'h1d;
	assign  data2[21] = 8'h1e;
	assign  data2[22] = 8'h1f;
	assign  data2[23] = 8'h20;
	assign  data2[24] = 8'h21;
	assign  data2[25] = 8'h22;
	assign  data2[26] = 8'h23;
	assign  data2[27] = 8'h25;
	assign  data2[28] = 8'h27;
	assign  data2[29] = 8'h28;
	assign  data2[30] = 8'h29;
	assign  data2[31] = 8'h2a;
	assign  data2[32] = 8'h2c;
	assign  data2[33] = 8'h2d;
	assign  data2[34] = 8'h2f;
	assign  data2[35] = 8'h34;
	assign  data2[36] = 8'h35;
	assign  data2[37] = 8'h38;	
	assign  data2[38] = 8'h3c;
	assign  data2[39] = 8'h3f;
	assign  data2[40] = 8'hff;
	assign  data2[41] = 8'hbd;
	assign  data2[42] = 8'h10;
	assign  data2[43] = 8'h11;
	assign  data2[44] = 8'h12;
	assign  data2[45] = 8'h13;
	assign  data2[46] = 8'h14;
	assign  data2[47] = 8'h2e;
	assign  data2[48] = 8'h2f;
	assign  data2[49] = 8'h32;
	assign  data2[50] = 8'h33;
	assign  data2[51] = 8'h34;
	assign  data2[52] = 8'h35;
	assign  data2[53] = 8'h36;
	assign  data2[54] = 8'h37;
	assign  data2[55] = 8'h38;
	assign  data2[56] = 8'h3c;
	assign  data2[57] = 8'hff;
	assign  data2[58] = 8'h0f;
	assign  data2[59] = 8'he1;
	assign  data2[60] = 8'he0;
	assign  data2[61] = 8'h0f;
	assign  data2[62] = 8'hff;
	assign  data2[63] = 8'hbd;
	assign  data2[64] = 8'h17;
	assign  data2[65] = 8'h27;	
	assign  data2[66] = 8'h37;
	assign  data2[67] = 8'h47;
	assign  data2[68] = 8'h7c;
	assign  data2[69] = 8'ha7;
	assign  data2[70] = 8'hc7;
	assign  data2[71] = 8'hd7;
	assign  data2[72] = 8'he7;
	assign  data2[73] = 8'hff;
	assign  data2[74] = 8'hbd;
	assign  data2[75] = 8'h27;
	assign  data2[76] = 8'h28;
	assign  data2[77] = 8'h29;
	assign  data2[78] = 8'h2a;
	assign  data2[79] = 8'h2b;
	assign  data2[80] = 8'h2c;
	assign  data2[81] = 8'h2d;
	assign  data2[82] = 8'h2e;
	assign  data2[83] = 8'h2f;
	assign  data2[84] = 8'hff;
	assign  data2[85] = 8'h0f;
	assign  data2[86] = 8'h0f;
	assign  data2[87] = 8'hff;
	assign  data2[88] = 8'hbd;
	assign  data2[89] = 8'h2f;
	assign  data2[90] = 8'h44;
	assign  data2[91] = 8'h45;
	assign  data2[92] = 8'h49;
	assign  data2[93] = 8'h4a;	
	assign  data2[94] = 8'h4c;
	assign  data2[95] = 8'h4e;
	assign  data2[96] = 8'h4f;
	assign  data2[97] = 8'h54;
	assign  data2[98] = 8'h55;
	assign  data2[99] = 8'h59;
	assign  data2[100] = 8'h5a;
	assign  data2[101] = 8'h5c;
	assign  data2[102] = 8'h5e;
	assign  data2[103] = 8'h5f;
	assign  data2[104] = 8'hff;
	assign  data2[105] = 8'hbd;
	assign  data2[106] = 8'h2f;
	assign  data2[107] = 8'hff;
	assign  data2[108] = 8'h0f;
	assign  data2[109] = 8'h0f;
	assign  data2[110] = 8'hff;
	assign  data2[111] = 8'hbd;
	assign  data2[112] = 8'h16;
	assign  data2[113] = 8'h17;
	assign  data2[114] = 8'h18;
	assign  data2[115] = 8'h1b;
	assign  data2[116] = 8'h1c;
	assign  data2[117] = 8'h1d;
	assign  data2[118] = 8'h1e;
	assign  data2[119] = 8'h1f;
	assign  data2[120] = 8'h22;
	assign  data2[121] = 8'h23;	
	assign  data2[122] = 8'h26;
	assign  data2[123] = 8'h28;
	assign  data2[124] = 8'h29;
	assign  data2[125] = 8'h2b;
	assign  data2[126] = 8'h2c;
	assign  data2[127] = 8'h2d;
	assign  data2[128] = 8'h2f;
	assign  data2[129] = 8'h30;
	assign  data2[130] = 8'h31;
	assign  data2[131] = 8'h32;
	assign  data2[132] = 8'h33;
	assign  data2[133] = 8'h34;
	assign  data2[134] = 8'h35;
	assign  data2[135] = 8'h38;
	assign  data2[136] = 8'h39;
	assign  data2[137] = 8'h3a;
	assign  data2[138] = 8'h3b;
	assign  data2[139] = 8'h3c;
	assign  data2[140] = 8'h3d;
	assign  data2[141] = 8'h42;
	assign  data2[142] = 8'h49;
	assign  data2[143] = 8'h4d;
	assign  data2[144] = 8'h4e;
	assign  data2[145] = 8'h57;
	assign  data2[146] = 8'h7f;
	assign  data2[147] = 8'hff;
	assign  data2[148] = 8'hbd;
	assign  data2[149] = 8'h2d;	
	assign  data2[150] = 8'h50;
	assign  data2[151] = 8'h5c;
	assign  data2[152] = 8'h5d;
	assign  data2[153] = 8'h6c;
	assign  data2[154] = 8'hff;
	assign  data2[155] = 8'h0f;
	assign  data2[156] = 8'h0f;

	assign  data2[0]   = 8'h00;
	assign  data3[1]   = 8'hc3;
	assign  data3[2]   = 8'h00;
	assign  data3[3]   = 8'h10;
	assign  data3[4]   = 8'h01;
	assign  data3[5]   = 8'h00;
	assign  data3[6]   = 8'hc3;
	assign  data3[7]   = 8'h1c;
	assign  data3[8]   = 8'h0a;
	assign  data3[9]   = 8'h08;
	assign  data3[10]  = 8'h00;
	assign  data3[11]  = 8'h00;
	assign  data3[12]  = 8'h00;
	assign  data3[13]  = 8'h00;
	assign  data3[14]  = 8'h00;
	assign  data3[15]  = 8'ha1;
	assign  data3[16]  = 8'h40;
	assign  data3[17]  = 8'h0f;
	assign  data3[18]  = 8'h0f;
	assign  data3[19]  = 8'h8f;
	assign  data3[20]  = 8'hcf;
	assign  data3[21]  = 8'hfb;
	assign  data3[22]  = 8'hcf;
	assign  data3[23]  = 8'hfb;
	assign  data3[24]  = 8'hbc;
	assign  data3[25]  = 8'hcf;
	assign  data3[26]  = 8'h03;
	assign  data3[27]  = 8'h18;
	assign  data3[28]  = 8'h40;
	assign  data3[29]  = 8'h40;
	assign  data3[30]  = 8'h0d;
	assign  data3[31]  = 8'hfd;
	assign  data3[32]  = 8'ha2;
	assign  data3[33]  = 8'h3f;
	assign  data3[34]  = 8'h00;
	assign  data3[35]  = 8'h6c;
	assign  data3[36]  = 8'hff;
	assign  data3[37]  = 8'h80;	
	assign  data3[38]  = 8'ha0;
	assign  data3[39]  = 8'h0e;
	assign  data3[40]  = 8'h01;
	assign  data3[41]  = 8'hc3;
	assign  data3[42]  = 8'h00;
	assign  data3[43]  = 8'h00;
	assign  data3[44]  = 8'ha8;
	assign  data3[45]  = 8'h00;
	assign  data3[46]  = 8'h03;
	assign  data3[47]  = 8'h06;
	assign  data3[48]  = 8'h01;
	assign  data3[49]  = 8'h87;
	assign  data3[50]  = 8'h88;
	assign  data3[51]  = 8'h89;
	assign  data3[52]  = 8'h8a;
	assign  data3[53]  = 8'h09;
	assign  data3[54]  = 8'h1a;
	assign  data3[55]  = 8'hf0;
	assign  data3[56]  = 8'hf0;
	assign  data3[57]  = 8'h00;
	assign  data3[58]  = 8'h10;
	assign  data3[59]  = 8'h0f;
	assign  data3[60]  = 8'h0f;
	assign  data3[61]  = 8'h40;
	assign  data3[62]  = 8'h06;
	assign  data3[63]  = 8'hc3;
	assign  data3[64]  = 8'hc0;
	assign  data3[65]  = 8'hc0;	
	assign  data3[66]  = 8'hc0;
	assign  data3[67]  = 8'hc0;
	assign  data3[68]  = 8'h60;
	assign  data3[69]  = 8'hc0;
	assign  data3[70]  = 8'hc0;
	assign  data3[71]  = 8'hc0;
	assign  data3[72]  = 8'hc0;
	assign  data3[73]  = 8'h07;
	assign  data3[74]  = 8'hc3;
	assign  data3[75]  = 8'h33;
	assign  data3[76]  = 8'h07;
	assign  data3[77]  = 8'h15;
	assign  data3[78]  = 8'hd5;
	assign  data3[79]  = 8'h55;
	assign  data3[80]  = 8'h55;
	assign  data3[81]  = 8'h55;
	assign  data3[82]  = 8'h18;
	assign  data3[83]  = 8'h01;
	assign  data3[84]  = 8'h06;
	assign  data3[85]  = 8'h10;
	assign  data3[86]  = 8'h40;
	assign  data3[87]  = 8'h03;
	assign  data3[88]  = 8'hc3;
	assign  data3[89]  = 8'h03;
	assign  data3[90]  = 8'h14;
	assign  data3[91]  = 8'h40;
	assign  data3[92]  = 8'h02;
	assign  data3[93]  = 8'h0f;	
	assign  data3[94]  = 8'h20;
	assign  data3[95]  = 8'h40;
	assign  data3[96]  = 8'h07;
	assign  data3[97]  = 8'h14;
	assign  data3[98]  = 8'h40;
	assign  data3[99]  = 8'h02;
	assign  data3[100] = 8'h0f;
	assign  data3[101] = 8'h20;
	assign  data3[102] = 8'h40;
	assign  data3[103] = 8'h07;
	assign  data3[104] = 8'h04;
	assign  data3[105] = 8'hc3;
	assign  data3[106] = 8'h63;
	assign  data3[107] = 8'h03;
	assign  data3[108] = 8'h10;
	assign  data3[109] = 8'h40;
	assign  data3[110] = 8'h0a;
	assign  data3[111] = 8'hc3;
	assign  data3[112] = 8'h1f;
	assign  data3[113] = 8'h02;
	assign  data3[114] = 8'h0f;
	assign  data3[115] = 8'h05;
	assign  data3[116] = 8'h04;
	assign  data3[117] = 8'h24;
	assign  data3[118] = 8'h40;
	assign  data3[119] = 8'ha0;
	assign  data3[120] = 8'h32;
	assign  data3[121] = 8'h10;	
	assign  data3[122] = 8'h02;
	assign  data3[123] = 8'h18;
	assign  data3[124] = 8'h10;
	assign  data3[125] = 8'h66;
	assign  data3[126] = 8'h11;
	assign  data3[127] = 8'h18;
	assign  data3[128] = 8'h07;
	assign  data3[129] = 8'h34;
	assign  data3[130] = 8'h60;
	assign  data3[131] = 8'h55;
	assign  data3[132] = 8'h55;
	assign  data3[133] = 8'h55;
	assign  data3[134] = 8'h15;
	assign  data3[135] = 8'hfb;
	assign  data3[136] = 8'hff;
	assign  data3[137] = 8'hff;
	assign  data3[138] = 8'hff;
	assign  data3[139] = 8'hf8;
	assign  data3[140] = 8'h15;
	assign  data3[141] = 8'h08;
	assign  data3[142] = 8'h01;
	assign  data3[143] = 8'hc0;
	assign  data3[144] = 8'h20;
	assign  data3[145] = 8'h40;
	assign  data3[146] = 8'h40;
	assign  data3[147] = 8'h1a;
	assign  data3[148] = 8'hc3;
	assign  data3[149] = 8'h02;	
	assign  data3[150] = 8'h08;
	assign  data3[151] = 8'h0f;
	assign  data3[152] = 8'hff;
	assign  data3[153] = 8'hdd;
	assign  data3[154] = 8'h0a;
	assign  data3[155] = 8'h10;
	assign  data3[156] = 8'h40;


	localparam  idle = 4'd0;
	localparam  s0 = 4'd1;
	localparam  s1 = 4'd2;
	localparam  s2 = 4'd3;
	localparam  s3 = 4'd4;
	localparam  s4 = 4'd5;
	localparam  s5 = 4'd6;
	localparam  s6 = 4'd7;
	localparam  s7 = 4'd8;
	localparam  s8 = 4'd9;

	reg [3:0]state;
	reg [31:0]cnt_wait;
	reg [9:0]cnt_clk;
	reg [2:0]cnt_bit;
	reg [7:0]cnt_all;
	reg sda_reg;

	always @(posedge clk or negedge rst_n) begin
		if(~rst_n)
			cnt_wait <= 0;
		else if(state == idle)
			cnt_wait <= cnt_wait + 1'b1;
		else if(cnt_clk == 32'd50000)
			cnt_wait <= 0;
		else
			cnt_wait <= 0;
	end

	always @(posedge clk or negedge rst_n) begin
		if(~rst_n)
			cnt_clk <= 0;
		else if(state == idle)
			cnt_clk <= 0;
		else if(cnt_clk == cnt_clk_max)
			cnt_clk <= 0;
		else
			cnt_clk <= cnt_clk + 1'b1;
	end

	always @(posedge clk or negedge rst_n) begin
		if(~rst_n)
			cnt_bit <= 0;
		else if((state == idle)||(state == s0)||(state == s2)||(state == s4)||(state == s6)||(state == s7))
			cnt_bit <= 0;
		else if((state != idle)&&(cnt_clk == cnt_clk_max))
			cnt_bit <= cnt_bit + 1'b1;
		else
			cnt_bit <= cnt_bit;
	end

	always @(posedge clk or negedge rst_n) begin
		if(~rst_n)
			cnt_all <= 0;
		else if((state == s7)&&(cnt_clk == cnt_clk_max))
			cnt_all <= cnt_all + 1'b1;
		else if(cnt_all == 8'd157)
			cnt_all <= 8'd157;
		else
			cnt_all <= cnt_all;
	end

	always @(posedge clk or negedge rst_n) begin
		if(~rst_n)
			state <= idle;
		else
		begin
			case(state)
			idle:if(cnt_wait == 32'd50000)
					state <= s0;
				else
					state <= idle;
			s0:if(cnt_clk == cnt_clk_max)
					state <= s1;
				else
					state <= s0;
			s1:if((cnt_bit == 7)&&(cnt_clk == cnt_clk_max))
					state <= s2;
				else
					state <= s1;
			s2:if(cnt_clk == cnt_clk_max)
					state <= s3;
				else
					state <= s2;
			s3:if((cnt_bit == 7)&&(cnt_clk == cnt_clk_max))
					state <= s4;
				else
					state <= s3;
			s4:if(cnt_clk == cnt_clk_max)
					state <= s5;
				else
					state <= s4;
			s5:if((cnt_bit == 7)&&(cnt_clk == cnt_clk_max))
					state <= s6;
				else
					state <= s5;
			s6:if(cnt_clk == cnt_clk_max)
					state <= s7;
				else
					state <= s6;
			s7:if(cnt_clk == cnt_clk_max)
					state <= s8;
				else
					state <= s7;
			s8:if(cnt_all == 8'd157)
					state <= s8;
			else
					state <= idle;
			default:state <= idle;
			endcase
		end
	end

	always @(posedge clk or negedge rst_n) begin
		if(~rst_n)
			scl <= 1;
		else if(state == idle)
			scl <= 1;
		else if(state == s7)
			scl <= 1;
		else if(state == s0)
		begin
			if(cnt_clk == 3*cnt_clk_max/4)
				scl <= ~scl;
			else
				scl <= scl;
		end
		else if(cnt_clk == cnt_clk_max/4)
			scl <= ~scl;
		else if(cnt_clk == 3*cnt_clk_max/4)
			scl <= ~scl;
	end

	always @(posedge clk or negedge rst_n) begin
		if(~rst_n)
			sda_reg <= 1;
		else if(state == s1)
			sda_reg <= data1[7 - cnt_bit];
		else if(state == s3)
			sda_reg <= data2[cnt_all][7 - cnt_bit];
		else if(state == s5)
			sda_reg <= data3[cnt_all][7 - cnt_bit];
		else if(state == s0)
		begin
			if(cnt_clk == cnt_clk_max/2)
				sda_reg <= 0;
			else
				sda_reg <= sda_reg;
		end
		else if(state == s7)
		begin
			if(cnt_clk >= cnt_clk_max/2)
				sda_reg <= 1;
			else
				sda_reg <= 0;
		end
		else
			sda_reg <= 1;
	end

	assign   sda = ((state == s2)||(state == s4)||(state == s6)) ? 1'bz : sda_reg;

endmodule
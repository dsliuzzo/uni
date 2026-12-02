// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Wed Dec  2 16:42:48 2026
// Host        : VivobookDavide running 64-bit CachyOS
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/dsliuzzo/Documents/uni/code/elettronica/project_2/project_2.sim/sim_1/synth/timing/xsim/testb_time_synth.v
// Design      : Circ1
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z020clg400-3
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"VHDL\"\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"18.250000 seconds\"\n    }\n  }\n}" *) 
module Circ1
   (A,
    B,
    C0,
    C1,
    clk,
    S);
  input [7:0]A;
  input [7:0]B;
  input C0;
  input C1;
  input clk;
  output [9:0]S;

  wire [7:0]A;
  wire [7:0]A_IBUF;
  wire [7:0]B;
  wire [7:0]B_IBUF;
  wire C0;
  wire C0_IBUF;
  wire C1;
  wire C1_IBUF;
  wire [9:0]RS;
  wire [9:0]S;
  wire \S[2]_i_2_n_0 ;
  wire \S[3]_i_2_n_0 ;
  wire \S[4]_i_2_n_0 ;
  wire \S[4]_i_3_n_0 ;
  wire \S[4]_i_4_n_0 ;
  wire \S[5]_i_2_n_0 ;
  wire \S[9]_i_2_n_0 ;
  wire \S[9]_i_3_n_0 ;
  wire \S[9]_i_4_n_0 ;
  wire \S[9]_i_5_n_0 ;
  wire \S[9]_i_6_n_0 ;
  wire \S[9]_i_7_n_0 ;
  wire \S[9]_i_8_n_0 ;
  wire [9:0]S_OBUF;
  wire [7:7]\adder/p__8 ;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;

initial begin
 $sdf_annotate("testb_time_synth.sdf",,,,"tool_control");
end
  IBUF \A_IBUF[0]_inst 
       (.I(A[0]),
        .O(A_IBUF[0]));
  IBUF \A_IBUF[1]_inst 
       (.I(A[1]),
        .O(A_IBUF[1]));
  IBUF \A_IBUF[2]_inst 
       (.I(A[2]),
        .O(A_IBUF[2]));
  IBUF \A_IBUF[3]_inst 
       (.I(A[3]),
        .O(A_IBUF[3]));
  IBUF \A_IBUF[4]_inst 
       (.I(A[4]),
        .O(A_IBUF[4]));
  IBUF \A_IBUF[5]_inst 
       (.I(A[5]),
        .O(A_IBUF[5]));
  IBUF \A_IBUF[6]_inst 
       (.I(A[6]),
        .O(A_IBUF[6]));
  IBUF \A_IBUF[7]_inst 
       (.I(A[7]),
        .O(A_IBUF[7]));
  IBUF \B_IBUF[0]_inst 
       (.I(B[0]),
        .O(B_IBUF[0]));
  IBUF \B_IBUF[1]_inst 
       (.I(B[1]),
        .O(B_IBUF[1]));
  IBUF \B_IBUF[2]_inst 
       (.I(B[2]),
        .O(B_IBUF[2]));
  IBUF \B_IBUF[3]_inst 
       (.I(B[3]),
        .O(B_IBUF[3]));
  IBUF \B_IBUF[4]_inst 
       (.I(B[4]),
        .O(B_IBUF[4]));
  IBUF \B_IBUF[5]_inst 
       (.I(B[5]),
        .O(B_IBUF[5]));
  IBUF \B_IBUF[6]_inst 
       (.I(B[6]),
        .O(B_IBUF[6]));
  IBUF \B_IBUF[7]_inst 
       (.I(B[7]),
        .O(B_IBUF[7]));
  IBUF C0_IBUF_inst
       (.I(C0),
        .O(C0_IBUF));
  IBUF C1_IBUF_inst
       (.I(C1),
        .O(C1_IBUF));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hD2)) 
    \S[0]_i_1 
       (.I0(A_IBUF[0]),
        .I1(C1_IBUF),
        .I2(B_IBUF[0]),
        .O(RS[0]));
  LUT6 #(
    .INIT(64'h929D38376D62C7C8)) 
    \S[1]_i_1 
       (.I0(B_IBUF[0]),
        .I1(A_IBUF[0]),
        .I2(C1_IBUF),
        .I3(A_IBUF[1]),
        .I4(C0_IBUF),
        .I5(B_IBUF[1]),
        .O(RS[1]));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[2]_i_1 
       (.I0(\S[2]_i_2_n_0 ),
        .I1(A_IBUF[1]),
        .I2(C1_IBUF),
        .I3(A_IBUF[2]),
        .I4(C0_IBUF),
        .I5(B_IBUF[2]),
        .O(RS[2]));
  LUT6 #(
    .INIT(64'h7C04FE7C7C042C04)) 
    \S[2]_i_2 
       (.I0(B_IBUF[0]),
        .I1(C0_IBUF),
        .I2(B_IBUF[1]),
        .I3(A_IBUF[0]),
        .I4(C1_IBUF),
        .I5(A_IBUF[1]),
        .O(\S[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[3]_i_1 
       (.I0(\S[3]_i_2_n_0 ),
        .I1(A_IBUF[2]),
        .I2(C1_IBUF),
        .I3(A_IBUF[3]),
        .I4(C0_IBUF),
        .I5(B_IBUF[3]),
        .O(RS[3]));
  LUT6 #(
    .INIT(64'hBE28BEBEBE282828)) 
    \S[3]_i_2 
       (.I0(\S[2]_i_2_n_0 ),
        .I1(C0_IBUF),
        .I2(B_IBUF[2]),
        .I3(A_IBUF[1]),
        .I4(C1_IBUF),
        .I5(A_IBUF[2]),
        .O(\S[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[4]_i_1 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(A_IBUF[3]),
        .I2(C1_IBUF),
        .I3(A_IBUF[4]),
        .I4(C0_IBUF),
        .I5(B_IBUF[4]),
        .O(RS[4]));
  LUT6 #(
    .INIT(64'hB2FFFFE800E8B200)) 
    \S[4]_i_2 
       (.I0(\S[2]_i_2_n_0 ),
        .I1(B_IBUF[2]),
        .I2(\S[4]_i_3_n_0 ),
        .I3(C0_IBUF),
        .I4(B_IBUF[3]),
        .I5(\S[4]_i_4_n_0 ),
        .O(\S[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \S[4]_i_3 
       (.I0(A_IBUF[1]),
        .I1(C1_IBUF),
        .I2(A_IBUF[2]),
        .O(\S[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \S[4]_i_4 
       (.I0(A_IBUF[2]),
        .I1(C1_IBUF),
        .I2(A_IBUF[3]),
        .O(\S[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[5]_i_1 
       (.I0(\S[5]_i_2_n_0 ),
        .I1(A_IBUF[4]),
        .I2(C1_IBUF),
        .I3(A_IBUF[5]),
        .I4(C0_IBUF),
        .I5(B_IBUF[5]),
        .O(RS[5]));
  LUT6 #(
    .INIT(64'hBE28BEBEBE282828)) 
    \S[5]_i_2 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(C0_IBUF),
        .I2(B_IBUF[4]),
        .I3(A_IBUF[3]),
        .I4(C1_IBUF),
        .I5(A_IBUF[4]),
        .O(\S[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[6]_i_1 
       (.I0(\S[9]_i_5_n_0 ),
        .I1(A_IBUF[5]),
        .I2(C1_IBUF),
        .I3(A_IBUF[6]),
        .I4(C0_IBUF),
        .I5(B_IBUF[6]),
        .O(RS[6]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h41D7BE28)) 
    \S[7]_i_1 
       (.I0(\S[9]_i_3_n_0 ),
        .I1(B_IBUF[6]),
        .I2(C0_IBUF),
        .I3(\S[9]_i_5_n_0 ),
        .I4(\adder/p__8 ),
        .O(RS[7]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h99966696)) 
    \S[7]_i_2 
       (.I0(B_IBUF[7]),
        .I1(C0_IBUF),
        .I2(A_IBUF[7]),
        .I3(C1_IBUF),
        .I4(A_IBUF[6]),
        .O(\adder/p__8 ));
  LUT6 #(
    .INIT(64'hFEEA0115577FA880)) 
    \S[8]_i_1 
       (.I0(\S[9]_i_2_n_0 ),
        .I1(\S[9]_i_3_n_0 ),
        .I2(\S[9]_i_4_n_0 ),
        .I3(\S[9]_i_5_n_0 ),
        .I4(A_IBUF[7]),
        .I5(\S[9]_i_6_n_0 ),
        .O(RS[8]));
  LUT6 #(
    .INIT(64'hFFFF0115577F0000)) 
    \S[9]_i_1 
       (.I0(\S[9]_i_2_n_0 ),
        .I1(\S[9]_i_3_n_0 ),
        .I2(\S[9]_i_4_n_0 ),
        .I3(\S[9]_i_5_n_0 ),
        .I4(A_IBUF[7]),
        .I5(\S[9]_i_6_n_0 ),
        .O(RS[9]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_2 
       (.I0(A_IBUF[6]),
        .I1(C1_IBUF),
        .I2(A_IBUF[7]),
        .O(\S[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_3 
       (.I0(A_IBUF[5]),
        .I1(C1_IBUF),
        .I2(A_IBUF[6]),
        .O(\S[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \S[9]_i_4 
       (.I0(C0_IBUF),
        .I1(B_IBUF[6]),
        .O(\S[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hB2FFFFE800E8B200)) 
    \S[9]_i_5 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(B_IBUF[4]),
        .I2(\S[9]_i_7_n_0 ),
        .I3(C0_IBUF),
        .I4(B_IBUF[5]),
        .I5(\S[9]_i_8_n_0 ),
        .O(\S[9]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \S[9]_i_6 
       (.I0(C0_IBUF),
        .I1(B_IBUF[7]),
        .O(\S[9]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_7 
       (.I0(A_IBUF[3]),
        .I1(C1_IBUF),
        .I2(A_IBUF[4]),
        .O(\S[9]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_8 
       (.I0(A_IBUF[4]),
        .I1(C1_IBUF),
        .I2(A_IBUF[5]),
        .O(\S[9]_i_8_n_0 ));
  OBUF \S_OBUF[0]_inst 
       (.I(S_OBUF[0]),
        .O(S[0]));
  OBUF \S_OBUF[1]_inst 
       (.I(S_OBUF[1]),
        .O(S[1]));
  OBUF \S_OBUF[2]_inst 
       (.I(S_OBUF[2]),
        .O(S[2]));
  OBUF \S_OBUF[3]_inst 
       (.I(S_OBUF[3]),
        .O(S[3]));
  OBUF \S_OBUF[4]_inst 
       (.I(S_OBUF[4]),
        .O(S[4]));
  OBUF \S_OBUF[5]_inst 
       (.I(S_OBUF[5]),
        .O(S[5]));
  OBUF \S_OBUF[6]_inst 
       (.I(S_OBUF[6]),
        .O(S[6]));
  OBUF \S_OBUF[7]_inst 
       (.I(S_OBUF[7]),
        .O(S[7]));
  OBUF \S_OBUF[8]_inst 
       (.I(S_OBUF[8]),
        .O(S[8]));
  OBUF \S_OBUF[9]_inst 
       (.I(S_OBUF[9]),
        .O(S[9]));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[0]),
        .Q(S_OBUF[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[1]),
        .Q(S_OBUF[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[2]),
        .Q(S_OBUF[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[3]),
        .Q(S_OBUF[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[4]),
        .Q(S_OBUF[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[5]),
        .Q(S_OBUF[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[6]),
        .Q(S_OBUF[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[7]),
        .Q(S_OBUF[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[8]),
        .Q(S_OBUF[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[9]),
        .Q(S_OBUF[9]),
        .R(1'b0));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif

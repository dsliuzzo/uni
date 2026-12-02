// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Wed Dec  2 12:39:11 2026
// Host        : VivobookDavide running 64-bit CachyOS
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/dsliuzzo/Documents/uni/code/elettronica/lezione_30_11/lezione_30_11.sim/sim_1/impl/timing/xsim/TestAddSub_time_impl.v
// Design      : AddSub
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z010clg225-3
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "4edbd307" *) (* n = "8" *) 
(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Power Summary\": {\n      \"Dynamic Power\": {\n        \"Value\": \"0.013\"\n      },\n      \"Static Power\": {\n        \"Value\": \"0.092\"\n      },\n      \"Total Power\": {\n        \"Value\": \"0.105\"\n      }\n    },\n    \"Timing Summary\": {\n      \"Status\": \"All user specified timing constraints are met.\",\n      \"Timing requirement\": \"5.000000\",\n      \"Total Hold Slack (THS)\": \"0.000000\",\n      \"Total Negative Slack (TNS)\": \"0.000000\",\n      \"Worst Hold Slack (WHS)\": \"0.211921\",\n      \"Worst Negative Slack (WNS)\": \"2.432629\"\n    },\n    \"Utilization Report\": {\n      \"BRAM\": {\n        \"Available\": \"60\",\n        \"Utilization\": \"0\"\n      },\n      \"BUFGCTRL\": {\n        \"Available\": \"32\",\n        \"Utilization\": \"1\"\n      },\n      \"DSP\": {\n        \"Available\": \"80\",\n        \"Utilization\": \"0\"\n      },\n      \"F7MUX\": {\n        \"Available\": \"8800\",\n        \"Utilization\": \"0\"\n      },\n      \"F8MUX\": {\n        \"Available\": \"4400\",\n        \"Utilization\": \"0\"\n      },\n      \"LUT\": {\n        \"Available\": \"17600\",\n        \"Utilization\": \"11\"\n      },\n      \"LUTAsLogic\": {\n        \"Available\": \"17600\",\n        \"Utilization\": \"11\"\n      },\n      \"LUTAsMem\": {\n        \"Available\": \"6000\",\n        \"Utilization\": \"0\"\n      },\n      \"MMCM\": {\n        \"Available\": \"2\",\n        \"Utilization\": \"0\"\n      },\n      \"PLL\": {\n        \"Available\": \"2\",\n        \"Utilization\": \"0\"\n      },\n      \"REG\": {\n        \"Available\": \"35200\",\n        \"Utilization\": \"26\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"VHDL\"\n    },\n    \"Implementation\": {\n      \"Opt Design\": {\n        \"Run Time\": \"8 seconds\"\n      },\n      \"Place Design\": {\n        \"Run Time\": \"1.420000 seconds\"\n      },\n      \"Route Design\": {\n        \"Run Time\": \"9.350000 seconds\"\n      }\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"29.420000 seconds\"\n    }\n  }\n}" *) 
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module AddSub
   (clk,
    C,
    A,
    B,
    Ris);
  input clk;
  input C;
  input [7:0]A;
  input [7:0]B;
  output [8:0]Ris;

  wire [7:0]A;
  wire [7:0]A_IBUF;
  wire [7:0]B;
  wire [7:0]B_IBUF;
  wire C;
  wire C_IBUF;
  wire [7:0]RA;
  wire [7:0]RB;
  wire [8:0]Ris;
  wire [8:0]Ris_OBUF;
  wire [8:0]S;
  wire [0:0]carry;
  wire [6:2]carry__0;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;

initial begin
 $sdf_annotate("TestAddSub_time_impl.sdf",,,,"tool_control");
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
  IBUF C_IBUF_inst
       (.I(C),
        .O(C_IBUF));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[0]),
        .Q(RA[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[1]),
        .Q(RA[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[2]),
        .Q(RA[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[3]),
        .Q(RA[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[4]),
        .Q(RA[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[5]),
        .Q(RA[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[6]),
        .Q(RA[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[7]),
        .Q(RA[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[0]),
        .Q(RB[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[1]),
        .Q(RB[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[2]),
        .Q(RB[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[3]),
        .Q(RB[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[4]),
        .Q(RB[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[5]),
        .Q(RB[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[6]),
        .Q(RB[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[7]),
        .Q(RB[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    RC_reg
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF),
        .Q(carry),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \Ris[0]_i_1 
       (.I0(RA[0]),
        .I1(RB[0]),
        .O(S[0]));
  LUT5 #(
    .INIT(32'h4B87B478)) 
    \Ris[1]_i_1 
       (.I0(RA[0]),
        .I1(RB[0]),
        .I2(RA[1]),
        .I3(carry),
        .I4(RB[1]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'h6996)) 
    \Ris[2]_i_1 
       (.I0(carry__0[2]),
        .I1(RA[2]),
        .I2(carry),
        .I3(RB[2]),
        .O(S[2]));
  LUT6 #(
    .INIT(64'h4DB2E817B24D17E8)) 
    \Ris[3]_i_1 
       (.I0(RA[2]),
        .I1(RB[2]),
        .I2(carry__0[2]),
        .I3(RA[3]),
        .I4(carry),
        .I5(RB[3]),
        .O(S[3]));
  LUT5 #(
    .INIT(32'hF7EA40A2)) 
    \Ris[3]_i_2 
       (.I0(carry),
        .I1(RB[0]),
        .I2(RA[0]),
        .I3(RB[1]),
        .I4(RA[1]),
        .O(carry__0[2]));
  LUT4 #(
    .INIT(16'h6996)) 
    \Ris[4]_i_1 
       (.I0(carry__0[4]),
        .I1(RA[4]),
        .I2(carry),
        .I3(RB[4]),
        .O(S[4]));
  LUT6 #(
    .INIT(64'h4DB2E817B24D17E8)) 
    \Ris[5]_i_1 
       (.I0(RA[4]),
        .I1(RB[4]),
        .I2(carry__0[4]),
        .I3(RA[5]),
        .I4(carry),
        .I5(RB[5]),
        .O(S[5]));
  LUT6 #(
    .INIT(64'hBF2FFEF80E08B020)) 
    \Ris[5]_i_2 
       (.I0(carry__0[2]),
        .I1(RB[2]),
        .I2(carry),
        .I3(RA[2]),
        .I4(RB[3]),
        .I5(RA[3]),
        .O(carry__0[4]));
  LUT4 #(
    .INIT(16'h6996)) 
    \Ris[6]_i_1 
       (.I0(carry__0[6]),
        .I1(RA[6]),
        .I2(carry),
        .I3(RB[6]),
        .O(S[6]));
  LUT6 #(
    .INIT(64'h4DB2E817B24D17E8)) 
    \Ris[7]_i_1 
       (.I0(RA[6]),
        .I1(RB[6]),
        .I2(carry__0[6]),
        .I3(RA[7]),
        .I4(carry),
        .I5(RB[7]),
        .O(S[7]));
  LUT6 #(
    .INIT(64'h4D00FF17FF4D1700)) 
    \Ris[8]_i_1 
       (.I0(RA[6]),
        .I1(RB[6]),
        .I2(carry__0[6]),
        .I3(RA[7]),
        .I4(carry),
        .I5(RB[7]),
        .O(S[8]));
  LUT6 #(
    .INIT(64'hBF2FFEF80E08B020)) 
    \Ris[8]_i_2 
       (.I0(carry__0[4]),
        .I1(RB[4]),
        .I2(carry),
        .I3(RA[4]),
        .I4(RB[5]),
        .I5(RA[5]),
        .O(carry__0[6]));
  OBUF \Ris_OBUF[0]_inst 
       (.I(Ris_OBUF[0]),
        .O(Ris[0]));
  OBUF \Ris_OBUF[1]_inst 
       (.I(Ris_OBUF[1]),
        .O(Ris[1]));
  OBUF \Ris_OBUF[2]_inst 
       (.I(Ris_OBUF[2]),
        .O(Ris[2]));
  OBUF \Ris_OBUF[3]_inst 
       (.I(Ris_OBUF[3]),
        .O(Ris[3]));
  OBUF \Ris_OBUF[4]_inst 
       (.I(Ris_OBUF[4]),
        .O(Ris[4]));
  OBUF \Ris_OBUF[5]_inst 
       (.I(Ris_OBUF[5]),
        .O(Ris[5]));
  OBUF \Ris_OBUF[6]_inst 
       (.I(Ris_OBUF[6]),
        .O(Ris[6]));
  OBUF \Ris_OBUF[7]_inst 
       (.I(Ris_OBUF[7]),
        .O(Ris[7]));
  OBUF \Ris_OBUF[8]_inst 
       (.I(Ris_OBUF[8]),
        .O(Ris[8]));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[0]),
        .Q(Ris_OBUF[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[1]),
        .Q(Ris_OBUF[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[2]),
        .Q(Ris_OBUF[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[3]),
        .Q(Ris_OBUF[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[4]),
        .Q(Ris_OBUF[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[5]),
        .Q(Ris_OBUF[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[6]),
        .Q(Ris_OBUF[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[7]),
        .Q(Ris_OBUF[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \Ris_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(S[8]),
        .Q(Ris_OBUF[8]),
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

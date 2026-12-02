// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Wed Dec  2 19:39:26 2026
// Host        : VivobookDavide running 64-bit CachyOS
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/dsliuzzo/Documents/uni/code/elettronica/project_2/project_2.sim/sim_1/impl/timing/xsim/testb_time_impl.v
// Design      : Circ1
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z020clg400-3
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "58581a16" *) 
(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Power Summary\": {\n      \"Dynamic Power\": {\n        \"Value\": \"0.020\"\n      },\n      \"Static Power\": {\n        \"Value\": \"0.105\"\n      },\n      \"Total Power\": {\n        \"Value\": \"0.124\"\n      }\n    },\n    \"Simulation\": {\n      \"Target Simulator\": \"XSim\",\n      \"Run Time\": {\n        \"behavioral \": \"5.650000\"\n      }\n    },\n    \"Timing Summary\": {\n      \"Status\": \"All user specified timing constraints are met.\",\n      \"Timing requirement\": \"4.000000\",\n      \"Total Hold Slack (THS)\": \"0.000000\",\n      \"Total Negative Slack (TNS)\": \"0.000000\",\n      \"Worst Hold Slack (WHS)\": \"0.197386\",\n      \"Worst Negative Slack (WNS)\": \"0.760057\"\n    },\n    \"Utilization Report\": {\n      \"BRAM\": {\n        \"Available\": \"140\",\n        \"Utilization\": \"0\"\n      },\n      \"BUFGCTRL\": {\n        \"Available\": \"32\",\n        \"Utilization\": \"1\"\n      },\n      \"DSP\": {\n        \"Available\": \"220\",\n        \"Utilization\": \"0\"\n      },\n      \"F7MUX\": {\n        \"Available\": \"26600\",\n        \"Utilization\": \"0\"\n      },\n      \"F8MUX\": {\n        \"Available\": \"13300\",\n        \"Utilization\": \"0\"\n      },\n      \"LUT\": {\n        \"Available\": \"53200\",\n        \"Utilization\": \"19\"\n      },\n      \"LUTAsLogic\": {\n        \"Available\": \"53200\",\n        \"Utilization\": \"19\"\n      },\n      \"LUTAsMem\": {\n        \"Available\": \"17400\",\n        \"Utilization\": \"0\"\n      },\n      \"MMCM\": {\n        \"Available\": \"4\",\n        \"Utilization\": \"0\"\n      },\n      \"PLL\": {\n        \"Available\": \"4\",\n        \"Utilization\": \"0\"\n      },\n      \"REG\": {\n        \"Available\": \"106400\",\n        \"Utilization\": \"28\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"VHDL\"\n    },\n    \"Implementation\": {\n      \"Opt Design\": {\n        \"Run Time\": \"5 seconds\"\n      },\n      \"Place Design\": {\n        \"Run Time\": \"0.910000 seconds\"\n      },\n      \"Route Design\": {\n        \"Run Time\": \"13.340000 seconds\"\n      }\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"18.860001 seconds\"\n    }\n  }\n}" *) 
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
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
  wire [7:0]RA;
  wire [7:0]RB;
  wire RC0;
  wire RC1;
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
 $sdf_annotate("testb_time_impl.sdf",,,,"tool_control");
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
    RC0_reg
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C0_IBUF),
        .Q(RC0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    RC1_reg
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C1_IBUF),
        .Q(RC1),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hD2)) 
    \S[0]_i_1 
       (.I0(RA[0]),
        .I1(RC1),
        .I2(RB[0]),
        .O(RS[0]));
  LUT6 #(
    .INIT(64'h929D38376D62C7C8)) 
    \S[1]_i_1 
       (.I0(RB[0]),
        .I1(RA[0]),
        .I2(RC1),
        .I3(RA[1]),
        .I4(RC0),
        .I5(RB[1]),
        .O(RS[1]));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[2]_i_1 
       (.I0(\S[2]_i_2_n_0 ),
        .I1(RA[1]),
        .I2(RC1),
        .I3(RA[2]),
        .I4(RC0),
        .I5(RB[2]),
        .O(RS[2]));
  LUT6 #(
    .INIT(64'h7C04FE7C7C042C04)) 
    \S[2]_i_2 
       (.I0(RB[0]),
        .I1(RC0),
        .I2(RB[1]),
        .I3(RA[0]),
        .I4(RC1),
        .I5(RA[1]),
        .O(\S[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[3]_i_1 
       (.I0(\S[3]_i_2_n_0 ),
        .I1(RA[2]),
        .I2(RC1),
        .I3(RA[3]),
        .I4(RC0),
        .I5(RB[3]),
        .O(RS[3]));
  LUT6 #(
    .INIT(64'hBE28BEBEBE282828)) 
    \S[3]_i_2 
       (.I0(\S[2]_i_2_n_0 ),
        .I1(RC0),
        .I2(RB[2]),
        .I3(RA[1]),
        .I4(RC1),
        .I5(RA[2]),
        .O(\S[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[4]_i_1 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(RA[3]),
        .I2(RC1),
        .I3(RA[4]),
        .I4(RC0),
        .I5(RB[4]),
        .O(RS[4]));
  LUT6 #(
    .INIT(64'hB2FFFFE800E8B200)) 
    \S[4]_i_2 
       (.I0(\S[2]_i_2_n_0 ),
        .I1(RB[2]),
        .I2(\S[4]_i_3_n_0 ),
        .I3(RC0),
        .I4(RB[3]),
        .I5(\S[4]_i_4_n_0 ),
        .O(\S[4]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \S[4]_i_3 
       (.I0(RA[1]),
        .I1(RC1),
        .I2(RA[2]),
        .O(\S[4]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \S[4]_i_4 
       (.I0(RA[2]),
        .I1(RC1),
        .I2(RA[3]),
        .O(\S[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[5]_i_1 
       (.I0(\S[5]_i_2_n_0 ),
        .I1(RA[4]),
        .I2(RC1),
        .I3(RA[5]),
        .I4(RC0),
        .I5(RB[5]),
        .O(RS[5]));
  LUT6 #(
    .INIT(64'hBE28BEBEBE282828)) 
    \S[5]_i_2 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(RC0),
        .I2(RB[4]),
        .I3(RA[3]),
        .I4(RC1),
        .I5(RA[4]),
        .O(\S[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h656A9A959A95656A)) 
    \S[6]_i_1 
       (.I0(\S[9]_i_5_n_0 ),
        .I1(RA[5]),
        .I2(RC1),
        .I3(RA[6]),
        .I4(RC0),
        .I5(RB[6]),
        .O(RS[6]));
  LUT5 #(
    .INIT(32'h41D7BE28)) 
    \S[7]_i_1 
       (.I0(\S[9]_i_3_n_0 ),
        .I1(RB[6]),
        .I2(RC0),
        .I3(\S[9]_i_5_n_0 ),
        .I4(\adder/p__8 ),
        .O(RS[7]));
  LUT5 #(
    .INIT(32'h99966696)) 
    \S[7]_i_2 
       (.I0(RB[7]),
        .I1(RC0),
        .I2(RA[7]),
        .I3(RC1),
        .I4(RA[6]),
        .O(\adder/p__8 ));
  LUT6 #(
    .INIT(64'hFEEA0115577FA880)) 
    \S[8]_i_1 
       (.I0(\S[9]_i_2_n_0 ),
        .I1(\S[9]_i_3_n_0 ),
        .I2(\S[9]_i_4_n_0 ),
        .I3(\S[9]_i_5_n_0 ),
        .I4(RA[7]),
        .I5(\S[9]_i_6_n_0 ),
        .O(RS[8]));
  LUT6 #(
    .INIT(64'hFFFF0115577F0000)) 
    \S[9]_i_1 
       (.I0(\S[9]_i_2_n_0 ),
        .I1(\S[9]_i_3_n_0 ),
        .I2(\S[9]_i_4_n_0 ),
        .I3(\S[9]_i_5_n_0 ),
        .I4(RA[7]),
        .I5(\S[9]_i_6_n_0 ),
        .O(RS[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_2 
       (.I0(RA[6]),
        .I1(RC1),
        .I2(RA[7]),
        .O(\S[9]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_3 
       (.I0(RA[5]),
        .I1(RC1),
        .I2(RA[6]),
        .O(\S[9]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \S[9]_i_4 
       (.I0(RC0),
        .I1(RB[6]),
        .O(\S[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hB2FFFFE800E8B200)) 
    \S[9]_i_5 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(RB[4]),
        .I2(\S[9]_i_7_n_0 ),
        .I3(RC0),
        .I4(RB[5]),
        .I5(\S[9]_i_8_n_0 ),
        .O(\S[9]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \S[9]_i_6 
       (.I0(RC0),
        .I1(RB[7]),
        .O(\S[9]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_7 
       (.I0(RA[3]),
        .I1(RC1),
        .I2(RA[4]),
        .O(\S[9]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \S[9]_i_8 
       (.I0(RA[4]),
        .I1(RC1),
        .I2(RA[5]),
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

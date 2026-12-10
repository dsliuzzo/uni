// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Thu Dec 10 09:48:00 2026
// Host        : VivobookDavide running 64-bit CachyOS
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/dsliuzzo/Documents/uni/code/elettronica/project_3/project_3.sim/sim_1/impl/timing/xsim/testb_time_impl.v
// Design      : Circ3
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z020clg400-3
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "e58c3b94" *) 
(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Power Summary\": {\n      \"Dynamic Power\": {\n        \"Value\": \"0.081\"\n      },\n      \"Static Power\": {\n        \"Value\": \"0.106\"\n      },\n      \"Total Power\": {\n        \"Value\": \"0.187\"\n      }\n    },\n    \"Timing Summary\": {\n      \"Status\": \"All user specified timing constraints are met.\",\n      \"Timing requirement\": \"3.000000\",\n      \"Total Hold Slack (THS)\": \"0.000000\",\n      \"Total Negative Slack (TNS)\": \"0.000000\",\n      \"Worst Hold Slack (WHS)\": \"0.142313\",\n      \"Worst Negative Slack (WNS)\": \"0.122432\"\n    },\n    \"Utilization Report\": {\n      \"BRAM\": {\n        \"Available\": \"140\",\n        \"Utilization\": \"0\"\n      },\n      \"BUFGCTRL\": {\n        \"Available\": \"32\",\n        \"Utilization\": \"1\"\n      },\n      \"DSP\": {\n        \"Available\": \"220\",\n        \"Utilization\": \"0\"\n      },\n      \"F7MUX\": {\n        \"Available\": \"26600\",\n        \"Utilization\": \"0\"\n      },\n      \"F8MUX\": {\n        \"Available\": \"13300\",\n        \"Utilization\": \"0\"\n      },\n      \"LUT\": {\n        \"Available\": \"53200\",\n        \"Utilization\": \"149\"\n      },\n      \"LUTAsLogic\": {\n        \"Available\": \"53200\",\n        \"Utilization\": \"149\"\n      },\n      \"LUTAsMem\": {\n        \"Available\": \"17400\",\n        \"Utilization\": \"0\"\n      },\n      \"MMCM\": {\n        \"Available\": \"4\",\n        \"Utilization\": \"0\"\n      },\n      \"PLL\": {\n        \"Available\": \"4\",\n        \"Utilization\": \"0\"\n      },\n      \"REG\": {\n        \"Available\": \"106400\",\n        \"Utilization\": \"217\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Project flow\",\n      \"Top Methodology\": \"VHDL\"\n    },\n    \"Implementation\": {\n      \"Opt Design\": {\n        \"Run Time\": \"5 seconds\"\n      },\n      \"Place Design\": {\n        \"Run Time\": \"6.180000 seconds\"\n      },\n      \"Route Design\": {\n        \"Run Time\": \"13.100000 seconds\"\n      }\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"19.840000 seconds\"\n    }\n  }\n}" *) 
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module Circ3
   (clk,
    A,
    B,
    C,
    D,
    E,
    F,
    S);
  input clk;
  input [15:0]A;
  input [15:0]B;
  input [15:0]C;
  input [15:0]D;
  input [15:0]E;
  input [15:0]F;
  output [18:0]S;

  wire [15:0]A;
  wire [16:1]AB;
  wire [17:1]ABC;
  wire [15:0]A_IBUF;
  wire [15:0]B;
  wire [15:0]B_IBUF;
  wire [15:0]C;
  wire [15:0]C_IBUF;
  wire [15:0]D;
  wire [16:1]DE;
  wire [17:1]DEF;
  wire [15:0]D_IBUF;
  wire [15:0]E;
  wire [15:0]E_IBUF;
  wire [15:0]F;
  wire [15:0]F_IBUF;
  wire \RABC[10]_i_2_n_0 ;
  wire \RABC[12]_i_2_n_0 ;
  wire \RABC[14]_i_2_n_0 ;
  wire \RABC[17]_i_2_n_0 ;
  wire \RABC[17]_i_3_n_0 ;
  wire \RABC[17]_i_4_n_0 ;
  wire \RABC[17]_i_5_n_0 ;
  wire \RABC[4]_i_2_n_0 ;
  wire \RABC[6]_i_2_n_0 ;
  wire \RABC[8]_i_2_n_0 ;
  wire \RABC_reg_n_0_[0] ;
  wire \RABC_reg_n_0_[10] ;
  wire \RABC_reg_n_0_[11] ;
  wire \RABC_reg_n_0_[12] ;
  wire \RABC_reg_n_0_[13] ;
  wire \RABC_reg_n_0_[14] ;
  wire \RABC_reg_n_0_[15] ;
  wire \RABC_reg_n_0_[16] ;
  wire \RABC_reg_n_0_[17] ;
  wire \RABC_reg_n_0_[1] ;
  wire \RABC_reg_n_0_[2] ;
  wire \RABC_reg_n_0_[3] ;
  wire \RABC_reg_n_0_[4] ;
  wire \RABC_reg_n_0_[5] ;
  wire \RABC_reg_n_0_[6] ;
  wire \RABC_reg_n_0_[7] ;
  wire \RABC_reg_n_0_[8] ;
  wire \RABC_reg_n_0_[9] ;
  wire \RAB[10]_i_2_n_0 ;
  wire \RAB[12]_i_2_n_0 ;
  wire \RAB[14]_i_2_n_0 ;
  wire \RAB[16]_i_2_n_0 ;
  wire \RAB[16]_i_3_n_0 ;
  wire \RAB[16]_i_4_n_0 ;
  wire \RAB[16]_i_5_n_0 ;
  wire \RAB[4]_i_2_n_0 ;
  wire \RAB[6]_i_2_n_0 ;
  wire \RAB[8]_i_2_n_0 ;
  wire \RAB_reg_n_0_[0] ;
  wire \RAB_reg_n_0_[10] ;
  wire \RAB_reg_n_0_[11] ;
  wire \RAB_reg_n_0_[12] ;
  wire \RAB_reg_n_0_[13] ;
  wire \RAB_reg_n_0_[14] ;
  wire \RAB_reg_n_0_[15] ;
  wire \RAB_reg_n_0_[16] ;
  wire \RAB_reg_n_0_[1] ;
  wire \RAB_reg_n_0_[2] ;
  wire \RAB_reg_n_0_[3] ;
  wire \RAB_reg_n_0_[4] ;
  wire \RAB_reg_n_0_[5] ;
  wire \RAB_reg_n_0_[6] ;
  wire \RAB_reg_n_0_[7] ;
  wire \RAB_reg_n_0_[8] ;
  wire \RAB_reg_n_0_[9] ;
  wire \RA_reg_n_0_[0] ;
  wire \RA_reg_n_0_[10] ;
  wire \RA_reg_n_0_[11] ;
  wire \RA_reg_n_0_[12] ;
  wire \RA_reg_n_0_[13] ;
  wire \RA_reg_n_0_[14] ;
  wire \RA_reg_n_0_[15] ;
  wire \RA_reg_n_0_[1] ;
  wire \RA_reg_n_0_[2] ;
  wire \RA_reg_n_0_[3] ;
  wire \RA_reg_n_0_[4] ;
  wire \RA_reg_n_0_[5] ;
  wire \RA_reg_n_0_[6] ;
  wire \RA_reg_n_0_[7] ;
  wire \RA_reg_n_0_[8] ;
  wire \RA_reg_n_0_[9] ;
  wire \RB_reg_n_0_[0] ;
  wire \RB_reg_n_0_[10] ;
  wire \RB_reg_n_0_[11] ;
  wire \RB_reg_n_0_[12] ;
  wire \RB_reg_n_0_[13] ;
  wire \RB_reg_n_0_[14] ;
  wire \RB_reg_n_0_[15] ;
  wire \RB_reg_n_0_[1] ;
  wire \RB_reg_n_0_[2] ;
  wire \RB_reg_n_0_[3] ;
  wire \RB_reg_n_0_[4] ;
  wire \RB_reg_n_0_[5] ;
  wire \RB_reg_n_0_[6] ;
  wire \RB_reg_n_0_[7] ;
  wire \RB_reg_n_0_[8] ;
  wire \RB_reg_n_0_[9] ;
  wire [15:0]RC;
  wire [15:0]RD;
  wire [16:0]RDE;
  wire [17:0]RDEF;
  wire \RDEF[10]_i_2_n_0 ;
  wire \RDEF[12]_i_2_n_0 ;
  wire \RDEF[14]_i_2_n_0 ;
  wire \RDEF[17]_i_2_n_0 ;
  wire \RDEF[17]_i_3_n_0 ;
  wire \RDEF[17]_i_4_n_0 ;
  wire \RDEF[17]_i_5_n_0 ;
  wire \RDEF[4]_i_2_n_0 ;
  wire \RDEF[6]_i_2_n_0 ;
  wire \RDEF[8]_i_2_n_0 ;
  wire \RDE[10]_i_2_n_0 ;
  wire \RDE[12]_i_2_n_0 ;
  wire \RDE[14]_i_2_n_0 ;
  wire \RDE[16]_i_2_n_0 ;
  wire \RDE[16]_i_3_n_0 ;
  wire \RDE[16]_i_4_n_0 ;
  wire \RDE[16]_i_5_n_0 ;
  wire \RDE[4]_i_2_n_0 ;
  wire \RDE[6]_i_2_n_0 ;
  wire \RDE[8]_i_2_n_0 ;
  wire [15:0]RE;
  wire [15:0]RF;
  wire [15:0]RRC;
  wire [15:0]RRF;
  wire [18:1]RS;
  wire [18:0]S;
  wire \S[10]_i_2_n_0 ;
  wire \S[12]_i_2_n_0 ;
  wire \S[13]_i_2_n_0 ;
  wire \S[13]_i_3_n_0 ;
  wire \S[13]_i_4_n_0 ;
  wire \S[16]_i_2_n_0 ;
  wire \S[17]_i_2_n_0 ;
  wire \S[18]_i_5_n_0 ;
  wire \S[4]_i_2_n_0 ;
  wire \S[6]_i_2_n_0 ;
  wire \S[8]_i_2_n_0 ;
  wire [18:0]S_OBUF;
  wire [0:0]\add11/p ;
  wire [5:5]\add11/p__15 ;
  wire [0:0]\add12/p ;
  wire [5:5]\add12/p__15 ;
  wire [0:0]\add21/p ;
  wire [5:5]\add21/p__16 ;
  wire [0:0]\add22/p ;
  wire [5:5]\add22/p__16 ;
  wire [0:0]\addSum/p ;
  wire [17:5]\addSum/p__17 ;
  wire [5:5]c1;
  wire [5:5]c10_out;
  wire [5:5]c10_out__0;
  wire [5:5]c10_out__1;
  wire [5:5]c10_out__2;
  wire [15:5]c10_out__3;
  wire [5:5]c1__0;
  wire [5:5]c1__1;
  wire [5:5]c1__2;
  wire [15:5]c1__3;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;

initial begin
 $sdf_annotate("testb_time_impl.sdf",,,,"tool_control");
end
  IBUF \A_IBUF[0]_inst 
       (.I(A[0]),
        .O(A_IBUF[0]));
  IBUF \A_IBUF[10]_inst 
       (.I(A[10]),
        .O(A_IBUF[10]));
  IBUF \A_IBUF[11]_inst 
       (.I(A[11]),
        .O(A_IBUF[11]));
  IBUF \A_IBUF[12]_inst 
       (.I(A[12]),
        .O(A_IBUF[12]));
  IBUF \A_IBUF[13]_inst 
       (.I(A[13]),
        .O(A_IBUF[13]));
  IBUF \A_IBUF[14]_inst 
       (.I(A[14]),
        .O(A_IBUF[14]));
  IBUF \A_IBUF[15]_inst 
       (.I(A[15]),
        .O(A_IBUF[15]));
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
  IBUF \A_IBUF[8]_inst 
       (.I(A[8]),
        .O(A_IBUF[8]));
  IBUF \A_IBUF[9]_inst 
       (.I(A[9]),
        .O(A_IBUF[9]));
  IBUF \B_IBUF[0]_inst 
       (.I(B[0]),
        .O(B_IBUF[0]));
  IBUF \B_IBUF[10]_inst 
       (.I(B[10]),
        .O(B_IBUF[10]));
  IBUF \B_IBUF[11]_inst 
       (.I(B[11]),
        .O(B_IBUF[11]));
  IBUF \B_IBUF[12]_inst 
       (.I(B[12]),
        .O(B_IBUF[12]));
  IBUF \B_IBUF[13]_inst 
       (.I(B[13]),
        .O(B_IBUF[13]));
  IBUF \B_IBUF[14]_inst 
       (.I(B[14]),
        .O(B_IBUF[14]));
  IBUF \B_IBUF[15]_inst 
       (.I(B[15]),
        .O(B_IBUF[15]));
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
  IBUF \B_IBUF[8]_inst 
       (.I(B[8]),
        .O(B_IBUF[8]));
  IBUF \B_IBUF[9]_inst 
       (.I(B[9]),
        .O(B_IBUF[9]));
  IBUF \C_IBUF[0]_inst 
       (.I(C[0]),
        .O(C_IBUF[0]));
  IBUF \C_IBUF[10]_inst 
       (.I(C[10]),
        .O(C_IBUF[10]));
  IBUF \C_IBUF[11]_inst 
       (.I(C[11]),
        .O(C_IBUF[11]));
  IBUF \C_IBUF[12]_inst 
       (.I(C[12]),
        .O(C_IBUF[12]));
  IBUF \C_IBUF[13]_inst 
       (.I(C[13]),
        .O(C_IBUF[13]));
  IBUF \C_IBUF[14]_inst 
       (.I(C[14]),
        .O(C_IBUF[14]));
  IBUF \C_IBUF[15]_inst 
       (.I(C[15]),
        .O(C_IBUF[15]));
  IBUF \C_IBUF[1]_inst 
       (.I(C[1]),
        .O(C_IBUF[1]));
  IBUF \C_IBUF[2]_inst 
       (.I(C[2]),
        .O(C_IBUF[2]));
  IBUF \C_IBUF[3]_inst 
       (.I(C[3]),
        .O(C_IBUF[3]));
  IBUF \C_IBUF[4]_inst 
       (.I(C[4]),
        .O(C_IBUF[4]));
  IBUF \C_IBUF[5]_inst 
       (.I(C[5]),
        .O(C_IBUF[5]));
  IBUF \C_IBUF[6]_inst 
       (.I(C[6]),
        .O(C_IBUF[6]));
  IBUF \C_IBUF[7]_inst 
       (.I(C[7]),
        .O(C_IBUF[7]));
  IBUF \C_IBUF[8]_inst 
       (.I(C[8]),
        .O(C_IBUF[8]));
  IBUF \C_IBUF[9]_inst 
       (.I(C[9]),
        .O(C_IBUF[9]));
  IBUF \D_IBUF[0]_inst 
       (.I(D[0]),
        .O(D_IBUF[0]));
  IBUF \D_IBUF[10]_inst 
       (.I(D[10]),
        .O(D_IBUF[10]));
  IBUF \D_IBUF[11]_inst 
       (.I(D[11]),
        .O(D_IBUF[11]));
  IBUF \D_IBUF[12]_inst 
       (.I(D[12]),
        .O(D_IBUF[12]));
  IBUF \D_IBUF[13]_inst 
       (.I(D[13]),
        .O(D_IBUF[13]));
  IBUF \D_IBUF[14]_inst 
       (.I(D[14]),
        .O(D_IBUF[14]));
  IBUF \D_IBUF[15]_inst 
       (.I(D[15]),
        .O(D_IBUF[15]));
  IBUF \D_IBUF[1]_inst 
       (.I(D[1]),
        .O(D_IBUF[1]));
  IBUF \D_IBUF[2]_inst 
       (.I(D[2]),
        .O(D_IBUF[2]));
  IBUF \D_IBUF[3]_inst 
       (.I(D[3]),
        .O(D_IBUF[3]));
  IBUF \D_IBUF[4]_inst 
       (.I(D[4]),
        .O(D_IBUF[4]));
  IBUF \D_IBUF[5]_inst 
       (.I(D[5]),
        .O(D_IBUF[5]));
  IBUF \D_IBUF[6]_inst 
       (.I(D[6]),
        .O(D_IBUF[6]));
  IBUF \D_IBUF[7]_inst 
       (.I(D[7]),
        .O(D_IBUF[7]));
  IBUF \D_IBUF[8]_inst 
       (.I(D[8]),
        .O(D_IBUF[8]));
  IBUF \D_IBUF[9]_inst 
       (.I(D[9]),
        .O(D_IBUF[9]));
  IBUF \E_IBUF[0]_inst 
       (.I(E[0]),
        .O(E_IBUF[0]));
  IBUF \E_IBUF[10]_inst 
       (.I(E[10]),
        .O(E_IBUF[10]));
  IBUF \E_IBUF[11]_inst 
       (.I(E[11]),
        .O(E_IBUF[11]));
  IBUF \E_IBUF[12]_inst 
       (.I(E[12]),
        .O(E_IBUF[12]));
  IBUF \E_IBUF[13]_inst 
       (.I(E[13]),
        .O(E_IBUF[13]));
  IBUF \E_IBUF[14]_inst 
       (.I(E[14]),
        .O(E_IBUF[14]));
  IBUF \E_IBUF[15]_inst 
       (.I(E[15]),
        .O(E_IBUF[15]));
  IBUF \E_IBUF[1]_inst 
       (.I(E[1]),
        .O(E_IBUF[1]));
  IBUF \E_IBUF[2]_inst 
       (.I(E[2]),
        .O(E_IBUF[2]));
  IBUF \E_IBUF[3]_inst 
       (.I(E[3]),
        .O(E_IBUF[3]));
  IBUF \E_IBUF[4]_inst 
       (.I(E[4]),
        .O(E_IBUF[4]));
  IBUF \E_IBUF[5]_inst 
       (.I(E[5]),
        .O(E_IBUF[5]));
  IBUF \E_IBUF[6]_inst 
       (.I(E[6]),
        .O(E_IBUF[6]));
  IBUF \E_IBUF[7]_inst 
       (.I(E[7]),
        .O(E_IBUF[7]));
  IBUF \E_IBUF[8]_inst 
       (.I(E[8]),
        .O(E_IBUF[8]));
  IBUF \E_IBUF[9]_inst 
       (.I(E[9]),
        .O(E_IBUF[9]));
  IBUF \F_IBUF[0]_inst 
       (.I(F[0]),
        .O(F_IBUF[0]));
  IBUF \F_IBUF[10]_inst 
       (.I(F[10]),
        .O(F_IBUF[10]));
  IBUF \F_IBUF[11]_inst 
       (.I(F[11]),
        .O(F_IBUF[11]));
  IBUF \F_IBUF[12]_inst 
       (.I(F[12]),
        .O(F_IBUF[12]));
  IBUF \F_IBUF[13]_inst 
       (.I(F[13]),
        .O(F_IBUF[13]));
  IBUF \F_IBUF[14]_inst 
       (.I(F[14]),
        .O(F_IBUF[14]));
  IBUF \F_IBUF[15]_inst 
       (.I(F[15]),
        .O(F_IBUF[15]));
  IBUF \F_IBUF[1]_inst 
       (.I(F[1]),
        .O(F_IBUF[1]));
  IBUF \F_IBUF[2]_inst 
       (.I(F[2]),
        .O(F_IBUF[2]));
  IBUF \F_IBUF[3]_inst 
       (.I(F[3]),
        .O(F_IBUF[3]));
  IBUF \F_IBUF[4]_inst 
       (.I(F[4]),
        .O(F_IBUF[4]));
  IBUF \F_IBUF[5]_inst 
       (.I(F[5]),
        .O(F_IBUF[5]));
  IBUF \F_IBUF[6]_inst 
       (.I(F[6]),
        .O(F_IBUF[6]));
  IBUF \F_IBUF[7]_inst 
       (.I(F[7]),
        .O(F_IBUF[7]));
  IBUF \F_IBUF[8]_inst 
       (.I(F[8]),
        .O(F_IBUF[8]));
  IBUF \F_IBUF[9]_inst 
       (.I(F[9]),
        .O(F_IBUF[9]));
  LUT2 #(
    .INIT(4'h6)) 
    \RABC[0]_i_1 
       (.I0(RRC[0]),
        .I1(\RAB_reg_n_0_[0] ),
        .O(\add21/p ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RABC[10]_i_1 
       (.I0(\RAB_reg_n_0_[9] ),
        .I1(RRC[9]),
        .I2(\RABC[10]_i_2_n_0 ),
        .I3(\RAB_reg_n_0_[10] ),
        .I4(RRC[10]),
        .O(ABC[10]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[10]_i_2 
       (.I0(\RABC[8]_i_2_n_0 ),
        .I1(RRC[7]),
        .I2(\RAB_reg_n_0_[7] ),
        .I3(RRC[8]),
        .I4(\RAB_reg_n_0_[8] ),
        .O(\RABC[10]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RABC[11]_i_1 
       (.I0(\RABC[12]_i_2_n_0 ),
        .I1(\RAB_reg_n_0_[11] ),
        .I2(RRC[11]),
        .O(ABC[11]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RABC[12]_i_1 
       (.I0(\RAB_reg_n_0_[11] ),
        .I1(RRC[11]),
        .I2(\RABC[12]_i_2_n_0 ),
        .I3(\RAB_reg_n_0_[12] ),
        .I4(RRC[12]),
        .O(ABC[12]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[12]_i_2 
       (.I0(\RABC[10]_i_2_n_0 ),
        .I1(RRC[9]),
        .I2(\RAB_reg_n_0_[9] ),
        .I3(RRC[10]),
        .I4(\RAB_reg_n_0_[10] ),
        .O(\RABC[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RABC[13]_i_1 
       (.I0(\RABC[14]_i_2_n_0 ),
        .I1(\RAB_reg_n_0_[13] ),
        .I2(RRC[13]),
        .O(ABC[13]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RABC[14]_i_1 
       (.I0(\RAB_reg_n_0_[13] ),
        .I1(RRC[13]),
        .I2(\RABC[14]_i_2_n_0 ),
        .I3(\RAB_reg_n_0_[14] ),
        .I4(RRC[14]),
        .O(ABC[14]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[14]_i_2 
       (.I0(\RABC[12]_i_2_n_0 ),
        .I1(RRC[11]),
        .I2(\RAB_reg_n_0_[11] ),
        .I3(RRC[12]),
        .I4(\RAB_reg_n_0_[12] ),
        .O(\RABC[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RABC[15]_i_1 
       (.I0(\RAB_reg_n_0_[14] ),
        .I1(RRC[14]),
        .I2(\RABC[17]_i_2_n_0 ),
        .I3(\RAB_reg_n_0_[15] ),
        .I4(RRC[15]),
        .O(ABC[15]));
  LUT6 #(
    .INIT(64'hFEEA0115577FA880)) 
    \RABC[16]_i_1 
       (.I0(\RAB_reg_n_0_[15] ),
        .I1(\RAB_reg_n_0_[14] ),
        .I2(RRC[14]),
        .I3(\RABC[17]_i_2_n_0 ),
        .I4(\RAB_reg_n_0_[16] ),
        .I5(RRC[15]),
        .O(ABC[16]));
  LUT6 #(
    .INIT(64'hFFFF0115577F0000)) 
    \RABC[17]_i_1 
       (.I0(\RAB_reg_n_0_[15] ),
        .I1(\RAB_reg_n_0_[14] ),
        .I2(RRC[14]),
        .I3(\RABC[17]_i_2_n_0 ),
        .I4(\RAB_reg_n_0_[16] ),
        .I5(RRC[15]),
        .O(ABC[17]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[17]_i_2 
       (.I0(\RABC[17]_i_3_n_0 ),
        .I1(RRC[12]),
        .I2(\RAB_reg_n_0_[12] ),
        .I3(RRC[13]),
        .I4(\RAB_reg_n_0_[13] ),
        .O(\RABC[17]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[17]_i_3 
       (.I0(\RABC[17]_i_4_n_0 ),
        .I1(RRC[10]),
        .I2(\RAB_reg_n_0_[10] ),
        .I3(RRC[11]),
        .I4(\RAB_reg_n_0_[11] ),
        .O(\RABC[17]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[17]_i_4 
       (.I0(\RABC[17]_i_5_n_0 ),
        .I1(RRC[8]),
        .I2(\RAB_reg_n_0_[8] ),
        .I3(RRC[9]),
        .I4(\RAB_reg_n_0_[9] ),
        .O(\RABC[17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEE0FEE00000)) 
    \RABC[17]_i_5 
       (.I0(c10_out__1),
        .I1(c1__1),
        .I2(RRC[6]),
        .I3(\RAB_reg_n_0_[6] ),
        .I4(RRC[7]),
        .I5(\RAB_reg_n_0_[7] ),
        .O(\RABC[17]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \RABC[17]_i_6 
       (.I0(\add21/p__16 ),
        .I1(\RAB_reg_n_0_[4] ),
        .I2(RRC[4]),
        .I3(\RAB_reg_n_0_[3] ),
        .I4(RRC[3]),
        .I5(\RABC[4]_i_2_n_0 ),
        .O(c10_out__1));
  LUT2 #(
    .INIT(4'h8)) 
    \RABC[17]_i_7 
       (.I0(\RAB_reg_n_0_[5] ),
        .I1(RRC[5]),
        .O(c1__1));
  LUT2 #(
    .INIT(4'h6)) 
    \RABC[17]_i_8 
       (.I0(RRC[5]),
        .I1(\RAB_reg_n_0_[5] ),
        .O(\add21/p__16 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \RABC[1]_i_1 
       (.I0(RRC[0]),
        .I1(\RAB_reg_n_0_[0] ),
        .I2(\RAB_reg_n_0_[1] ),
        .I3(RRC[1]),
        .O(ABC[1]));
  LUT6 #(
    .INIT(64'hE88817771777E888)) 
    \RABC[2]_i_1 
       (.I0(\RAB_reg_n_0_[1] ),
        .I1(RRC[1]),
        .I2(RRC[0]),
        .I3(\RAB_reg_n_0_[0] ),
        .I4(\RAB_reg_n_0_[2] ),
        .I5(RRC[2]),
        .O(ABC[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RABC[3]_i_1 
       (.I0(\RABC[4]_i_2_n_0 ),
        .I1(\RAB_reg_n_0_[3] ),
        .I2(RRC[3]),
        .O(ABC[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RABC[4]_i_1 
       (.I0(\RAB_reg_n_0_[3] ),
        .I1(RRC[3]),
        .I2(\RABC[4]_i_2_n_0 ),
        .I3(\RAB_reg_n_0_[4] ),
        .I4(RRC[4]),
        .O(ABC[4]));
  LUT6 #(
    .INIT(64'hFFFFF880F8800000)) 
    \RABC[4]_i_2 
       (.I0(\RAB_reg_n_0_[0] ),
        .I1(RRC[0]),
        .I2(RRC[1]),
        .I3(\RAB_reg_n_0_[1] ),
        .I4(RRC[2]),
        .I5(\RAB_reg_n_0_[2] ),
        .O(\RABC[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RABC[5]_i_1 
       (.I0(\RABC[6]_i_2_n_0 ),
        .I1(\RAB_reg_n_0_[5] ),
        .I2(RRC[5]),
        .O(ABC[5]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RABC[6]_i_1 
       (.I0(\RAB_reg_n_0_[5] ),
        .I1(RRC[5]),
        .I2(\RABC[6]_i_2_n_0 ),
        .I3(\RAB_reg_n_0_[6] ),
        .I4(RRC[6]),
        .O(ABC[6]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[6]_i_2 
       (.I0(\RABC[4]_i_2_n_0 ),
        .I1(RRC[3]),
        .I2(\RAB_reg_n_0_[3] ),
        .I3(RRC[4]),
        .I4(\RAB_reg_n_0_[4] ),
        .O(\RABC[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RABC[7]_i_1 
       (.I0(\RABC[8]_i_2_n_0 ),
        .I1(\RAB_reg_n_0_[7] ),
        .I2(RRC[7]),
        .O(ABC[7]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RABC[8]_i_1 
       (.I0(\RAB_reg_n_0_[7] ),
        .I1(RRC[7]),
        .I2(\RABC[8]_i_2_n_0 ),
        .I3(\RAB_reg_n_0_[8] ),
        .I4(RRC[8]),
        .O(ABC[8]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RABC[8]_i_2 
       (.I0(\RABC[6]_i_2_n_0 ),
        .I1(RRC[5]),
        .I2(\RAB_reg_n_0_[5] ),
        .I3(RRC[6]),
        .I4(\RAB_reg_n_0_[6] ),
        .O(\RABC[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RABC[9]_i_1 
       (.I0(\RABC[10]_i_2_n_0 ),
        .I1(\RAB_reg_n_0_[9] ),
        .I2(RRC[9]),
        .O(ABC[9]));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\add21/p ),
        .Q(\RABC_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[10]),
        .Q(\RABC_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[11]),
        .Q(\RABC_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[12]),
        .Q(\RABC_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[13]),
        .Q(\RABC_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[14]),
        .Q(\RABC_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[15]),
        .Q(\RABC_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[16]),
        .Q(\RABC_reg_n_0_[16] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[17]),
        .Q(\RABC_reg_n_0_[17] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[1]),
        .Q(\RABC_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[2]),
        .Q(\RABC_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[3]),
        .Q(\RABC_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[4]),
        .Q(\RABC_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[5]),
        .Q(\RABC_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[6]),
        .Q(\RABC_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[7]),
        .Q(\RABC_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[8]),
        .Q(\RABC_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RABC_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(ABC[9]),
        .Q(\RABC_reg_n_0_[9] ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \RAB[0]_i_1 
       (.I0(\RB_reg_n_0_[0] ),
        .I1(\RA_reg_n_0_[0] ),
        .O(\add11/p ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RAB[10]_i_1 
       (.I0(\RA_reg_n_0_[9] ),
        .I1(\RB_reg_n_0_[9] ),
        .I2(\RAB[10]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[10] ),
        .I4(\RB_reg_n_0_[10] ),
        .O(AB[10]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[10]_i_2 
       (.I0(\RAB[8]_i_2_n_0 ),
        .I1(\RB_reg_n_0_[7] ),
        .I2(\RA_reg_n_0_[7] ),
        .I3(\RB_reg_n_0_[8] ),
        .I4(\RA_reg_n_0_[8] ),
        .O(\RAB[10]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RAB[11]_i_1 
       (.I0(\RAB[12]_i_2_n_0 ),
        .I1(\RA_reg_n_0_[11] ),
        .I2(\RB_reg_n_0_[11] ),
        .O(AB[11]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RAB[12]_i_1 
       (.I0(\RA_reg_n_0_[11] ),
        .I1(\RB_reg_n_0_[11] ),
        .I2(\RAB[12]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[12] ),
        .I4(\RB_reg_n_0_[12] ),
        .O(AB[12]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[12]_i_2 
       (.I0(\RAB[10]_i_2_n_0 ),
        .I1(\RB_reg_n_0_[9] ),
        .I2(\RA_reg_n_0_[9] ),
        .I3(\RB_reg_n_0_[10] ),
        .I4(\RA_reg_n_0_[10] ),
        .O(\RAB[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RAB[13]_i_1 
       (.I0(\RAB[14]_i_2_n_0 ),
        .I1(\RA_reg_n_0_[13] ),
        .I2(\RB_reg_n_0_[13] ),
        .O(AB[13]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RAB[14]_i_1 
       (.I0(\RA_reg_n_0_[13] ),
        .I1(\RB_reg_n_0_[13] ),
        .I2(\RAB[14]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[14] ),
        .I4(\RB_reg_n_0_[14] ),
        .O(AB[14]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[14]_i_2 
       (.I0(\RAB[12]_i_2_n_0 ),
        .I1(\RB_reg_n_0_[11] ),
        .I2(\RA_reg_n_0_[11] ),
        .I3(\RB_reg_n_0_[12] ),
        .I4(\RA_reg_n_0_[12] ),
        .O(\RAB[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RAB[15]_i_1 
       (.I0(\RA_reg_n_0_[14] ),
        .I1(\RB_reg_n_0_[14] ),
        .I2(\RAB[16]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[15] ),
        .I4(\RB_reg_n_0_[15] ),
        .O(AB[15]));
  LUT5 #(
    .INIT(32'hFF171700)) 
    \RAB[16]_i_1 
       (.I0(\RA_reg_n_0_[14] ),
        .I1(\RB_reg_n_0_[14] ),
        .I2(\RAB[16]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[15] ),
        .I4(\RB_reg_n_0_[15] ),
        .O(AB[16]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[16]_i_2 
       (.I0(\RAB[16]_i_3_n_0 ),
        .I1(\RB_reg_n_0_[12] ),
        .I2(\RA_reg_n_0_[12] ),
        .I3(\RB_reg_n_0_[13] ),
        .I4(\RA_reg_n_0_[13] ),
        .O(\RAB[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[16]_i_3 
       (.I0(\RAB[16]_i_4_n_0 ),
        .I1(\RB_reg_n_0_[10] ),
        .I2(\RA_reg_n_0_[10] ),
        .I3(\RB_reg_n_0_[11] ),
        .I4(\RA_reg_n_0_[11] ),
        .O(\RAB[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[16]_i_4 
       (.I0(\RAB[16]_i_5_n_0 ),
        .I1(\RB_reg_n_0_[8] ),
        .I2(\RA_reg_n_0_[8] ),
        .I3(\RB_reg_n_0_[9] ),
        .I4(\RA_reg_n_0_[9] ),
        .O(\RAB[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEE0FEE00000)) 
    \RAB[16]_i_5 
       (.I0(c10_out),
        .I1(c1),
        .I2(\RB_reg_n_0_[6] ),
        .I3(\RA_reg_n_0_[6] ),
        .I4(\RB_reg_n_0_[7] ),
        .I5(\RA_reg_n_0_[7] ),
        .O(\RAB[16]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \RAB[16]_i_6 
       (.I0(\add11/p__15 ),
        .I1(\RA_reg_n_0_[4] ),
        .I2(\RB_reg_n_0_[4] ),
        .I3(\RA_reg_n_0_[3] ),
        .I4(\RB_reg_n_0_[3] ),
        .I5(\RAB[4]_i_2_n_0 ),
        .O(c10_out));
  LUT2 #(
    .INIT(4'h8)) 
    \RAB[16]_i_7 
       (.I0(\RA_reg_n_0_[5] ),
        .I1(\RB_reg_n_0_[5] ),
        .O(c1));
  LUT2 #(
    .INIT(4'h6)) 
    \RAB[16]_i_8 
       (.I0(\RB_reg_n_0_[5] ),
        .I1(\RA_reg_n_0_[5] ),
        .O(\add11/p__15 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \RAB[1]_i_1 
       (.I0(\RB_reg_n_0_[0] ),
        .I1(\RA_reg_n_0_[0] ),
        .I2(\RA_reg_n_0_[1] ),
        .I3(\RB_reg_n_0_[1] ),
        .O(AB[1]));
  LUT6 #(
    .INIT(64'hE88817771777E888)) 
    \RAB[2]_i_1 
       (.I0(\RA_reg_n_0_[1] ),
        .I1(\RB_reg_n_0_[1] ),
        .I2(\RB_reg_n_0_[0] ),
        .I3(\RA_reg_n_0_[0] ),
        .I4(\RA_reg_n_0_[2] ),
        .I5(\RB_reg_n_0_[2] ),
        .O(AB[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RAB[3]_i_1 
       (.I0(\RAB[4]_i_2_n_0 ),
        .I1(\RA_reg_n_0_[3] ),
        .I2(\RB_reg_n_0_[3] ),
        .O(AB[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RAB[4]_i_1 
       (.I0(\RA_reg_n_0_[3] ),
        .I1(\RB_reg_n_0_[3] ),
        .I2(\RAB[4]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[4] ),
        .I4(\RB_reg_n_0_[4] ),
        .O(AB[4]));
  LUT6 #(
    .INIT(64'hFFFFF880F8800000)) 
    \RAB[4]_i_2 
       (.I0(\RA_reg_n_0_[0] ),
        .I1(\RB_reg_n_0_[0] ),
        .I2(\RB_reg_n_0_[1] ),
        .I3(\RA_reg_n_0_[1] ),
        .I4(\RB_reg_n_0_[2] ),
        .I5(\RA_reg_n_0_[2] ),
        .O(\RAB[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RAB[5]_i_1 
       (.I0(\RAB[6]_i_2_n_0 ),
        .I1(\RA_reg_n_0_[5] ),
        .I2(\RB_reg_n_0_[5] ),
        .O(AB[5]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RAB[6]_i_1 
       (.I0(\RA_reg_n_0_[5] ),
        .I1(\RB_reg_n_0_[5] ),
        .I2(\RAB[6]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[6] ),
        .I4(\RB_reg_n_0_[6] ),
        .O(AB[6]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[6]_i_2 
       (.I0(\RAB[4]_i_2_n_0 ),
        .I1(\RB_reg_n_0_[3] ),
        .I2(\RA_reg_n_0_[3] ),
        .I3(\RB_reg_n_0_[4] ),
        .I4(\RA_reg_n_0_[4] ),
        .O(\RAB[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RAB[7]_i_1 
       (.I0(\RAB[8]_i_2_n_0 ),
        .I1(\RA_reg_n_0_[7] ),
        .I2(\RB_reg_n_0_[7] ),
        .O(AB[7]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RAB[8]_i_1 
       (.I0(\RA_reg_n_0_[7] ),
        .I1(\RB_reg_n_0_[7] ),
        .I2(\RAB[8]_i_2_n_0 ),
        .I3(\RA_reg_n_0_[8] ),
        .I4(\RB_reg_n_0_[8] ),
        .O(AB[8]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RAB[8]_i_2 
       (.I0(\RAB[6]_i_2_n_0 ),
        .I1(\RB_reg_n_0_[5] ),
        .I2(\RA_reg_n_0_[5] ),
        .I3(\RB_reg_n_0_[6] ),
        .I4(\RA_reg_n_0_[6] ),
        .O(\RAB[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RAB[9]_i_1 
       (.I0(\RAB[10]_i_2_n_0 ),
        .I1(\RA_reg_n_0_[9] ),
        .I2(\RB_reg_n_0_[9] ),
        .O(AB[9]));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\add11/p ),
        .Q(\RAB_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[10]),
        .Q(\RAB_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[11]),
        .Q(\RAB_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[12]),
        .Q(\RAB_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[13]),
        .Q(\RAB_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[14]),
        .Q(\RAB_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[15]),
        .Q(\RAB_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[16]),
        .Q(\RAB_reg_n_0_[16] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[1]),
        .Q(\RAB_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[2]),
        .Q(\RAB_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[3]),
        .Q(\RAB_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[4]),
        .Q(\RAB_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[5]),
        .Q(\RAB_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[6]),
        .Q(\RAB_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[7]),
        .Q(\RAB_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[8]),
        .Q(\RAB_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RAB_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(AB[9]),
        .Q(\RAB_reg_n_0_[9] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[0]),
        .Q(\RA_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[10]),
        .Q(\RA_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[11]),
        .Q(\RA_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[12]),
        .Q(\RA_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[13]),
        .Q(\RA_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[14]),
        .Q(\RA_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[15]),
        .Q(\RA_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[1]),
        .Q(\RA_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[2]),
        .Q(\RA_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[3]),
        .Q(\RA_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[4]),
        .Q(\RA_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[5]),
        .Q(\RA_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[6]),
        .Q(\RA_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[7]),
        .Q(\RA_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[8]),
        .Q(\RA_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RA_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(A_IBUF[9]),
        .Q(\RA_reg_n_0_[9] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[0]),
        .Q(\RB_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[10]),
        .Q(\RB_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[11]),
        .Q(\RB_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[12]),
        .Q(\RB_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[13]),
        .Q(\RB_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[14]),
        .Q(\RB_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[15]),
        .Q(\RB_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[1]),
        .Q(\RB_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[2]),
        .Q(\RB_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[3]),
        .Q(\RB_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[4]),
        .Q(\RB_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[5]),
        .Q(\RB_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[6]),
        .Q(\RB_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[7]),
        .Q(\RB_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[8]),
        .Q(\RB_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RB_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[9]),
        .Q(\RB_reg_n_0_[9] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[0]),
        .Q(RC[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[10]),
        .Q(RC[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[11]),
        .Q(RC[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[12]),
        .Q(RC[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[13]),
        .Q(RC[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[14]),
        .Q(RC[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[15]),
        .Q(RC[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[1]),
        .Q(RC[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[2]),
        .Q(RC[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[3]),
        .Q(RC[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[4]),
        .Q(RC[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[5]),
        .Q(RC[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[6]),
        .Q(RC[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[7]),
        .Q(RC[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[8]),
        .Q(RC[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RC_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(C_IBUF[9]),
        .Q(RC[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \RDEF[0]_i_1 
       (.I0(RRF[0]),
        .I1(RDE[0]),
        .O(\add22/p ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDEF[10]_i_1 
       (.I0(RDE[9]),
        .I1(RRF[9]),
        .I2(\RDEF[10]_i_2_n_0 ),
        .I3(RDE[10]),
        .I4(RRF[10]),
        .O(DEF[10]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[10]_i_2 
       (.I0(\RDEF[8]_i_2_n_0 ),
        .I1(RRF[7]),
        .I2(RDE[7]),
        .I3(RRF[8]),
        .I4(RDE[8]),
        .O(\RDEF[10]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDEF[11]_i_1 
       (.I0(\RDEF[12]_i_2_n_0 ),
        .I1(RDE[11]),
        .I2(RRF[11]),
        .O(DEF[11]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDEF[12]_i_1 
       (.I0(RDE[11]),
        .I1(RRF[11]),
        .I2(\RDEF[12]_i_2_n_0 ),
        .I3(RDE[12]),
        .I4(RRF[12]),
        .O(DEF[12]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[12]_i_2 
       (.I0(\RDEF[10]_i_2_n_0 ),
        .I1(RRF[9]),
        .I2(RDE[9]),
        .I3(RRF[10]),
        .I4(RDE[10]),
        .O(\RDEF[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDEF[13]_i_1 
       (.I0(\RDEF[14]_i_2_n_0 ),
        .I1(RDE[13]),
        .I2(RRF[13]),
        .O(DEF[13]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDEF[14]_i_1 
       (.I0(RDE[13]),
        .I1(RRF[13]),
        .I2(\RDEF[14]_i_2_n_0 ),
        .I3(RDE[14]),
        .I4(RRF[14]),
        .O(DEF[14]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[14]_i_2 
       (.I0(\RDEF[12]_i_2_n_0 ),
        .I1(RRF[11]),
        .I2(RDE[11]),
        .I3(RRF[12]),
        .I4(RDE[12]),
        .O(\RDEF[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDEF[15]_i_1 
       (.I0(RDE[14]),
        .I1(RRF[14]),
        .I2(\RDEF[17]_i_2_n_0 ),
        .I3(RDE[15]),
        .I4(RRF[15]),
        .O(DEF[15]));
  LUT6 #(
    .INIT(64'hFEEA0115577FA880)) 
    \RDEF[16]_i_1 
       (.I0(RDE[15]),
        .I1(RDE[14]),
        .I2(RRF[14]),
        .I3(\RDEF[17]_i_2_n_0 ),
        .I4(RDE[16]),
        .I5(RRF[15]),
        .O(DEF[16]));
  LUT6 #(
    .INIT(64'hFFFF0115577F0000)) 
    \RDEF[17]_i_1 
       (.I0(RDE[15]),
        .I1(RDE[14]),
        .I2(RRF[14]),
        .I3(\RDEF[17]_i_2_n_0 ),
        .I4(RDE[16]),
        .I5(RRF[15]),
        .O(DEF[17]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[17]_i_2 
       (.I0(\RDEF[17]_i_3_n_0 ),
        .I1(RRF[12]),
        .I2(RDE[12]),
        .I3(RRF[13]),
        .I4(RDE[13]),
        .O(\RDEF[17]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[17]_i_3 
       (.I0(\RDEF[17]_i_4_n_0 ),
        .I1(RRF[10]),
        .I2(RDE[10]),
        .I3(RRF[11]),
        .I4(RDE[11]),
        .O(\RDEF[17]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[17]_i_4 
       (.I0(\RDEF[17]_i_5_n_0 ),
        .I1(RRF[8]),
        .I2(RDE[8]),
        .I3(RRF[9]),
        .I4(RDE[9]),
        .O(\RDEF[17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEE0FEE00000)) 
    \RDEF[17]_i_5 
       (.I0(c10_out__2),
        .I1(c1__2),
        .I2(RRF[6]),
        .I3(RDE[6]),
        .I4(RRF[7]),
        .I5(RDE[7]),
        .O(\RDEF[17]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \RDEF[17]_i_6 
       (.I0(\add22/p__16 ),
        .I1(RDE[4]),
        .I2(RRF[4]),
        .I3(RDE[3]),
        .I4(RRF[3]),
        .I5(\RDEF[4]_i_2_n_0 ),
        .O(c10_out__2));
  LUT2 #(
    .INIT(4'h8)) 
    \RDEF[17]_i_7 
       (.I0(RDE[5]),
        .I1(RRF[5]),
        .O(c1__2));
  LUT2 #(
    .INIT(4'h6)) 
    \RDEF[17]_i_8 
       (.I0(RRF[5]),
        .I1(RDE[5]),
        .O(\add22/p__16 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \RDEF[1]_i_1 
       (.I0(RRF[0]),
        .I1(RDE[0]),
        .I2(RDE[1]),
        .I3(RRF[1]),
        .O(DEF[1]));
  LUT6 #(
    .INIT(64'hE88817771777E888)) 
    \RDEF[2]_i_1 
       (.I0(RDE[1]),
        .I1(RRF[1]),
        .I2(RRF[0]),
        .I3(RDE[0]),
        .I4(RDE[2]),
        .I5(RRF[2]),
        .O(DEF[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RDEF[3]_i_1 
       (.I0(\RDEF[4]_i_2_n_0 ),
        .I1(RDE[3]),
        .I2(RRF[3]),
        .O(DEF[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDEF[4]_i_1 
       (.I0(RDE[3]),
        .I1(RRF[3]),
        .I2(\RDEF[4]_i_2_n_0 ),
        .I3(RDE[4]),
        .I4(RRF[4]),
        .O(DEF[4]));
  LUT6 #(
    .INIT(64'hFFFFF880F8800000)) 
    \RDEF[4]_i_2 
       (.I0(RDE[0]),
        .I1(RRF[0]),
        .I2(RRF[1]),
        .I3(RDE[1]),
        .I4(RRF[2]),
        .I5(RDE[2]),
        .O(\RDEF[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RDEF[5]_i_1 
       (.I0(\RDEF[6]_i_2_n_0 ),
        .I1(RDE[5]),
        .I2(RRF[5]),
        .O(DEF[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDEF[6]_i_1 
       (.I0(RDE[5]),
        .I1(RRF[5]),
        .I2(\RDEF[6]_i_2_n_0 ),
        .I3(RDE[6]),
        .I4(RRF[6]),
        .O(DEF[6]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[6]_i_2 
       (.I0(\RDEF[4]_i_2_n_0 ),
        .I1(RRF[3]),
        .I2(RDE[3]),
        .I3(RRF[4]),
        .I4(RDE[4]),
        .O(\RDEF[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDEF[7]_i_1 
       (.I0(\RDEF[8]_i_2_n_0 ),
        .I1(RDE[7]),
        .I2(RRF[7]),
        .O(DEF[7]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDEF[8]_i_1 
       (.I0(RDE[7]),
        .I1(RRF[7]),
        .I2(\RDEF[8]_i_2_n_0 ),
        .I3(RDE[8]),
        .I4(RRF[8]),
        .O(DEF[8]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDEF[8]_i_2 
       (.I0(\RDEF[6]_i_2_n_0 ),
        .I1(RRF[5]),
        .I2(RDE[5]),
        .I3(RRF[6]),
        .I4(RDE[6]),
        .O(\RDEF[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDEF[9]_i_1 
       (.I0(\RDEF[10]_i_2_n_0 ),
        .I1(RDE[9]),
        .I2(RRF[9]),
        .O(DEF[9]));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\add22/p ),
        .Q(RDEF[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[10]),
        .Q(RDEF[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[11]),
        .Q(RDEF[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[12]),
        .Q(RDEF[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[13]),
        .Q(RDEF[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[14]),
        .Q(RDEF[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[15]),
        .Q(RDEF[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[16]),
        .Q(RDEF[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[17]),
        .Q(RDEF[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[1]),
        .Q(RDEF[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[2]),
        .Q(RDEF[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[3]),
        .Q(RDEF[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[4]),
        .Q(RDEF[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[5]),
        .Q(RDEF[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[6]),
        .Q(RDEF[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[7]),
        .Q(RDEF[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[8]),
        .Q(RDEF[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDEF_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DEF[9]),
        .Q(RDEF[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \RDE[0]_i_1 
       (.I0(RE[0]),
        .I1(RD[0]),
        .O(\add12/p ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDE[10]_i_1 
       (.I0(RD[9]),
        .I1(RE[9]),
        .I2(\RDE[10]_i_2_n_0 ),
        .I3(RD[10]),
        .I4(RE[10]),
        .O(DE[10]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[10]_i_2 
       (.I0(\RDE[8]_i_2_n_0 ),
        .I1(RE[7]),
        .I2(RD[7]),
        .I3(RE[8]),
        .I4(RD[8]),
        .O(\RDE[10]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDE[11]_i_1 
       (.I0(\RDE[12]_i_2_n_0 ),
        .I1(RD[11]),
        .I2(RE[11]),
        .O(DE[11]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDE[12]_i_1 
       (.I0(RD[11]),
        .I1(RE[11]),
        .I2(\RDE[12]_i_2_n_0 ),
        .I3(RD[12]),
        .I4(RE[12]),
        .O(DE[12]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[12]_i_2 
       (.I0(\RDE[10]_i_2_n_0 ),
        .I1(RE[9]),
        .I2(RD[9]),
        .I3(RE[10]),
        .I4(RD[10]),
        .O(\RDE[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDE[13]_i_1 
       (.I0(\RDE[14]_i_2_n_0 ),
        .I1(RD[13]),
        .I2(RE[13]),
        .O(DE[13]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDE[14]_i_1 
       (.I0(RD[13]),
        .I1(RE[13]),
        .I2(\RDE[14]_i_2_n_0 ),
        .I3(RD[14]),
        .I4(RE[14]),
        .O(DE[14]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[14]_i_2 
       (.I0(\RDE[12]_i_2_n_0 ),
        .I1(RE[11]),
        .I2(RD[11]),
        .I3(RE[12]),
        .I4(RD[12]),
        .O(\RDE[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDE[15]_i_1 
       (.I0(RD[14]),
        .I1(RE[14]),
        .I2(\RDE[16]_i_2_n_0 ),
        .I3(RD[15]),
        .I4(RE[15]),
        .O(DE[15]));
  LUT5 #(
    .INIT(32'hFF171700)) 
    \RDE[16]_i_1 
       (.I0(RD[14]),
        .I1(RE[14]),
        .I2(\RDE[16]_i_2_n_0 ),
        .I3(RD[15]),
        .I4(RE[15]),
        .O(DE[16]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[16]_i_2 
       (.I0(\RDE[16]_i_3_n_0 ),
        .I1(RE[12]),
        .I2(RD[12]),
        .I3(RE[13]),
        .I4(RD[13]),
        .O(\RDE[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[16]_i_3 
       (.I0(\RDE[16]_i_4_n_0 ),
        .I1(RE[10]),
        .I2(RD[10]),
        .I3(RE[11]),
        .I4(RD[11]),
        .O(\RDE[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[16]_i_4 
       (.I0(\RDE[16]_i_5_n_0 ),
        .I1(RE[8]),
        .I2(RD[8]),
        .I3(RE[9]),
        .I4(RD[9]),
        .O(\RDE[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEE0FEE00000)) 
    \RDE[16]_i_5 
       (.I0(c10_out__0),
        .I1(c1__0),
        .I2(RE[6]),
        .I3(RD[6]),
        .I4(RE[7]),
        .I5(RD[7]),
        .O(\RDE[16]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \RDE[16]_i_6 
       (.I0(\add12/p__15 ),
        .I1(RD[4]),
        .I2(RE[4]),
        .I3(RD[3]),
        .I4(RE[3]),
        .I5(\RDE[4]_i_2_n_0 ),
        .O(c10_out__0));
  LUT2 #(
    .INIT(4'h8)) 
    \RDE[16]_i_7 
       (.I0(RD[5]),
        .I1(RE[5]),
        .O(c1__0));
  LUT2 #(
    .INIT(4'h6)) 
    \RDE[16]_i_8 
       (.I0(RE[5]),
        .I1(RD[5]),
        .O(\add12/p__15 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \RDE[1]_i_1 
       (.I0(RE[0]),
        .I1(RD[0]),
        .I2(RD[1]),
        .I3(RE[1]),
        .O(DE[1]));
  LUT6 #(
    .INIT(64'hE88817771777E888)) 
    \RDE[2]_i_1 
       (.I0(RD[1]),
        .I1(RE[1]),
        .I2(RE[0]),
        .I3(RD[0]),
        .I4(RD[2]),
        .I5(RE[2]),
        .O(DE[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RDE[3]_i_1 
       (.I0(\RDE[4]_i_2_n_0 ),
        .I1(RD[3]),
        .I2(RE[3]),
        .O(DE[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDE[4]_i_1 
       (.I0(RD[3]),
        .I1(RE[3]),
        .I2(\RDE[4]_i_2_n_0 ),
        .I3(RD[4]),
        .I4(RE[4]),
        .O(DE[4]));
  LUT6 #(
    .INIT(64'hFFFFF880F8800000)) 
    \RDE[4]_i_2 
       (.I0(RD[0]),
        .I1(RE[0]),
        .I2(RE[1]),
        .I3(RD[1]),
        .I4(RE[2]),
        .I5(RD[2]),
        .O(\RDE[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \RDE[5]_i_1 
       (.I0(\RDE[6]_i_2_n_0 ),
        .I1(RD[5]),
        .I2(RE[5]),
        .O(DE[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDE[6]_i_1 
       (.I0(RD[5]),
        .I1(RE[5]),
        .I2(\RDE[6]_i_2_n_0 ),
        .I3(RD[6]),
        .I4(RE[6]),
        .O(DE[6]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[6]_i_2 
       (.I0(\RDE[4]_i_2_n_0 ),
        .I1(RE[3]),
        .I2(RD[3]),
        .I3(RE[4]),
        .I4(RD[4]),
        .O(\RDE[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDE[7]_i_1 
       (.I0(\RDE[8]_i_2_n_0 ),
        .I1(RD[7]),
        .I2(RE[7]),
        .O(DE[7]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \RDE[8]_i_1 
       (.I0(RD[7]),
        .I1(RE[7]),
        .I2(\RDE[8]_i_2_n_0 ),
        .I3(RD[8]),
        .I4(RE[8]),
        .O(DE[8]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \RDE[8]_i_2 
       (.I0(\RDE[6]_i_2_n_0 ),
        .I1(RE[5]),
        .I2(RD[5]),
        .I3(RE[6]),
        .I4(RD[6]),
        .O(\RDE[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \RDE[9]_i_1 
       (.I0(\RDE[10]_i_2_n_0 ),
        .I1(RD[9]),
        .I2(RE[9]),
        .O(DE[9]));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\add12/p ),
        .Q(RDE[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[10]),
        .Q(RDE[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[11]),
        .Q(RDE[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[12]),
        .Q(RDE[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[13]),
        .Q(RDE[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[14]),
        .Q(RDE[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[15]),
        .Q(RDE[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[16]),
        .Q(RDE[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[1]),
        .Q(RDE[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[2]),
        .Q(RDE[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[3]),
        .Q(RDE[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[4]),
        .Q(RDE[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[5]),
        .Q(RDE[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[6]),
        .Q(RDE[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[7]),
        .Q(RDE[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[8]),
        .Q(RDE[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RDE_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(DE[9]),
        .Q(RDE[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[0]),
        .Q(RD[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[10]),
        .Q(RD[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[11]),
        .Q(RD[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[12]),
        .Q(RD[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[13]),
        .Q(RD[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[14]),
        .Q(RD[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[15]),
        .Q(RD[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[1]),
        .Q(RD[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[2]),
        .Q(RD[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[3]),
        .Q(RD[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[4]),
        .Q(RD[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[5]),
        .Q(RD[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[6]),
        .Q(RD[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[7]),
        .Q(RD[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[8]),
        .Q(RD[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RD_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(D_IBUF[9]),
        .Q(RD[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[0]),
        .Q(RE[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[10]),
        .Q(RE[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[11]),
        .Q(RE[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[12]),
        .Q(RE[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[13]),
        .Q(RE[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[14]),
        .Q(RE[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[15]),
        .Q(RE[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[1]),
        .Q(RE[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[2]),
        .Q(RE[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[3]),
        .Q(RE[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[4]),
        .Q(RE[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[5]),
        .Q(RE[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[6]),
        .Q(RE[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[7]),
        .Q(RE[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[8]),
        .Q(RE[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RE_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(E_IBUF[9]),
        .Q(RE[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[0]),
        .Q(RF[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[10]),
        .Q(RF[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[11]),
        .Q(RF[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[12]),
        .Q(RF[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[13]),
        .Q(RF[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[14]),
        .Q(RF[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[15]),
        .Q(RF[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[1]),
        .Q(RF[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[2]),
        .Q(RF[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[3]),
        .Q(RF[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[4]),
        .Q(RF[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[5]),
        .Q(RF[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[6]),
        .Q(RF[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[7]),
        .Q(RF[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[8]),
        .Q(RF[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RF_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(F_IBUF[9]),
        .Q(RF[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[0]),
        .Q(RRC[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[10]),
        .Q(RRC[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[11]),
        .Q(RRC[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[12]),
        .Q(RRC[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[13]),
        .Q(RRC[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[14]),
        .Q(RRC[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[15]),
        .Q(RRC[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[1]),
        .Q(RRC[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[2]),
        .Q(RRC[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[3]),
        .Q(RRC[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[4]),
        .Q(RRC[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[5]),
        .Q(RRC[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[6]),
        .Q(RRC[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[7]),
        .Q(RRC[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[8]),
        .Q(RRC[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRC_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RC[9]),
        .Q(RRC[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[0]),
        .Q(RRF[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[10]),
        .Q(RRF[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[11]),
        .Q(RRF[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[12]),
        .Q(RRF[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[13]),
        .Q(RRF[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[14]),
        .Q(RRF[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[15]),
        .Q(RRF[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[1]),
        .Q(RRF[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[2]),
        .Q(RRF[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[3]),
        .Q(RRF[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[4]),
        .Q(RRF[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[5]),
        .Q(RRF[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[6]),
        .Q(RRF[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[7]),
        .Q(RRF[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[8]),
        .Q(RRF[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \RRF_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RF[9]),
        .Q(RRF[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \S[0]_i_1 
       (.I0(RDEF[0]),
        .I1(\RABC_reg_n_0_[0] ),
        .O(\addSum/p ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \S[10]_i_1 
       (.I0(\RABC_reg_n_0_[9] ),
        .I1(RDEF[9]),
        .I2(\S[10]_i_2_n_0 ),
        .I3(\RABC_reg_n_0_[10] ),
        .I4(RDEF[10]),
        .O(RS[10]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[10]_i_2 
       (.I0(\S[8]_i_2_n_0 ),
        .I1(RDEF[7]),
        .I2(\RABC_reg_n_0_[7] ),
        .I3(RDEF[8]),
        .I4(\RABC_reg_n_0_[8] ),
        .O(\S[10]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \S[11]_i_1 
       (.I0(\S[12]_i_2_n_0 ),
        .I1(\RABC_reg_n_0_[11] ),
        .I2(RDEF[11]),
        .O(RS[11]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \S[12]_i_1 
       (.I0(\RABC_reg_n_0_[11] ),
        .I1(RDEF[11]),
        .I2(\S[12]_i_2_n_0 ),
        .I3(\RABC_reg_n_0_[12] ),
        .I4(RDEF[12]),
        .O(RS[12]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[12]_i_2 
       (.I0(\S[10]_i_2_n_0 ),
        .I1(RDEF[9]),
        .I2(\RABC_reg_n_0_[9] ),
        .I3(RDEF[10]),
        .I4(\RABC_reg_n_0_[10] ),
        .O(\S[12]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \S[13]_i_1 
       (.I0(\RABC_reg_n_0_[12] ),
        .I1(RDEF[12]),
        .I2(\S[13]_i_2_n_0 ),
        .I3(\RABC_reg_n_0_[13] ),
        .I4(RDEF[13]),
        .O(RS[13]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[13]_i_2 
       (.I0(\S[13]_i_3_n_0 ),
        .I1(RDEF[10]),
        .I2(\RABC_reg_n_0_[10] ),
        .I3(RDEF[11]),
        .I4(\RABC_reg_n_0_[11] ),
        .O(\S[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[13]_i_3 
       (.I0(\S[13]_i_4_n_0 ),
        .I1(RDEF[8]),
        .I2(\RABC_reg_n_0_[8] ),
        .I3(RDEF[9]),
        .I4(\RABC_reg_n_0_[9] ),
        .O(\S[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEE0FEE00000)) 
    \S[13]_i_4 
       (.I0(c10_out__3[5]),
        .I1(c1__3[5]),
        .I2(RDEF[6]),
        .I3(\RABC_reg_n_0_[6] ),
        .I4(RDEF[7]),
        .I5(\RABC_reg_n_0_[7] ),
        .O(\S[13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \S[13]_i_5 
       (.I0(\addSum/p__17 [5]),
        .I1(\RABC_reg_n_0_[4] ),
        .I2(RDEF[4]),
        .I3(\RABC_reg_n_0_[3] ),
        .I4(RDEF[3]),
        .I5(\S[4]_i_2_n_0 ),
        .O(c10_out__3[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \S[13]_i_6 
       (.I0(\RABC_reg_n_0_[5] ),
        .I1(RDEF[5]),
        .O(c1__3[5]));
  LUT2 #(
    .INIT(4'h6)) 
    \S[13]_i_7 
       (.I0(RDEF[5]),
        .I1(\RABC_reg_n_0_[5] ),
        .O(\addSum/p__17 [5]));
  LUT3 #(
    .INIT(8'h96)) 
    \S[14]_i_1 
       (.I0(\S[16]_i_2_n_0 ),
        .I1(\RABC_reg_n_0_[14] ),
        .I2(RDEF[14]),
        .O(RS[14]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \S[15]_i_1 
       (.I0(\RABC_reg_n_0_[14] ),
        .I1(RDEF[14]),
        .I2(\S[16]_i_2_n_0 ),
        .I3(\RABC_reg_n_0_[15] ),
        .I4(RDEF[15]),
        .O(RS[15]));
  LUT6 #(
    .INIT(64'h11171777EEE8E888)) 
    \S[16]_i_1 
       (.I0(\RABC_reg_n_0_[15] ),
        .I1(RDEF[15]),
        .I2(\RABC_reg_n_0_[14] ),
        .I3(RDEF[14]),
        .I4(\S[16]_i_2_n_0 ),
        .I5(\addSum/p__17 [16]),
        .O(RS[16]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[16]_i_2 
       (.I0(\S[13]_i_2_n_0 ),
        .I1(RDEF[12]),
        .I2(\RABC_reg_n_0_[12] ),
        .I3(RDEF[13]),
        .I4(\RABC_reg_n_0_[13] ),
        .O(\S[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \S[16]_i_3 
       (.I0(RDEF[16]),
        .I1(\RABC_reg_n_0_[16] ),
        .O(\addSum/p__17 [16]));
  LUT6 #(
    .INIT(64'h11171777EEE8E888)) 
    \S[17]_i_1 
       (.I0(\RABC_reg_n_0_[16] ),
        .I1(RDEF[16]),
        .I2(\RABC_reg_n_0_[15] ),
        .I3(RDEF[15]),
        .I4(\S[17]_i_2_n_0 ),
        .I5(\addSum/p__17 [17]),
        .O(RS[17]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[17]_i_2 
       (.I0(\S[18]_i_5_n_0 ),
        .I1(RDEF[13]),
        .I2(\RABC_reg_n_0_[13] ),
        .I3(RDEF[14]),
        .I4(\RABC_reg_n_0_[14] ),
        .O(\S[17]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \S[17]_i_3 
       (.I0(RDEF[17]),
        .I1(\RABC_reg_n_0_[17] ),
        .O(\addSum/p__17 [17]));
  LUT6 #(
    .INIT(64'hFFFF111711170000)) 
    \S[18]_i_1 
       (.I0(\RABC_reg_n_0_[16] ),
        .I1(RDEF[16]),
        .I2(c1__3[15]),
        .I3(c10_out__3[15]),
        .I4(\RABC_reg_n_0_[17] ),
        .I5(RDEF[17]),
        .O(RS[18]));
  LUT2 #(
    .INIT(4'h8)) 
    \S[18]_i_2 
       (.I0(\RABC_reg_n_0_[15] ),
        .I1(RDEF[15]),
        .O(c1__3[15]));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \S[18]_i_3 
       (.I0(\addSum/p__17 [15]),
        .I1(\RABC_reg_n_0_[14] ),
        .I2(RDEF[14]),
        .I3(\RABC_reg_n_0_[13] ),
        .I4(RDEF[13]),
        .I5(\S[18]_i_5_n_0 ),
        .O(c10_out__3[15]));
  LUT2 #(
    .INIT(4'h6)) 
    \S[18]_i_4 
       (.I0(RDEF[15]),
        .I1(\RABC_reg_n_0_[15] ),
        .O(\addSum/p__17 [15]));
  LUT6 #(
    .INIT(64'hFFFFFEE0FEE00000)) 
    \S[18]_i_5 
       (.I0(c10_out__3[10]),
        .I1(c1__3[10]),
        .I2(RDEF[11]),
        .I3(\RABC_reg_n_0_[11] ),
        .I4(RDEF[12]),
        .I5(\RABC_reg_n_0_[12] ),
        .O(\S[18]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \S[18]_i_6 
       (.I0(\addSum/p__17 [10]),
        .I1(\RABC_reg_n_0_[9] ),
        .I2(RDEF[9]),
        .I3(\RABC_reg_n_0_[8] ),
        .I4(RDEF[8]),
        .I5(\S[13]_i_4_n_0 ),
        .O(c10_out__3[10]));
  LUT2 #(
    .INIT(4'h8)) 
    \S[18]_i_7 
       (.I0(\RABC_reg_n_0_[10] ),
        .I1(RDEF[10]),
        .O(c1__3[10]));
  LUT2 #(
    .INIT(4'h6)) 
    \S[18]_i_8 
       (.I0(RDEF[10]),
        .I1(\RABC_reg_n_0_[10] ),
        .O(\addSum/p__17 [10]));
  LUT4 #(
    .INIT(16'h8778)) 
    \S[1]_i_1 
       (.I0(RDEF[0]),
        .I1(\RABC_reg_n_0_[0] ),
        .I2(\RABC_reg_n_0_[1] ),
        .I3(RDEF[1]),
        .O(RS[1]));
  LUT6 #(
    .INIT(64'hE88817771777E888)) 
    \S[2]_i_1 
       (.I0(\RABC_reg_n_0_[1] ),
        .I1(RDEF[1]),
        .I2(RDEF[0]),
        .I3(\RABC_reg_n_0_[0] ),
        .I4(\RABC_reg_n_0_[2] ),
        .I5(RDEF[2]),
        .O(RS[2]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \S[3]_i_1 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(\RABC_reg_n_0_[3] ),
        .I2(RDEF[3]),
        .O(RS[3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \S[4]_i_1 
       (.I0(\RABC_reg_n_0_[3] ),
        .I1(RDEF[3]),
        .I2(\S[4]_i_2_n_0 ),
        .I3(\RABC_reg_n_0_[4] ),
        .I4(RDEF[4]),
        .O(RS[4]));
  LUT6 #(
    .INIT(64'hFFFFF880F8800000)) 
    \S[4]_i_2 
       (.I0(\RABC_reg_n_0_[0] ),
        .I1(RDEF[0]),
        .I2(RDEF[1]),
        .I3(\RABC_reg_n_0_[1] ),
        .I4(RDEF[2]),
        .I5(\RABC_reg_n_0_[2] ),
        .O(\S[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \S[5]_i_1 
       (.I0(\S[6]_i_2_n_0 ),
        .I1(\RABC_reg_n_0_[5] ),
        .I2(RDEF[5]),
        .O(RS[5]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \S[6]_i_1 
       (.I0(\RABC_reg_n_0_[5] ),
        .I1(RDEF[5]),
        .I2(\S[6]_i_2_n_0 ),
        .I3(\RABC_reg_n_0_[6] ),
        .I4(RDEF[6]),
        .O(RS[6]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[6]_i_2 
       (.I0(\S[4]_i_2_n_0 ),
        .I1(RDEF[3]),
        .I2(\RABC_reg_n_0_[3] ),
        .I3(RDEF[4]),
        .I4(\RABC_reg_n_0_[4] ),
        .O(\S[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \S[7]_i_1 
       (.I0(\S[8]_i_2_n_0 ),
        .I1(\RABC_reg_n_0_[7] ),
        .I2(RDEF[7]),
        .O(RS[7]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \S[8]_i_1 
       (.I0(\RABC_reg_n_0_[7] ),
        .I1(RDEF[7]),
        .I2(\S[8]_i_2_n_0 ),
        .I3(\RABC_reg_n_0_[8] ),
        .I4(RDEF[8]),
        .O(RS[8]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \S[8]_i_2 
       (.I0(\S[6]_i_2_n_0 ),
        .I1(RDEF[5]),
        .I2(\RABC_reg_n_0_[5] ),
        .I3(RDEF[6]),
        .I4(\RABC_reg_n_0_[6] ),
        .O(\S[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \S[9]_i_1 
       (.I0(\S[10]_i_2_n_0 ),
        .I1(\RABC_reg_n_0_[9] ),
        .I2(RDEF[9]),
        .O(RS[9]));
  OBUF \S_OBUF[0]_inst 
       (.I(S_OBUF[0]),
        .O(S[0]));
  OBUF \S_OBUF[10]_inst 
       (.I(S_OBUF[10]),
        .O(S[10]));
  OBUF \S_OBUF[11]_inst 
       (.I(S_OBUF[11]),
        .O(S[11]));
  OBUF \S_OBUF[12]_inst 
       (.I(S_OBUF[12]),
        .O(S[12]));
  OBUF \S_OBUF[13]_inst 
       (.I(S_OBUF[13]),
        .O(S[13]));
  OBUF \S_OBUF[14]_inst 
       (.I(S_OBUF[14]),
        .O(S[14]));
  OBUF \S_OBUF[15]_inst 
       (.I(S_OBUF[15]),
        .O(S[15]));
  OBUF \S_OBUF[16]_inst 
       (.I(S_OBUF[16]),
        .O(S[16]));
  OBUF \S_OBUF[17]_inst 
       (.I(S_OBUF[17]),
        .O(S[17]));
  OBUF \S_OBUF[18]_inst 
       (.I(S_OBUF[18]),
        .O(S[18]));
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
        .D(\addSum/p ),
        .Q(S_OBUF[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[10]),
        .Q(S_OBUF[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[11]),
        .Q(S_OBUF[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[12]),
        .Q(S_OBUF[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[13]),
        .Q(S_OBUF[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[14]),
        .Q(S_OBUF[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[15]),
        .Q(S_OBUF[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[16]),
        .Q(S_OBUF[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[17]),
        .Q(S_OBUF[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \S_reg[18] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(RS[18]),
        .Q(S_OBUF[18]),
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

// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Jul  2 15:05:17 2026
// Host        : SmST14 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/veliog_project_num1_minceol/basys_RTL_ver_0702/basys_RTL_ver_0702.gen/sources_1/bd/basys_RTL_ver/ip/basys_RTL_ver_fsm_cover_0_0/basys_RTL_ver_fsm_cover_0_0_stub.v
// Design      : basys_RTL_ver_fsm_cover_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "fsm_cover,Vivado 2022.2" *)
module basys_RTL_ver_fsm_cover_0_0(clk, rst, rain_n, ain1, ain2, pwma, state_out)
/* synthesis syn_black_box black_box_pad_pin="clk,rst,rain_n,ain1,ain2,pwma,state_out[1:0]" */;
  input clk;
  input rst;
  input rain_n;
  output ain1;
  output ain2;
  output pwma;
  output [1:0]state_out;
endmodule

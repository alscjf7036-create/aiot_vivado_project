// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Jul  2 15:05:17 2026
// Host        : SmST14 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/veliog_project_num1_minceol/basys_RTL_ver_0702/basys_RTL_ver_0702.gen/sources_1/bd/basys_RTL_ver/ip/basys_RTL_ver_fsm_cover_0_0/basys_RTL_ver_fsm_cover_0_0_sim_netlist.v
// Design      : basys_RTL_ver_fsm_cover_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "basys_RTL_ver_fsm_cover_0_0,fsm_cover,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "fsm_cover,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module basys_RTL_ver_fsm_cover_0_0
   (clk,
    rst,
    rain_n,
    ain1,
    ain2,
    pwma,
    state_out);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input rst;
  input rain_n;
  output ain1;
  output ain2;
  output pwma;
  output [1:0]state_out;

  wire ain1;
  wire ain2;
  wire clk;
  wire rain_n;
  wire rst;
  wire [1:0]state_out;

  assign pwma = state_out[0];
  basys_RTL_ver_fsm_cover_0_0_fsm_cover inst
       (.\FSM_sequential_state_reg[0]_0 (state_out[0]),
        .\FSM_sequential_state_reg[1]_0 (state_out[1]),
        .ain1(ain1),
        .ain2(ain2),
        .clk(clk),
        .rain_n(rain_n),
        .rst(rst));
endmodule

(* ORIG_REF_NAME = "fsm_cover" *) 
module basys_RTL_ver_fsm_cover_0_0_fsm_cover
   (\FSM_sequential_state_reg[0]_0 ,
    \FSM_sequential_state_reg[1]_0 ,
    ain2,
    ain1,
    rst,
    clk,
    rain_n);
  output \FSM_sequential_state_reg[0]_0 ;
  output \FSM_sequential_state_reg[1]_0 ;
  output ain2;
  output ain1;
  input rst;
  input clk;
  input rain_n;

  wire \FSM_sequential_state[0]_i_10_n_0 ;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[0]_i_2_n_0 ;
  wire \FSM_sequential_state[0]_i_3_n_0 ;
  wire \FSM_sequential_state[0]_i_4_n_0 ;
  wire \FSM_sequential_state[0]_i_5_n_0 ;
  wire \FSM_sequential_state[0]_i_6_n_0 ;
  wire \FSM_sequential_state[0]_i_7_n_0 ;
  wire \FSM_sequential_state[0]_i_8_n_0 ;
  wire \FSM_sequential_state[0]_i_9_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire \FSM_sequential_state_reg[0]_0 ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire ain1;
  wire ain2;
  wire clk;
  wire rain_n;
  wire rst;
  wire tmr0_carry__0_n_0;
  wire tmr0_carry__0_n_1;
  wire tmr0_carry__0_n_2;
  wire tmr0_carry__0_n_3;
  wire tmr0_carry__0_n_4;
  wire tmr0_carry__0_n_5;
  wire tmr0_carry__0_n_6;
  wire tmr0_carry__0_n_7;
  wire tmr0_carry__1_n_0;
  wire tmr0_carry__1_n_1;
  wire tmr0_carry__1_n_2;
  wire tmr0_carry__1_n_3;
  wire tmr0_carry__1_n_4;
  wire tmr0_carry__1_n_5;
  wire tmr0_carry__1_n_6;
  wire tmr0_carry__1_n_7;
  wire tmr0_carry__2_n_0;
  wire tmr0_carry__2_n_1;
  wire tmr0_carry__2_n_2;
  wire tmr0_carry__2_n_3;
  wire tmr0_carry__2_n_4;
  wire tmr0_carry__2_n_5;
  wire tmr0_carry__2_n_6;
  wire tmr0_carry__2_n_7;
  wire tmr0_carry__3_n_0;
  wire tmr0_carry__3_n_1;
  wire tmr0_carry__3_n_2;
  wire tmr0_carry__3_n_3;
  wire tmr0_carry__3_n_4;
  wire tmr0_carry__3_n_5;
  wire tmr0_carry__3_n_6;
  wire tmr0_carry__3_n_7;
  wire tmr0_carry__4_n_0;
  wire tmr0_carry__4_n_1;
  wire tmr0_carry__4_n_2;
  wire tmr0_carry__4_n_3;
  wire tmr0_carry__4_n_4;
  wire tmr0_carry__4_n_5;
  wire tmr0_carry__4_n_6;
  wire tmr0_carry__4_n_7;
  wire tmr0_carry__5_n_0;
  wire tmr0_carry__5_n_1;
  wire tmr0_carry__5_n_2;
  wire tmr0_carry__5_n_3;
  wire tmr0_carry__5_n_4;
  wire tmr0_carry__5_n_5;
  wire tmr0_carry__5_n_6;
  wire tmr0_carry__5_n_7;
  wire tmr0_carry__6_n_7;
  wire tmr0_carry_n_0;
  wire tmr0_carry_n_1;
  wire tmr0_carry_n_2;
  wire tmr0_carry_n_3;
  wire tmr0_carry_n_4;
  wire tmr0_carry_n_5;
  wire tmr0_carry_n_6;
  wire tmr0_carry_n_7;
  wire \tmr[0]_i_1_n_0 ;
  wire \tmr[10]_i_1_n_0 ;
  wire \tmr[11]_i_1_n_0 ;
  wire \tmr[12]_i_1_n_0 ;
  wire \tmr[13]_i_1_n_0 ;
  wire \tmr[14]_i_1_n_0 ;
  wire \tmr[15]_i_1_n_0 ;
  wire \tmr[16]_i_1_n_0 ;
  wire \tmr[17]_i_1_n_0 ;
  wire \tmr[18]_i_1_n_0 ;
  wire \tmr[19]_i_1_n_0 ;
  wire \tmr[1]_i_1_n_0 ;
  wire \tmr[20]_i_1_n_0 ;
  wire \tmr[21]_i_1_n_0 ;
  wire \tmr[22]_i_1_n_0 ;
  wire \tmr[23]_i_1_n_0 ;
  wire \tmr[24]_i_1_n_0 ;
  wire \tmr[25]_i_1_n_0 ;
  wire \tmr[26]_i_1_n_0 ;
  wire \tmr[27]_i_1_n_0 ;
  wire \tmr[28]_i_1_n_0 ;
  wire \tmr[29]_i_1_n_0 ;
  wire \tmr[2]_i_1_n_0 ;
  wire \tmr[3]_i_1_n_0 ;
  wire \tmr[4]_i_1_n_0 ;
  wire \tmr[5]_i_1_n_0 ;
  wire \tmr[6]_i_1_n_0 ;
  wire \tmr[7]_i_1_n_0 ;
  wire \tmr[8]_i_1_n_0 ;
  wire \tmr[9]_i_1_n_0 ;
  wire \tmr_reg_n_0_[0] ;
  wire \tmr_reg_n_0_[10] ;
  wire \tmr_reg_n_0_[11] ;
  wire \tmr_reg_n_0_[12] ;
  wire \tmr_reg_n_0_[13] ;
  wire \tmr_reg_n_0_[14] ;
  wire \tmr_reg_n_0_[15] ;
  wire \tmr_reg_n_0_[16] ;
  wire \tmr_reg_n_0_[17] ;
  wire \tmr_reg_n_0_[18] ;
  wire \tmr_reg_n_0_[19] ;
  wire \tmr_reg_n_0_[1] ;
  wire \tmr_reg_n_0_[20] ;
  wire \tmr_reg_n_0_[21] ;
  wire \tmr_reg_n_0_[22] ;
  wire \tmr_reg_n_0_[23] ;
  wire \tmr_reg_n_0_[24] ;
  wire \tmr_reg_n_0_[25] ;
  wire \tmr_reg_n_0_[26] ;
  wire \tmr_reg_n_0_[27] ;
  wire \tmr_reg_n_0_[28] ;
  wire \tmr_reg_n_0_[29] ;
  wire \tmr_reg_n_0_[2] ;
  wire \tmr_reg_n_0_[3] ;
  wire \tmr_reg_n_0_[4] ;
  wire \tmr_reg_n_0_[5] ;
  wire \tmr_reg_n_0_[6] ;
  wire \tmr_reg_n_0_[7] ;
  wire \tmr_reg_n_0_[8] ;
  wire \tmr_reg_n_0_[9] ;
  wire [3:0]NLW_tmr0_carry__6_CO_UNCONNECTED;
  wire [3:1]NLW_tmr0_carry__6_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hAAAAAEFF55555555)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(\FSM_sequential_state[0]_i_2_n_0 ),
        .I1(\FSM_sequential_state[0]_i_3_n_0 ),
        .I2(\FSM_sequential_state[0]_i_4_n_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\tmr_reg_n_0_[29] ),
        .I5(\FSM_sequential_state_reg[0]_0 ),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_sequential_state[0]_i_10 
       (.I0(\tmr_reg_n_0_[5] ),
        .I1(\tmr_reg_n_0_[0] ),
        .I2(\tmr_reg_n_0_[1] ),
        .I3(\tmr_reg_n_0_[4] ),
        .O(\FSM_sequential_state[0]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(rain_n),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .O(\FSM_sequential_state[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF10555555)) 
    \FSM_sequential_state[0]_i_3 
       (.I0(\FSM_sequential_state[0]_i_5_n_0 ),
        .I1(\tmr_reg_n_0_[14] ),
        .I2(\FSM_sequential_state[0]_i_6_n_0 ),
        .I3(\tmr_reg_n_0_[15] ),
        .I4(\tmr_reg_n_0_[16] ),
        .I5(\FSM_sequential_state[0]_i_7_n_0 ),
        .O(\FSM_sequential_state[0]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \FSM_sequential_state[0]_i_4 
       (.I0(\tmr_reg_n_0_[27] ),
        .I1(\tmr_reg_n_0_[25] ),
        .I2(\tmr_reg_n_0_[26] ),
        .O(\FSM_sequential_state[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[0]_i_5 
       (.I0(\tmr_reg_n_0_[19] ),
        .I1(\tmr_reg_n_0_[20] ),
        .I2(\tmr_reg_n_0_[17] ),
        .I3(\tmr_reg_n_0_[18] ),
        .O(\FSM_sequential_state[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h11115515FFFFFFFF)) 
    \FSM_sequential_state[0]_i_6 
       (.I0(\FSM_sequential_state[0]_i_8_n_0 ),
        .I1(\tmr_reg_n_0_[9] ),
        .I2(\FSM_sequential_state[0]_i_9_n_0 ),
        .I3(\FSM_sequential_state[0]_i_10_n_0 ),
        .I4(\tmr_reg_n_0_[8] ),
        .I5(\tmr_reg_n_0_[13] ),
        .O(\FSM_sequential_state[0]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_sequential_state[0]_i_7 
       (.I0(\tmr_reg_n_0_[23] ),
        .I1(\tmr_reg_n_0_[24] ),
        .I2(\tmr_reg_n_0_[21] ),
        .I3(\tmr_reg_n_0_[22] ),
        .O(\FSM_sequential_state[0]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \FSM_sequential_state[0]_i_8 
       (.I0(\tmr_reg_n_0_[12] ),
        .I1(\tmr_reg_n_0_[10] ),
        .I2(\tmr_reg_n_0_[11] ),
        .O(\FSM_sequential_state[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \FSM_sequential_state[0]_i_9 
       (.I0(\tmr_reg_n_0_[2] ),
        .I1(\tmr_reg_n_0_[3] ),
        .I2(\tmr_reg_n_0_[6] ),
        .I3(\tmr_reg_n_0_[7] ),
        .O(\FSM_sequential_state[0]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h51FFAE00)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(\tmr_reg_n_0_[29] ),
        .I1(\tmr_reg_n_0_[28] ),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\FSM_sequential_state_reg[0]_0 ),
        .I4(\FSM_sequential_state_reg[1]_0 ),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAAAEEFE)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(\FSM_sequential_state[0]_i_7_n_0 ),
        .I1(\FSM_sequential_state[1]_i_3_n_0 ),
        .I2(\FSM_sequential_state[0]_i_6_n_0 ),
        .I3(\tmr_reg_n_0_[14] ),
        .I4(\FSM_sequential_state[0]_i_5_n_0 ),
        .I5(\FSM_sequential_state[0]_i_4_n_0 ),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(\tmr_reg_n_0_[16] ),
        .I1(\tmr_reg_n_0_[15] ),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  (* FSM_ENCODED_STATES = "S_CLOSED:00,S_OPENING:01,S_OPEN:10,S_CLOSING:11" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(\FSM_sequential_state_reg[0]_0 ),
        .R(rst));
  (* FSM_ENCODED_STATES = "S_CLOSED:00,S_OPENING:01,S_OPEN:10,S_CLOSING:11" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(\FSM_sequential_state_reg[1]_0 ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h2)) 
    ain1_INST_0
       (.I0(\FSM_sequential_state_reg[0]_0 ),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .O(ain1));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ain2_INST_0
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(\FSM_sequential_state_reg[0]_0 ),
        .O(ain2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry
       (.CI(1'b0),
        .CO({tmr0_carry_n_0,tmr0_carry_n_1,tmr0_carry_n_2,tmr0_carry_n_3}),
        .CYINIT(\tmr_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tmr0_carry_n_4,tmr0_carry_n_5,tmr0_carry_n_6,tmr0_carry_n_7}),
        .S({\tmr_reg_n_0_[4] ,\tmr_reg_n_0_[3] ,\tmr_reg_n_0_[2] ,\tmr_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry__0
       (.CI(tmr0_carry_n_0),
        .CO({tmr0_carry__0_n_0,tmr0_carry__0_n_1,tmr0_carry__0_n_2,tmr0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tmr0_carry__0_n_4,tmr0_carry__0_n_5,tmr0_carry__0_n_6,tmr0_carry__0_n_7}),
        .S({\tmr_reg_n_0_[8] ,\tmr_reg_n_0_[7] ,\tmr_reg_n_0_[6] ,\tmr_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry__1
       (.CI(tmr0_carry__0_n_0),
        .CO({tmr0_carry__1_n_0,tmr0_carry__1_n_1,tmr0_carry__1_n_2,tmr0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tmr0_carry__1_n_4,tmr0_carry__1_n_5,tmr0_carry__1_n_6,tmr0_carry__1_n_7}),
        .S({\tmr_reg_n_0_[12] ,\tmr_reg_n_0_[11] ,\tmr_reg_n_0_[10] ,\tmr_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry__2
       (.CI(tmr0_carry__1_n_0),
        .CO({tmr0_carry__2_n_0,tmr0_carry__2_n_1,tmr0_carry__2_n_2,tmr0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tmr0_carry__2_n_4,tmr0_carry__2_n_5,tmr0_carry__2_n_6,tmr0_carry__2_n_7}),
        .S({\tmr_reg_n_0_[16] ,\tmr_reg_n_0_[15] ,\tmr_reg_n_0_[14] ,\tmr_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry__3
       (.CI(tmr0_carry__2_n_0),
        .CO({tmr0_carry__3_n_0,tmr0_carry__3_n_1,tmr0_carry__3_n_2,tmr0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tmr0_carry__3_n_4,tmr0_carry__3_n_5,tmr0_carry__3_n_6,tmr0_carry__3_n_7}),
        .S({\tmr_reg_n_0_[20] ,\tmr_reg_n_0_[19] ,\tmr_reg_n_0_[18] ,\tmr_reg_n_0_[17] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry__4
       (.CI(tmr0_carry__3_n_0),
        .CO({tmr0_carry__4_n_0,tmr0_carry__4_n_1,tmr0_carry__4_n_2,tmr0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tmr0_carry__4_n_4,tmr0_carry__4_n_5,tmr0_carry__4_n_6,tmr0_carry__4_n_7}),
        .S({\tmr_reg_n_0_[24] ,\tmr_reg_n_0_[23] ,\tmr_reg_n_0_[22] ,\tmr_reg_n_0_[21] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry__5
       (.CI(tmr0_carry__4_n_0),
        .CO({tmr0_carry__5_n_0,tmr0_carry__5_n_1,tmr0_carry__5_n_2,tmr0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tmr0_carry__5_n_4,tmr0_carry__5_n_5,tmr0_carry__5_n_6,tmr0_carry__5_n_7}),
        .S({\tmr_reg_n_0_[28] ,\tmr_reg_n_0_[27] ,\tmr_reg_n_0_[26] ,\tmr_reg_n_0_[25] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tmr0_carry__6
       (.CI(tmr0_carry__5_n_0),
        .CO(NLW_tmr0_carry__6_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_tmr0_carry__6_O_UNCONNECTED[3:1],tmr0_carry__6_n_7}),
        .S({1'b0,1'b0,1'b0,\tmr_reg_n_0_[29] }));
  LUT6 #(
    .INIT(64'h0010101000100010)) 
    \tmr[0]_i_1 
       (.I0(\tmr_reg_n_0_[0] ),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[10]_i_1 
       (.I0(tmr0_carry__1_n_6),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[11]_i_1 
       (.I0(tmr0_carry__1_n_5),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[12]_i_1 
       (.I0(tmr0_carry__1_n_4),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[13]_i_1 
       (.I0(tmr0_carry__2_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[14]_i_1 
       (.I0(tmr0_carry__2_n_6),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[15]_i_1 
       (.I0(tmr0_carry__2_n_5),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[16]_i_1 
       (.I0(tmr0_carry__2_n_4),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[17]_i_1 
       (.I0(tmr0_carry__3_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[18]_i_1 
       (.I0(tmr0_carry__3_n_6),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[19]_i_1 
       (.I0(tmr0_carry__3_n_5),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[1]_i_1 
       (.I0(tmr0_carry_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[20]_i_1 
       (.I0(tmr0_carry__3_n_4),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[21]_i_1 
       (.I0(tmr0_carry__4_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[22]_i_1 
       (.I0(tmr0_carry__4_n_6),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[23]_i_1 
       (.I0(tmr0_carry__4_n_5),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[24]_i_1 
       (.I0(tmr0_carry__4_n_4),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[25]_i_1 
       (.I0(tmr0_carry__5_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[25]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[26]_i_1 
       (.I0(tmr0_carry__5_n_6),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[26]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[27]_i_1 
       (.I0(tmr0_carry__5_n_5),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[28]_i_1 
       (.I0(tmr0_carry__5_n_4),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[28]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[29]_i_1 
       (.I0(tmr0_carry__6_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[2]_i_1 
       (.I0(tmr0_carry_n_6),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[3]_i_1 
       (.I0(tmr0_carry_n_5),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[4]_i_1 
       (.I0(tmr0_carry_n_4),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[5]_i_1 
       (.I0(tmr0_carry__0_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[6]_i_1 
       (.I0(tmr0_carry__0_n_6),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[7]_i_1 
       (.I0(tmr0_carry__0_n_5),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[8]_i_1 
       (.I0(tmr0_carry__0_n_4),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020202000200020)) 
    \tmr[9]_i_1 
       (.I0(tmr0_carry__1_n_7),
        .I1(\tmr_reg_n_0_[29] ),
        .I2(\FSM_sequential_state_reg[0]_0 ),
        .I3(\tmr_reg_n_0_[28] ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(\FSM_sequential_state[0]_i_3_n_0 ),
        .O(\tmr[9]_i_1_n_0 ));
  FDRE \tmr_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[0]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[0] ),
        .R(rst));
  FDRE \tmr_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[10]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[10] ),
        .R(rst));
  FDRE \tmr_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[11]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[11] ),
        .R(rst));
  FDRE \tmr_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[12]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[12] ),
        .R(rst));
  FDRE \tmr_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[13]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[13] ),
        .R(rst));
  FDRE \tmr_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[14]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[14] ),
        .R(rst));
  FDRE \tmr_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[15]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[15] ),
        .R(rst));
  FDRE \tmr_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[16]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[16] ),
        .R(rst));
  FDRE \tmr_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[17]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[17] ),
        .R(rst));
  FDRE \tmr_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[18]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[18] ),
        .R(rst));
  FDRE \tmr_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[19]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[19] ),
        .R(rst));
  FDRE \tmr_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[1]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[1] ),
        .R(rst));
  FDRE \tmr_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[20]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[20] ),
        .R(rst));
  FDRE \tmr_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[21]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[21] ),
        .R(rst));
  FDRE \tmr_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[22]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[22] ),
        .R(rst));
  FDRE \tmr_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[23]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[23] ),
        .R(rst));
  FDRE \tmr_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[24]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[24] ),
        .R(rst));
  FDRE \tmr_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[25]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[25] ),
        .R(rst));
  FDRE \tmr_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[26]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[26] ),
        .R(rst));
  FDRE \tmr_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[27]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[27] ),
        .R(rst));
  FDRE \tmr_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[28]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[28] ),
        .R(rst));
  FDRE \tmr_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[29]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[29] ),
        .R(rst));
  FDRE \tmr_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[2]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[2] ),
        .R(rst));
  FDRE \tmr_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[3]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[3] ),
        .R(rst));
  FDRE \tmr_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[4]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[4] ),
        .R(rst));
  FDRE \tmr_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[5]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[5] ),
        .R(rst));
  FDRE \tmr_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[6]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[6] ),
        .R(rst));
  FDRE \tmr_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[7]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[7] ),
        .R(rst));
  FDRE \tmr_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[8]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[8] ),
        .R(rst));
  FDRE \tmr_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\tmr[9]_i_1_n_0 ),
        .Q(\tmr_reg_n_0_[9] ),
        .R(rst));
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

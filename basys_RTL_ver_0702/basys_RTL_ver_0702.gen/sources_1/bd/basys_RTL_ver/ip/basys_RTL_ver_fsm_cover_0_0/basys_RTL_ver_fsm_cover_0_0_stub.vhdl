-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Jul  2 15:05:17 2026
-- Host        : SmST14 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               d:/veliog_project_num1_minceol/basys_RTL_ver_0702/basys_RTL_ver_0702.gen/sources_1/bd/basys_RTL_ver/ip/basys_RTL_ver_fsm_cover_0_0/basys_RTL_ver_fsm_cover_0_0_stub.vhdl
-- Design      : basys_RTL_ver_fsm_cover_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity basys_RTL_ver_fsm_cover_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    rain_n : in STD_LOGIC;
    ain1 : out STD_LOGIC;
    ain2 : out STD_LOGIC;
    pwma : out STD_LOGIC;
    state_out : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );

end basys_RTL_ver_fsm_cover_0_0;

architecture stub of basys_RTL_ver_fsm_cover_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst,rain_n,ain1,ain2,pwma,state_out[1:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "fsm_cover,Vivado 2022.2";
begin
end;

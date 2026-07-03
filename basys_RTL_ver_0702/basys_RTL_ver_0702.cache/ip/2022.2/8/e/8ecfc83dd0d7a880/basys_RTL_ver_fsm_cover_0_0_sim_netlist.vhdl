-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Jul  2 15:05:17 2026
-- Host        : SmST14 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ basys_RTL_ver_fsm_cover_0_0_sim_netlist.vhdl
-- Design      : basys_RTL_ver_fsm_cover_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fsm_cover is
  port (
    \FSM_sequential_state_reg[0]_0\ : out STD_LOGIC;
    \FSM_sequential_state_reg[1]_0\ : out STD_LOGIC;
    ain2 : out STD_LOGIC;
    ain1 : out STD_LOGIC;
    rst : in STD_LOGIC;
    clk : in STD_LOGIC;
    rain_n : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fsm_cover;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fsm_cover is
  signal \FSM_sequential_state[0]_i_10_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_8_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_9_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_3_n_0\ : STD_LOGIC;
  signal \^fsm_sequential_state_reg[0]_0\ : STD_LOGIC;
  signal \^fsm_sequential_state_reg[1]_0\ : STD_LOGIC;
  signal \tmr0_carry__0_n_0\ : STD_LOGIC;
  signal \tmr0_carry__0_n_1\ : STD_LOGIC;
  signal \tmr0_carry__0_n_2\ : STD_LOGIC;
  signal \tmr0_carry__0_n_3\ : STD_LOGIC;
  signal \tmr0_carry__0_n_4\ : STD_LOGIC;
  signal \tmr0_carry__0_n_5\ : STD_LOGIC;
  signal \tmr0_carry__0_n_6\ : STD_LOGIC;
  signal \tmr0_carry__0_n_7\ : STD_LOGIC;
  signal \tmr0_carry__1_n_0\ : STD_LOGIC;
  signal \tmr0_carry__1_n_1\ : STD_LOGIC;
  signal \tmr0_carry__1_n_2\ : STD_LOGIC;
  signal \tmr0_carry__1_n_3\ : STD_LOGIC;
  signal \tmr0_carry__1_n_4\ : STD_LOGIC;
  signal \tmr0_carry__1_n_5\ : STD_LOGIC;
  signal \tmr0_carry__1_n_6\ : STD_LOGIC;
  signal \tmr0_carry__1_n_7\ : STD_LOGIC;
  signal \tmr0_carry__2_n_0\ : STD_LOGIC;
  signal \tmr0_carry__2_n_1\ : STD_LOGIC;
  signal \tmr0_carry__2_n_2\ : STD_LOGIC;
  signal \tmr0_carry__2_n_3\ : STD_LOGIC;
  signal \tmr0_carry__2_n_4\ : STD_LOGIC;
  signal \tmr0_carry__2_n_5\ : STD_LOGIC;
  signal \tmr0_carry__2_n_6\ : STD_LOGIC;
  signal \tmr0_carry__2_n_7\ : STD_LOGIC;
  signal \tmr0_carry__3_n_0\ : STD_LOGIC;
  signal \tmr0_carry__3_n_1\ : STD_LOGIC;
  signal \tmr0_carry__3_n_2\ : STD_LOGIC;
  signal \tmr0_carry__3_n_3\ : STD_LOGIC;
  signal \tmr0_carry__3_n_4\ : STD_LOGIC;
  signal \tmr0_carry__3_n_5\ : STD_LOGIC;
  signal \tmr0_carry__3_n_6\ : STD_LOGIC;
  signal \tmr0_carry__3_n_7\ : STD_LOGIC;
  signal \tmr0_carry__4_n_0\ : STD_LOGIC;
  signal \tmr0_carry__4_n_1\ : STD_LOGIC;
  signal \tmr0_carry__4_n_2\ : STD_LOGIC;
  signal \tmr0_carry__4_n_3\ : STD_LOGIC;
  signal \tmr0_carry__4_n_4\ : STD_LOGIC;
  signal \tmr0_carry__4_n_5\ : STD_LOGIC;
  signal \tmr0_carry__4_n_6\ : STD_LOGIC;
  signal \tmr0_carry__4_n_7\ : STD_LOGIC;
  signal \tmr0_carry__5_n_0\ : STD_LOGIC;
  signal \tmr0_carry__5_n_1\ : STD_LOGIC;
  signal \tmr0_carry__5_n_2\ : STD_LOGIC;
  signal \tmr0_carry__5_n_3\ : STD_LOGIC;
  signal \tmr0_carry__5_n_4\ : STD_LOGIC;
  signal \tmr0_carry__5_n_5\ : STD_LOGIC;
  signal \tmr0_carry__5_n_6\ : STD_LOGIC;
  signal \tmr0_carry__5_n_7\ : STD_LOGIC;
  signal \tmr0_carry__6_n_7\ : STD_LOGIC;
  signal tmr0_carry_n_0 : STD_LOGIC;
  signal tmr0_carry_n_1 : STD_LOGIC;
  signal tmr0_carry_n_2 : STD_LOGIC;
  signal tmr0_carry_n_3 : STD_LOGIC;
  signal tmr0_carry_n_4 : STD_LOGIC;
  signal tmr0_carry_n_5 : STD_LOGIC;
  signal tmr0_carry_n_6 : STD_LOGIC;
  signal tmr0_carry_n_7 : STD_LOGIC;
  signal \tmr[0]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[10]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[11]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[12]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[13]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[14]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[15]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[16]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[17]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[18]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[19]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[1]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[20]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[21]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[22]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[23]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[24]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[25]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[26]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[27]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[28]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[29]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[2]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[3]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[4]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[5]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[6]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[7]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[8]_i_1_n_0\ : STD_LOGIC;
  signal \tmr[9]_i_1_n_0\ : STD_LOGIC;
  signal \tmr_reg_n_0_[0]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[10]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[11]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[12]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[13]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[14]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[15]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[16]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[17]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[18]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[19]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[1]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[20]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[21]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[22]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[23]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[24]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[25]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[26]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[27]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[28]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[29]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[2]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[3]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[4]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[5]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[6]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[7]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[8]\ : STD_LOGIC;
  signal \tmr_reg_n_0_[9]\ : STD_LOGIC;
  signal \NLW_tmr0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tmr0_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair0";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "S_CLOSED:00,S_OPENING:01,S_OPEN:10,S_CLOSING:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "S_CLOSED:00,S_OPENING:01,S_OPEN:10,S_CLOSING:11";
  attribute SOFT_HLUTNM of ain1_INST_0 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of ain2_INST_0 : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of tmr0_carry : label is 35;
  attribute ADDER_THRESHOLD of \tmr0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \tmr0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \tmr0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \tmr0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \tmr0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \tmr0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \tmr0_carry__6\ : label is 35;
begin
  \FSM_sequential_state_reg[0]_0\ <= \^fsm_sequential_state_reg[0]_0\;
  \FSM_sequential_state_reg[1]_0\ <= \^fsm_sequential_state_reg[1]_0\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAEFF55555555"
    )
        port map (
      I0 => \FSM_sequential_state[0]_i_2_n_0\,
      I1 => \FSM_sequential_state[0]_i_3_n_0\,
      I2 => \FSM_sequential_state[0]_i_4_n_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \tmr_reg_n_0_[29]\,
      I5 => \^fsm_sequential_state_reg[0]_0\,
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[0]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \tmr_reg_n_0_[5]\,
      I1 => \tmr_reg_n_0_[0]\,
      I2 => \tmr_reg_n_0_[1]\,
      I3 => \tmr_reg_n_0_[4]\,
      O => \FSM_sequential_state[0]_i_10_n_0\
    );
\FSM_sequential_state[0]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \^fsm_sequential_state_reg[1]_0\,
      I1 => rain_n,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      O => \FSM_sequential_state[0]_i_2_n_0\
    );
\FSM_sequential_state[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF10555555"
    )
        port map (
      I0 => \FSM_sequential_state[0]_i_5_n_0\,
      I1 => \tmr_reg_n_0_[14]\,
      I2 => \FSM_sequential_state[0]_i_6_n_0\,
      I3 => \tmr_reg_n_0_[15]\,
      I4 => \tmr_reg_n_0_[16]\,
      I5 => \FSM_sequential_state[0]_i_7_n_0\,
      O => \FSM_sequential_state[0]_i_3_n_0\
    );
\FSM_sequential_state[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \tmr_reg_n_0_[27]\,
      I1 => \tmr_reg_n_0_[25]\,
      I2 => \tmr_reg_n_0_[26]\,
      O => \FSM_sequential_state[0]_i_4_n_0\
    );
\FSM_sequential_state[0]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \tmr_reg_n_0_[19]\,
      I1 => \tmr_reg_n_0_[20]\,
      I2 => \tmr_reg_n_0_[17]\,
      I3 => \tmr_reg_n_0_[18]\,
      O => \FSM_sequential_state[0]_i_5_n_0\
    );
\FSM_sequential_state[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"11115515FFFFFFFF"
    )
        port map (
      I0 => \FSM_sequential_state[0]_i_8_n_0\,
      I1 => \tmr_reg_n_0_[9]\,
      I2 => \FSM_sequential_state[0]_i_9_n_0\,
      I3 => \FSM_sequential_state[0]_i_10_n_0\,
      I4 => \tmr_reg_n_0_[8]\,
      I5 => \tmr_reg_n_0_[13]\,
      O => \FSM_sequential_state[0]_i_6_n_0\
    );
\FSM_sequential_state[0]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \tmr_reg_n_0_[23]\,
      I1 => \tmr_reg_n_0_[24]\,
      I2 => \tmr_reg_n_0_[21]\,
      I3 => \tmr_reg_n_0_[22]\,
      O => \FSM_sequential_state[0]_i_7_n_0\
    );
\FSM_sequential_state[0]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \tmr_reg_n_0_[12]\,
      I1 => \tmr_reg_n_0_[10]\,
      I2 => \tmr_reg_n_0_[11]\,
      O => \FSM_sequential_state[0]_i_8_n_0\
    );
\FSM_sequential_state[0]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \tmr_reg_n_0_[2]\,
      I1 => \tmr_reg_n_0_[3]\,
      I2 => \tmr_reg_n_0_[6]\,
      I3 => \tmr_reg_n_0_[7]\,
      O => \FSM_sequential_state[0]_i_9_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"51FFAE00"
    )
        port map (
      I0 => \tmr_reg_n_0_[29]\,
      I1 => \tmr_reg_n_0_[28]\,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \^fsm_sequential_state_reg[0]_0\,
      I4 => \^fsm_sequential_state_reg[1]_0\,
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAAEEFE"
    )
        port map (
      I0 => \FSM_sequential_state[0]_i_7_n_0\,
      I1 => \FSM_sequential_state[1]_i_3_n_0\,
      I2 => \FSM_sequential_state[0]_i_6_n_0\,
      I3 => \tmr_reg_n_0_[14]\,
      I4 => \FSM_sequential_state[0]_i_5_n_0\,
      I5 => \FSM_sequential_state[0]_i_4_n_0\,
      O => \FSM_sequential_state[1]_i_2_n_0\
    );
\FSM_sequential_state[1]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \tmr_reg_n_0_[16]\,
      I1 => \tmr_reg_n_0_[15]\,
      O => \FSM_sequential_state[1]_i_3_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => \^fsm_sequential_state_reg[0]_0\,
      R => rst
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => \^fsm_sequential_state_reg[1]_0\,
      R => rst
    );
ain1_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^fsm_sequential_state_reg[0]_0\,
      I1 => \^fsm_sequential_state_reg[1]_0\,
      O => ain1
    );
ain2_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^fsm_sequential_state_reg[1]_0\,
      I1 => \^fsm_sequential_state_reg[0]_0\,
      O => ain2
    );
tmr0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => tmr0_carry_n_0,
      CO(2) => tmr0_carry_n_1,
      CO(1) => tmr0_carry_n_2,
      CO(0) => tmr0_carry_n_3,
      CYINIT => \tmr_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3) => tmr0_carry_n_4,
      O(2) => tmr0_carry_n_5,
      O(1) => tmr0_carry_n_6,
      O(0) => tmr0_carry_n_7,
      S(3) => \tmr_reg_n_0_[4]\,
      S(2) => \tmr_reg_n_0_[3]\,
      S(1) => \tmr_reg_n_0_[2]\,
      S(0) => \tmr_reg_n_0_[1]\
    );
\tmr0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => tmr0_carry_n_0,
      CO(3) => \tmr0_carry__0_n_0\,
      CO(2) => \tmr0_carry__0_n_1\,
      CO(1) => \tmr0_carry__0_n_2\,
      CO(0) => \tmr0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tmr0_carry__0_n_4\,
      O(2) => \tmr0_carry__0_n_5\,
      O(1) => \tmr0_carry__0_n_6\,
      O(0) => \tmr0_carry__0_n_7\,
      S(3) => \tmr_reg_n_0_[8]\,
      S(2) => \tmr_reg_n_0_[7]\,
      S(1) => \tmr_reg_n_0_[6]\,
      S(0) => \tmr_reg_n_0_[5]\
    );
\tmr0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmr0_carry__0_n_0\,
      CO(3) => \tmr0_carry__1_n_0\,
      CO(2) => \tmr0_carry__1_n_1\,
      CO(1) => \tmr0_carry__1_n_2\,
      CO(0) => \tmr0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tmr0_carry__1_n_4\,
      O(2) => \tmr0_carry__1_n_5\,
      O(1) => \tmr0_carry__1_n_6\,
      O(0) => \tmr0_carry__1_n_7\,
      S(3) => \tmr_reg_n_0_[12]\,
      S(2) => \tmr_reg_n_0_[11]\,
      S(1) => \tmr_reg_n_0_[10]\,
      S(0) => \tmr_reg_n_0_[9]\
    );
\tmr0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmr0_carry__1_n_0\,
      CO(3) => \tmr0_carry__2_n_0\,
      CO(2) => \tmr0_carry__2_n_1\,
      CO(1) => \tmr0_carry__2_n_2\,
      CO(0) => \tmr0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tmr0_carry__2_n_4\,
      O(2) => \tmr0_carry__2_n_5\,
      O(1) => \tmr0_carry__2_n_6\,
      O(0) => \tmr0_carry__2_n_7\,
      S(3) => \tmr_reg_n_0_[16]\,
      S(2) => \tmr_reg_n_0_[15]\,
      S(1) => \tmr_reg_n_0_[14]\,
      S(0) => \tmr_reg_n_0_[13]\
    );
\tmr0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmr0_carry__2_n_0\,
      CO(3) => \tmr0_carry__3_n_0\,
      CO(2) => \tmr0_carry__3_n_1\,
      CO(1) => \tmr0_carry__3_n_2\,
      CO(0) => \tmr0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tmr0_carry__3_n_4\,
      O(2) => \tmr0_carry__3_n_5\,
      O(1) => \tmr0_carry__3_n_6\,
      O(0) => \tmr0_carry__3_n_7\,
      S(3) => \tmr_reg_n_0_[20]\,
      S(2) => \tmr_reg_n_0_[19]\,
      S(1) => \tmr_reg_n_0_[18]\,
      S(0) => \tmr_reg_n_0_[17]\
    );
\tmr0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmr0_carry__3_n_0\,
      CO(3) => \tmr0_carry__4_n_0\,
      CO(2) => \tmr0_carry__4_n_1\,
      CO(1) => \tmr0_carry__4_n_2\,
      CO(0) => \tmr0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tmr0_carry__4_n_4\,
      O(2) => \tmr0_carry__4_n_5\,
      O(1) => \tmr0_carry__4_n_6\,
      O(0) => \tmr0_carry__4_n_7\,
      S(3) => \tmr_reg_n_0_[24]\,
      S(2) => \tmr_reg_n_0_[23]\,
      S(1) => \tmr_reg_n_0_[22]\,
      S(0) => \tmr_reg_n_0_[21]\
    );
\tmr0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmr0_carry__4_n_0\,
      CO(3) => \tmr0_carry__5_n_0\,
      CO(2) => \tmr0_carry__5_n_1\,
      CO(1) => \tmr0_carry__5_n_2\,
      CO(0) => \tmr0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \tmr0_carry__5_n_4\,
      O(2) => \tmr0_carry__5_n_5\,
      O(1) => \tmr0_carry__5_n_6\,
      O(0) => \tmr0_carry__5_n_7\,
      S(3) => \tmr_reg_n_0_[28]\,
      S(2) => \tmr_reg_n_0_[27]\,
      S(1) => \tmr_reg_n_0_[26]\,
      S(0) => \tmr_reg_n_0_[25]\
    );
\tmr0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmr0_carry__5_n_0\,
      CO(3 downto 0) => \NLW_tmr0_carry__6_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_tmr0_carry__6_O_UNCONNECTED\(3 downto 1),
      O(0) => \tmr0_carry__6_n_7\,
      S(3 downto 1) => B"000",
      S(0) => \tmr_reg_n_0_[29]\
    );
\tmr[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0010101000100010"
    )
        port map (
      I0 => \tmr_reg_n_0_[0]\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[0]_i_1_n_0\
    );
\tmr[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__1_n_6\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[10]_i_1_n_0\
    );
\tmr[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__1_n_5\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[11]_i_1_n_0\
    );
\tmr[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__1_n_4\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[12]_i_1_n_0\
    );
\tmr[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__2_n_7\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[13]_i_1_n_0\
    );
\tmr[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__2_n_6\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[14]_i_1_n_0\
    );
\tmr[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__2_n_5\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[15]_i_1_n_0\
    );
\tmr[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__2_n_4\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[16]_i_1_n_0\
    );
\tmr[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__3_n_7\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[17]_i_1_n_0\
    );
\tmr[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__3_n_6\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[18]_i_1_n_0\
    );
\tmr[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__3_n_5\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[19]_i_1_n_0\
    );
\tmr[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => tmr0_carry_n_7,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[1]_i_1_n_0\
    );
\tmr[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__3_n_4\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[20]_i_1_n_0\
    );
\tmr[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__4_n_7\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[21]_i_1_n_0\
    );
\tmr[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__4_n_6\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[22]_i_1_n_0\
    );
\tmr[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__4_n_5\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[23]_i_1_n_0\
    );
\tmr[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__4_n_4\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[24]_i_1_n_0\
    );
\tmr[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__5_n_7\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[25]_i_1_n_0\
    );
\tmr[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__5_n_6\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[26]_i_1_n_0\
    );
\tmr[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__5_n_5\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[27]_i_1_n_0\
    );
\tmr[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__5_n_4\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[28]_i_1_n_0\
    );
\tmr[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__6_n_7\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[29]_i_1_n_0\
    );
\tmr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => tmr0_carry_n_6,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[2]_i_1_n_0\
    );
\tmr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => tmr0_carry_n_5,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[3]_i_1_n_0\
    );
\tmr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => tmr0_carry_n_4,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[4]_i_1_n_0\
    );
\tmr[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__0_n_7\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[5]_i_1_n_0\
    );
\tmr[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__0_n_6\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[6]_i_1_n_0\
    );
\tmr[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__0_n_5\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[7]_i_1_n_0\
    );
\tmr[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__0_n_4\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[8]_i_1_n_0\
    );
\tmr[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020202000200020"
    )
        port map (
      I0 => \tmr0_carry__1_n_7\,
      I1 => \tmr_reg_n_0_[29]\,
      I2 => \^fsm_sequential_state_reg[0]_0\,
      I3 => \tmr_reg_n_0_[28]\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \FSM_sequential_state[0]_i_3_n_0\,
      O => \tmr[9]_i_1_n_0\
    );
\tmr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[0]_i_1_n_0\,
      Q => \tmr_reg_n_0_[0]\,
      R => rst
    );
\tmr_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[10]_i_1_n_0\,
      Q => \tmr_reg_n_0_[10]\,
      R => rst
    );
\tmr_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[11]_i_1_n_0\,
      Q => \tmr_reg_n_0_[11]\,
      R => rst
    );
\tmr_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[12]_i_1_n_0\,
      Q => \tmr_reg_n_0_[12]\,
      R => rst
    );
\tmr_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[13]_i_1_n_0\,
      Q => \tmr_reg_n_0_[13]\,
      R => rst
    );
\tmr_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[14]_i_1_n_0\,
      Q => \tmr_reg_n_0_[14]\,
      R => rst
    );
\tmr_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[15]_i_1_n_0\,
      Q => \tmr_reg_n_0_[15]\,
      R => rst
    );
\tmr_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[16]_i_1_n_0\,
      Q => \tmr_reg_n_0_[16]\,
      R => rst
    );
\tmr_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[17]_i_1_n_0\,
      Q => \tmr_reg_n_0_[17]\,
      R => rst
    );
\tmr_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[18]_i_1_n_0\,
      Q => \tmr_reg_n_0_[18]\,
      R => rst
    );
\tmr_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[19]_i_1_n_0\,
      Q => \tmr_reg_n_0_[19]\,
      R => rst
    );
\tmr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[1]_i_1_n_0\,
      Q => \tmr_reg_n_0_[1]\,
      R => rst
    );
\tmr_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[20]_i_1_n_0\,
      Q => \tmr_reg_n_0_[20]\,
      R => rst
    );
\tmr_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[21]_i_1_n_0\,
      Q => \tmr_reg_n_0_[21]\,
      R => rst
    );
\tmr_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[22]_i_1_n_0\,
      Q => \tmr_reg_n_0_[22]\,
      R => rst
    );
\tmr_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[23]_i_1_n_0\,
      Q => \tmr_reg_n_0_[23]\,
      R => rst
    );
\tmr_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[24]_i_1_n_0\,
      Q => \tmr_reg_n_0_[24]\,
      R => rst
    );
\tmr_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[25]_i_1_n_0\,
      Q => \tmr_reg_n_0_[25]\,
      R => rst
    );
\tmr_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[26]_i_1_n_0\,
      Q => \tmr_reg_n_0_[26]\,
      R => rst
    );
\tmr_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[27]_i_1_n_0\,
      Q => \tmr_reg_n_0_[27]\,
      R => rst
    );
\tmr_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[28]_i_1_n_0\,
      Q => \tmr_reg_n_0_[28]\,
      R => rst
    );
\tmr_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[29]_i_1_n_0\,
      Q => \tmr_reg_n_0_[29]\,
      R => rst
    );
\tmr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[2]_i_1_n_0\,
      Q => \tmr_reg_n_0_[2]\,
      R => rst
    );
\tmr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[3]_i_1_n_0\,
      Q => \tmr_reg_n_0_[3]\,
      R => rst
    );
\tmr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[4]_i_1_n_0\,
      Q => \tmr_reg_n_0_[4]\,
      R => rst
    );
\tmr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[5]_i_1_n_0\,
      Q => \tmr_reg_n_0_[5]\,
      R => rst
    );
\tmr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[6]_i_1_n_0\,
      Q => \tmr_reg_n_0_[6]\,
      R => rst
    );
\tmr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[7]_i_1_n_0\,
      Q => \tmr_reg_n_0_[7]\,
      R => rst
    );
\tmr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[8]_i_1_n_0\,
      Q => \tmr_reg_n_0_[8]\,
      R => rst
    );
\tmr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \tmr[9]_i_1_n_0\,
      Q => \tmr_reg_n_0_[9]\,
      R => rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    rain_n : in STD_LOGIC;
    ain1 : out STD_LOGIC;
    ain2 : out STD_LOGIC;
    pwma : out STD_LOGIC;
    state_out : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "basys_RTL_ver_fsm_cover_0_0,fsm_cover,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "fsm_cover,Vivado 2022.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \^state_out\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute X_INTERFACE_PARAMETER of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
begin
  pwma <= \^state_out\(0);
  state_out(1 downto 0) <= \^state_out\(1 downto 0);
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fsm_cover
     port map (
      \FSM_sequential_state_reg[0]_0\ => \^state_out\(0),
      \FSM_sequential_state_reg[1]_0\ => \^state_out\(1),
      ain1 => ain1,
      ain2 => ain2,
      clk => clk,
      rain_n => rain_n,
      rst => rst
    );
end STRUCTURE;

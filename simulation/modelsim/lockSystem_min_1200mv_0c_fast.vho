-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "12/22/2026 12:11:12"

-- 
-- Device: Altera EP4CE6E22C8 Package TQFP144
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	lockSystem IS
    PORT (
	clk : IN std_logic;
	rst_n : IN std_logic;
	key : IN std_logic_vector(3 DOWNTO 0);
	door : IN std_logic;
	led : BUFFER std_logic_vector(3 DOWNTO 0);
	seg : BUFFER std_logic_vector(7 DOWNTO 0);
	dig : BUFFER std_logic_vector(3 DOWNTO 0);
	buzzer : BUFFER std_logic
	);
END lockSystem;

-- Design Ports Information
-- led[0]	=>  Location: PIN_1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led[1]	=>  Location: PIN_10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led[2]	=>  Location: PIN_3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led[3]	=>  Location: PIN_132,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[0]	=>  Location: PIN_138,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[1]	=>  Location: PIN_142,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[2]	=>  Location: PIN_141,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[3]	=>  Location: PIN_7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[4]	=>  Location: PIN_144,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[5]	=>  Location: PIN_136,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[6]	=>  Location: PIN_137,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[7]	=>  Location: PIN_53,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[0]	=>  Location: PIN_11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[1]	=>  Location: PIN_135,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[2]	=>  Location: PIN_133,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[3]	=>  Location: PIN_127,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buzzer	=>  Location: PIN_143,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst_n	=>  Location: PIN_90,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- door	=>  Location: PIN_91,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key[0]	=>  Location: PIN_2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key[3]	=>  Location: PIN_126,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key[1]	=>  Location: PIN_129,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key[2]	=>  Location: PIN_128,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF lockSystem IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst_n : std_logic;
SIGNAL ww_key : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_door : std_logic;
SIGNAL ww_led : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_seg : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_dig : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_buzzer : std_logic;
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \led[0]~output_o\ : std_logic;
SIGNAL \led[1]~output_o\ : std_logic;
SIGNAL \led[2]~output_o\ : std_logic;
SIGNAL \led[3]~output_o\ : std_logic;
SIGNAL \seg[0]~output_o\ : std_logic;
SIGNAL \seg[1]~output_o\ : std_logic;
SIGNAL \seg[2]~output_o\ : std_logic;
SIGNAL \seg[3]~output_o\ : std_logic;
SIGNAL \seg[4]~output_o\ : std_logic;
SIGNAL \seg[5]~output_o\ : std_logic;
SIGNAL \seg[6]~output_o\ : std_logic;
SIGNAL \seg[7]~output_o\ : std_logic;
SIGNAL \dig[0]~output_o\ : std_logic;
SIGNAL \dig[1]~output_o\ : std_logic;
SIGNAL \dig[2]~output_o\ : std_logic;
SIGNAL \dig[3]~output_o\ : std_logic;
SIGNAL \buzzer~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \u_fsm|timer[0]~9_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[0]~5_combout\ : std_logic;
SIGNAL \rst_n~input_o\ : std_logic;
SIGNAL \r1~feeder_combout\ : std_logic;
SIGNAL \r1~q\ : std_logic;
SIGNAL \rst~feeder_combout\ : std_logic;
SIGNAL \rst~q\ : std_logic;
SIGNAL \key[3]~input_o\ : std_logic;
SIGNAL \g_keys:3:u_kf|s1~feeder_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|s1~q\ : std_logic;
SIGNAL \g_keys:3:u_kf|s2~feeder_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|s2~q\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[0]~11_combout\ : std_logic;
SIGNAL \u_clk|c_ms[0]~16_combout\ : std_logic;
SIGNAL \u_clk|c_s[7]~10_combout\ : std_logic;
SIGNAL \u_clk|c_ms[0]~17\ : std_logic;
SIGNAL \u_clk|c_ms[1]~18_combout\ : std_logic;
SIGNAL \u_clk|c_ms[1]~19\ : std_logic;
SIGNAL \u_clk|c_ms[2]~20_combout\ : std_logic;
SIGNAL \u_clk|c_ms[2]~21\ : std_logic;
SIGNAL \u_clk|c_ms[3]~22_combout\ : std_logic;
SIGNAL \u_clk|c_ms[3]~23\ : std_logic;
SIGNAL \u_clk|c_ms[4]~24_combout\ : std_logic;
SIGNAL \u_clk|c_ms[4]~25\ : std_logic;
SIGNAL \u_clk|c_ms[5]~26_combout\ : std_logic;
SIGNAL \u_clk|c_ms[5]~27\ : std_logic;
SIGNAL \u_clk|c_ms[6]~28_combout\ : std_logic;
SIGNAL \u_clk|c_ms[6]~29\ : std_logic;
SIGNAL \u_clk|c_ms[7]~30_combout\ : std_logic;
SIGNAL \u_clk|c_ms[7]~31\ : std_logic;
SIGNAL \u_clk|c_ms[8]~32_combout\ : std_logic;
SIGNAL \u_clk|c_ms[8]~33\ : std_logic;
SIGNAL \u_clk|c_ms[9]~34_combout\ : std_logic;
SIGNAL \u_clk|c_ms[9]~35\ : std_logic;
SIGNAL \u_clk|c_ms[10]~36_combout\ : std_logic;
SIGNAL \u_clk|c_ms[10]~37\ : std_logic;
SIGNAL \u_clk|c_ms[11]~38_combout\ : std_logic;
SIGNAL \u_clk|Equal0~2_combout\ : std_logic;
SIGNAL \u_clk|Equal0~1_combout\ : std_logic;
SIGNAL \u_clk|c_ms[11]~39\ : std_logic;
SIGNAL \u_clk|c_ms[12]~40_combout\ : std_logic;
SIGNAL \u_clk|c_ms[12]~41\ : std_logic;
SIGNAL \u_clk|c_ms[13]~42_combout\ : std_logic;
SIGNAL \u_clk|c_ms[13]~43\ : std_logic;
SIGNAL \u_clk|c_ms[14]~44_combout\ : std_logic;
SIGNAL \u_clk|c_ms[14]~45\ : std_logic;
SIGNAL \u_clk|c_ms[15]~46_combout\ : std_logic;
SIGNAL \u_clk|Equal0~3_combout\ : std_logic;
SIGNAL \u_clk|Equal0~0_combout\ : std_logic;
SIGNAL \u_clk|Equal0~4_combout\ : std_logic;
SIGNAL \u_clk|t_ms~0_combout\ : std_logic;
SIGNAL \u_clk|t_ms~q\ : std_logic;
SIGNAL \u_buz|scnt[5]~11_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[0]~6\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[1]~7_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[1]~8\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[2]~9_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[2]~10\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[3]~12_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[3]~13\ : std_logic;
SIGNAL \g_keys:3:u_kf|cnt[4]~14_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|Equal0~0_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|Equal0~1_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|stable~0_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|stable~q\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[0]~5_combout\ : std_logic;
SIGNAL \key[0]~input_o\ : std_logic;
SIGNAL \g_keys:0:u_kf|s1~feeder_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|s1~q\ : std_logic;
SIGNAL \g_keys:0:u_kf|s2~feeder_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|s2~q\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[3]~11_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[0]~6\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[1]~7_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[1]~8\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[2]~9_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[2]~10\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[3]~12_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[3]~13\ : std_logic;
SIGNAL \g_keys:0:u_kf|cnt[4]~14_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|Equal0~0_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|Equal0~1_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|stable~0_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|stable~q\ : std_logic;
SIGNAL \door~input_o\ : std_logic;
SIGNAL \u_door|s1~feeder_combout\ : std_logic;
SIGNAL \u_door|s1~q\ : std_logic;
SIGNAL \u_door|s2~feeder_combout\ : std_logic;
SIGNAL \u_door|s2~q\ : std_logic;
SIGNAL \u_door|cnt[0]~5_combout\ : std_logic;
SIGNAL \u_door|cnt[4]~11_combout\ : std_logic;
SIGNAL \u_door|cnt[0]~6\ : std_logic;
SIGNAL \u_door|cnt[1]~7_combout\ : std_logic;
SIGNAL \u_door|cnt[1]~8\ : std_logic;
SIGNAL \u_door|cnt[2]~9_combout\ : std_logic;
SIGNAL \u_door|cnt[2]~10\ : std_logic;
SIGNAL \u_door|cnt[3]~12_combout\ : std_logic;
SIGNAL \u_door|cnt[3]~13\ : std_logic;
SIGNAL \u_door|cnt[4]~14_combout\ : std_logic;
SIGNAL \u_door|Equal0~0_combout\ : std_logic;
SIGNAL \u_door|Equal0~1_combout\ : std_logic;
SIGNAL \u_door|stable~0_combout\ : std_logic;
SIGNAL \u_door|stable~q\ : std_logic;
SIGNAL \u_fsm|Selector35~0_combout\ : std_logic;
SIGNAL \u_fsm|timer[0]~10\ : std_logic;
SIGNAL \u_fsm|timer[1]~20_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|pulse_i~0_combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|pulse_i~feeder_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \g_keys:0:u_kf|pulse_i~q\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[0]~5_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[1]~8\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[2]~9_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[2]~10\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[3]~12_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[3]~13\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[4]~14_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|Equal0~1_combout\ : std_logic;
SIGNAL \key[1]~input_o\ : std_logic;
SIGNAL \g_keys:1:u_kf|s1~feeder_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|s1~q\ : std_logic;
SIGNAL \g_keys:1:u_kf|s2~feeder_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|s2~q\ : std_logic;
SIGNAL \g_keys:1:u_kf|stable~0_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|stable~q\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[0]~11_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[0]~6\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt[1]~7_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|Equal0~0_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|pulse_i~0_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|pulse_i~feeder_combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|pulse_i~q\ : std_logic;
SIGNAL \g_keys:3:u_kf|pulse_i~0_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|pulse_i~feeder_combout\ : std_logic;
SIGNAL \g_keys:3:u_kf|pulse_i~q\ : std_logic;
SIGNAL \key[2]~input_o\ : std_logic;
SIGNAL \g_keys:2:u_kf|s1~feeder_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|s1~q\ : std_logic;
SIGNAL \g_keys:2:u_kf|s2~feeder_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|s2~q\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[0]~5_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[2]~11_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[0]~6\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[1]~7_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[1]~8\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[2]~9_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[2]~10\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[3]~12_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|Equal0~0_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[3]~13\ : std_logic;
SIGNAL \g_keys:2:u_kf|cnt[4]~14_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|Equal0~1_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|stable~0_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|stable~q\ : std_logic;
SIGNAL \g_keys:2:u_kf|pulse_i~0_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|pulse_i~feeder_combout\ : std_logic;
SIGNAL \g_keys:2:u_kf|pulse_i~q\ : std_logic;
SIGNAL \u_fsm|any_key~combout\ : std_logic;
SIGNAL \u_fsm|timer[2]~23\ : std_logic;
SIGNAL \u_fsm|timer[3]~24_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~25\ : std_logic;
SIGNAL \u_fsm|timer[4]~26_combout\ : std_logic;
SIGNAL \u_fsm|timer[4]~27\ : std_logic;
SIGNAL \u_fsm|timer[5]~28_combout\ : std_logic;
SIGNAL \u_fsm|timer[5]~29\ : std_logic;
SIGNAL \u_fsm|timer[6]~30_combout\ : std_logic;
SIGNAL \u_fsm|Equal1~0_combout\ : std_logic;
SIGNAL \u_fsm|timer[6]~31\ : std_logic;
SIGNAL \u_fsm|timer[7]~32_combout\ : std_logic;
SIGNAL \u_fsm|Equal1~1_combout\ : std_logic;
SIGNAL \u_clk|c_s[0]~11_combout\ : std_logic;
SIGNAL \u_clk|c_s[7]~19_combout\ : std_logic;
SIGNAL \u_clk|c_s[0]~12\ : std_logic;
SIGNAL \u_clk|c_s[1]~13_combout\ : std_logic;
SIGNAL \u_clk|c_s[1]~14\ : std_logic;
SIGNAL \u_clk|c_s[2]~15_combout\ : std_logic;
SIGNAL \u_clk|c_s[2]~16\ : std_logic;
SIGNAL \u_clk|c_s[3]~17_combout\ : std_logic;
SIGNAL \u_clk|Equal1~0_combout\ : std_logic;
SIGNAL \u_clk|c_s[3]~18\ : std_logic;
SIGNAL \u_clk|c_s[4]~20_combout\ : std_logic;
SIGNAL \u_clk|c_s[4]~21\ : std_logic;
SIGNAL \u_clk|c_s[5]~22_combout\ : std_logic;
SIGNAL \u_clk|c_s[5]~23\ : std_logic;
SIGNAL \u_clk|c_s[6]~24_combout\ : std_logic;
SIGNAL \u_clk|c_s[6]~25\ : std_logic;
SIGNAL \u_clk|c_s[7]~26_combout\ : std_logic;
SIGNAL \u_clk|c_s[7]~27\ : std_logic;
SIGNAL \u_clk|c_s[8]~28_combout\ : std_logic;
SIGNAL \u_clk|c_s[8]~29\ : std_logic;
SIGNAL \u_clk|c_s[9]~30_combout\ : std_logic;
SIGNAL \u_clk|Equal1~1_combout\ : std_logic;
SIGNAL \u_clk|Equal1~2_combout\ : std_logic;
SIGNAL \u_clk|t_s~0_combout\ : std_logic;
SIGNAL \u_clk|t_s~q\ : std_logic;
SIGNAL \u_fsm|state~25_combout\ : std_logic;
SIGNAL \u_fsm|state~23_combout\ : std_logic;
SIGNAL \u_fsm|hold[0]~12_combout\ : std_logic;
SIGNAL \u_fsm|hold[4]~23\ : std_logic;
SIGNAL \u_fsm|hold[5]~24_combout\ : std_logic;
SIGNAL \u_fsm|process_1~0_combout\ : std_logic;
SIGNAL \u_fsm|hold[5]~15_combout\ : std_logic;
SIGNAL \u_fsm|hold[5]~25\ : std_logic;
SIGNAL \u_fsm|hold[6]~26_combout\ : std_logic;
SIGNAL \u_fsm|hold[6]~27\ : std_logic;
SIGNAL \u_fsm|hold[7]~28_combout\ : std_logic;
SIGNAL \u_fsm|hold[7]~29\ : std_logic;
SIGNAL \u_fsm|hold[8]~30_combout\ : std_logic;
SIGNAL \u_fsm|hold[8]~31\ : std_logic;
SIGNAL \u_fsm|hold[9]~32_combout\ : std_logic;
SIGNAL \u_fsm|hold[9]~33\ : std_logic;
SIGNAL \u_fsm|hold[10]~34_combout\ : std_logic;
SIGNAL \u_fsm|hold[10]~35\ : std_logic;
SIGNAL \u_fsm|hold[11]~36_combout\ : std_logic;
SIGNAL \u_fsm|Equal3~2_combout\ : std_logic;
SIGNAL \u_fsm|Equal3~0_combout\ : std_logic;
SIGNAL \u_fsm|state~28_combout\ : std_logic;
SIGNAL \u_fsm|hold[5]~14_combout\ : std_logic;
SIGNAL \u_fsm|hold[0]~13\ : std_logic;
SIGNAL \u_fsm|hold[1]~16_combout\ : std_logic;
SIGNAL \u_fsm|hold[1]~17\ : std_logic;
SIGNAL \u_fsm|hold[2]~18_combout\ : std_logic;
SIGNAL \u_fsm|hold[2]~19\ : std_logic;
SIGNAL \u_fsm|hold[3]~20_combout\ : std_logic;
SIGNAL \u_fsm|hold[3]~21\ : std_logic;
SIGNAL \u_fsm|hold[4]~22_combout\ : std_logic;
SIGNAL \u_fsm|Equal3~1_combout\ : std_logic;
SIGNAL \u_fsm|Equal3~3_combout\ : std_logic;
SIGNAL \u_fsm|state~52_combout\ : std_logic;
SIGNAL \u_fsm|Selector19~2_combout\ : std_logic;
SIGNAL \u_fsm|state~27_combout\ : std_logic;
SIGNAL \u_fsm|state~39_combout\ : std_logic;
SIGNAL \u_fsm|state.S_NEW1~q\ : std_logic;
SIGNAL \u_fsm|count[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|count[1]~1_combout\ : std_logic;
SIGNAL \u_fsm|state~26_combout\ : std_logic;
SIGNAL \u_fsm|state.S_NEWCHK~q\ : std_logic;
SIGNAL \u_fsm|timer~8_combout\ : std_logic;
SIGNAL \u_fsm|count~2_combout\ : std_logic;
SIGNAL \u_fsm|count[1]~3_combout\ : std_logic;
SIGNAL \u_fsm|code[1]~1_combout\ : std_logic;
SIGNAL \u_fsm|entered[2][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[1][1]~4_combout\ : std_logic;
SIGNAL \u_fsm|entered[2][1]~5_combout\ : std_logic;
SIGNAL \u_fsm|entered[2][1]~q\ : std_logic;
SIGNAL \u_fsm|new_pw[2][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[3][1]~1_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[2][1]~2_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[2][1]~q\ : std_logic;
SIGNAL \u_fsm|code[0]~0_combout\ : std_logic;
SIGNAL \u_fsm|entered[2][0]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[2][0]~q\ : std_logic;
SIGNAL \u_fsm|new_pw[2][0]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[2][0]~q\ : std_logic;
SIGNAL \u_fsm|Equal8~1_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[0][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[0][1]~4_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[0][1]~q\ : std_logic;
SIGNAL \u_fsm|new_pw[0][0]~q\ : std_logic;
SIGNAL \u_fsm|entered[0][0]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[0][1]~7_combout\ : std_logic;
SIGNAL \u_fsm|entered[0][1]~8_combout\ : std_logic;
SIGNAL \u_fsm|entered[0][1]~10_combout\ : std_logic;
SIGNAL \u_fsm|entered[0][0]~q\ : std_logic;
SIGNAL \u_fsm|entered[0][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[0][1]~q\ : std_logic;
SIGNAL \u_fsm|Equal8~3_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[3][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|LessThan5~1_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[3][1]~0_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[3][1]~q\ : std_logic;
SIGNAL \u_fsm|new_pw[3][0]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[3][0]~q\ : std_logic;
SIGNAL \u_fsm|entered[3][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[3][1]~9_combout\ : std_logic;
SIGNAL \u_fsm|entered[3][1]~q\ : std_logic;
SIGNAL \u_fsm|entered[3][0]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[3][0]~q\ : std_logic;
SIGNAL \u_fsm|Equal8~0_combout\ : std_logic;
SIGNAL \u_fsm|entered[1][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[1][1]~6_combout\ : std_logic;
SIGNAL \u_fsm|entered[1][1]~q\ : std_logic;
SIGNAL \u_fsm|entered[1][0]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|entered[1][0]~q\ : std_logic;
SIGNAL \u_fsm|new_pw[1][0]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[1][1]~3_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[1][0]~q\ : std_logic;
SIGNAL \u_fsm|new_pw[1][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|new_pw[1][1]~q\ : std_logic;
SIGNAL \u_fsm|Equal8~2_combout\ : std_logic;
SIGNAL \u_fsm|Equal8~4_combout\ : std_logic;
SIGNAL \u_fsm|pw[0][1]~0_combout\ : std_logic;
SIGNAL \u_fsm|state.S_SAVED~feeder_combout\ : std_logic;
SIGNAL \u_fsm|Selector19~5_combout\ : std_logic;
SIGNAL \u_fsm|state~30_combout\ : std_logic;
SIGNAL \u_fsm|state~29_combout\ : std_logic;
SIGNAL \u_fsm|state~44_combout\ : std_logic;
SIGNAL \u_fsm|state~32_combout\ : std_logic;
SIGNAL \u_fsm|state~33_combout\ : std_logic;
SIGNAL \u_fsm|state~34_combout\ : std_logic;
SIGNAL \u_fsm|state~35_combout\ : std_logic;
SIGNAL \u_fsm|state~42_combout\ : std_logic;
SIGNAL \u_fsm|state~43_combout\ : std_logic;
SIGNAL \u_fsm|state~45_combout\ : std_logic;
SIGNAL \u_fsm|state~46_combout\ : std_logic;
SIGNAL \u_fsm|state.S_SAVED~q\ : std_logic;
SIGNAL \u_fsm|state~41_combout\ : std_logic;
SIGNAL \u_fsm|state.S_CHGERR~q\ : std_logic;
SIGNAL \u_fsm|pw[0][1]~feeder_combout\ : std_logic;
SIGNAL \u_fsm|pw[0][1]~q\ : std_logic;
SIGNAL \u_fsm|pw[0][0]~q\ : std_logic;
SIGNAL \u_fsm|Equal2~3_combout\ : std_logic;
SIGNAL \u_fsm|pw[1][1]~4_combout\ : std_logic;
SIGNAL \u_fsm|pw[1][1]~q\ : std_logic;
SIGNAL \u_fsm|pw[1][0]~q\ : std_logic;
SIGNAL \u_fsm|Equal2~2_combout\ : std_logic;
SIGNAL \u_fsm|pw[2][1]~q\ : std_logic;
SIGNAL \u_fsm|pw[2][0]~3_combout\ : std_logic;
SIGNAL \u_fsm|pw[2][0]~q\ : std_logic;
SIGNAL \u_fsm|Equal2~1_combout\ : std_logic;
SIGNAL \u_fsm|pw[3][0]~1_combout\ : std_logic;
SIGNAL \u_fsm|pw[3][0]~q\ : std_logic;
SIGNAL \u_fsm|pw[3][1]~2_combout\ : std_logic;
SIGNAL \u_fsm|pw[3][1]~q\ : std_logic;
SIGNAL \u_fsm|Equal2~0_combout\ : std_logic;
SIGNAL \u_fsm|Equal2~4_combout\ : std_logic;
SIGNAL \u_fsm|Selector23~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector24~0_combout\ : std_logic;
SIGNAL \u_fsm|state.S_ERROR~q\ : std_logic;
SIGNAL \u_fsm|Selector40~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector8~0_combout\ : std_logic;
SIGNAL \u_fsm|count[1]~4_combout\ : std_logic;
SIGNAL \u_fsm|count~5_combout\ : std_logic;
SIGNAL \u_fsm|Selector8~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector8~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector8~3_combout\ : std_logic;
SIGNAL \u_fsm|Selector8~4_combout\ : std_logic;
SIGNAL \u_fsm|Equal0~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector27~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector27~1_combout\ : std_logic;
SIGNAL \u_fsm|state.S_NEW2~q\ : std_logic;
SIGNAL \u_fsm|WideOr16~0_combout\ : std_logic;
SIGNAL \u_fsm|state~24_combout\ : std_logic;
SIGNAL \u_fsm|Selector23~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector23~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector23~3_combout\ : std_logic;
SIGNAL \u_fsm|Selector23~4_combout\ : std_logic;
SIGNAL \u_fsm|Selector23~5_combout\ : std_logic;
SIGNAL \u_fsm|state.S_UNLOCKED~q\ : std_logic;
SIGNAL \u_fsm|Selector19~3_combout\ : std_logic;
SIGNAL \u_fsm|attempts[0]~0_combout\ : std_logic;
SIGNAL \u_fsm|attempts[1]~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector25~2_combout\ : std_logic;
SIGNAL \u_fsm|attempts[1]~2_combout\ : std_logic;
SIGNAL \u_fsm|attempts[0]~3_combout\ : std_logic;
SIGNAL \u_fsm|attempts[1]~4_combout\ : std_logic;
SIGNAL \u_fsm|state~48_combout\ : std_logic;
SIGNAL \u_fsm|state~49_combout\ : std_logic;
SIGNAL \u_fsm|state~47_combout\ : std_logic;
SIGNAL \u_fsm|state~50_combout\ : std_logic;
SIGNAL \u_fsm|state.S_LOCKED~q\ : std_logic;
SIGNAL \u_fsm|timer[3]~12_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~13_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~17_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~18_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~19_combout\ : std_logic;
SIGNAL \u_fsm|timer[1]~21\ : std_logic;
SIGNAL \u_fsm|timer[2]~22_combout\ : std_logic;
SIGNAL \u_fsm|Equal4~0_combout\ : std_logic;
SIGNAL \u_fsm|Equal4~1_combout\ : std_logic;
SIGNAL \u_fsm|state~31_combout\ : std_logic;
SIGNAL \u_fsm|state~36_combout\ : std_logic;
SIGNAL \u_fsm|state~37_combout\ : std_logic;
SIGNAL \u_fsm|state~38_combout\ : std_logic;
SIGNAL \u_fsm|state~51_combout\ : std_logic;
SIGNAL \u_fsm|state.S_ENTERING~q\ : std_logic;
SIGNAL \u_fsm|state~40_combout\ : std_logic;
SIGNAL \u_fsm|state.S_CHECK~q\ : std_logic;
SIGNAL \u_fsm|Selector34~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector35~1_combout\ : std_logic;
SIGNAL \u_fsm|opened~q\ : std_logic;
SIGNAL \u_fsm|timer[3]~15_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~14_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~11_combout\ : std_logic;
SIGNAL \u_fsm|timer[3]~16_combout\ : std_logic;
SIGNAL \u_fsm|Selector34~3_combout\ : std_logic;
SIGNAL \u_fsm|Selector33~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector34~4_combout\ : std_logic;
SIGNAL \u_fsm|Add5~1_cout\ : std_logic;
SIGNAL \u_fsm|Add5~3\ : std_logic;
SIGNAL \u_fsm|Add5~5\ : std_logic;
SIGNAL \u_fsm|Add5~7\ : std_logic;
SIGNAL \u_fsm|Add5~8_combout\ : std_logic;
SIGNAL \u_fsm|Add5~6_combout\ : std_logic;
SIGNAL \u_fsm|Equal7~1_combout\ : std_logic;
SIGNAL \u_fsm|LessThan2~1_combout\ : std_logic;
SIGNAL \u_fsm|Add5~9\ : std_logic;
SIGNAL \u_fsm|Add5~11\ : std_logic;
SIGNAL \u_fsm|Add5~13\ : std_logic;
SIGNAL \u_fsm|Add5~14_combout\ : std_logic;
SIGNAL \u_fsm|Add5~12_combout\ : std_logic;
SIGNAL \u_fsm|Add5~10_combout\ : std_logic;
SIGNAL \u_fsm|Equal7~2_combout\ : std_logic;
SIGNAL \u_fsm|Equal7~3_combout\ : std_logic;
SIGNAL \u_fsm|Add5~2_combout\ : std_logic;
SIGNAL \u_fsm|Add5~4_combout\ : std_logic;
SIGNAL \u_fsm|Equal7~0_combout\ : std_logic;
SIGNAL \u_fsm|Equal7~4_combout\ : std_logic;
SIGNAL \u_fsm|Selector25~4_combout\ : std_logic;
SIGNAL \u_fsm|Selector25~3_combout\ : std_logic;
SIGNAL \u_fsm|state.S_LOCKOUT~q\ : std_logic;
SIGNAL \u_fsm|leds[0]~2_combout\ : std_logic;
SIGNAL \u_fsm|leds[1]~3_combout\ : std_logic;
SIGNAL \u_fsm|leds[2]~4_combout\ : std_logic;
SIGNAL \u_fsm|leds[3]~5_combout\ : std_logic;
SIGNAL \u_fsm|leds[3]~6_combout\ : std_logic;
SIGNAL \u_fsm|LessThan5~0_combout\ : std_logic;
SIGNAL \u_fsm|LessThan2~0_combout\ : std_logic;
SIGNAL \u_fsm|LessThan2~3_combout\ : std_logic;
SIGNAL \u_fsm|LessThan2~2_combout\ : std_logic;
SIGNAL \u_fsm|Add7~1_cout\ : std_logic;
SIGNAL \u_fsm|Add7~3\ : std_logic;
SIGNAL \u_fsm|Add7~5\ : std_logic;
SIGNAL \u_fsm|Add7~7\ : std_logic;
SIGNAL \u_fsm|Add7~9\ : std_logic;
SIGNAL \u_fsm|Add7~11\ : std_logic;
SIGNAL \u_fsm|Add7~13\ : std_logic;
SIGNAL \u_fsm|Add7~14_combout\ : std_logic;
SIGNAL \u_fsm|Add7~12_combout\ : std_logic;
SIGNAL \u_fsm|Add7~10_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \u_fsm|Selector48~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector48~3_combout\ : std_logic;
SIGNAL \u_seg|idx[0]~0_combout\ : std_logic;
SIGNAL \u_seg|idx[1]~1_combout\ : std_logic;
SIGNAL \u_fsm|LessThan4~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector43~0_combout\ : std_logic;
SIGNAL \u_fsm|LessThan3~0_combout\ : std_logic;
SIGNAL \u_fsm|process_1~2_combout\ : std_logic;
SIGNAL \u_fsm|process_1~1_combout\ : std_logic;
SIGNAL \u_fsm|process_1~3_combout\ : std_logic;
SIGNAL \u_fsm|intrusion~0_combout\ : std_logic;
SIGNAL \u_fsm|intrusion~q\ : std_logic;
SIGNAL \u_fsm|Selector38~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector38~3_combout\ : std_logic;
SIGNAL \u_seg|Mux0~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector54~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector54~1_combout\ : std_logic;
SIGNAL \u_fsm|Add7~8_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~61_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~60_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66_combout\ : std_logic;
SIGNAL \u_fsm|Add7~6_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~68_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74_combout\ : std_logic;
SIGNAL \u_fsm|Add7~4_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~75_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~76_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85_combout\ : std_logic;
SIGNAL \u_fsm|Add7~2_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~78_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~77_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~6_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~79_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~89_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~90_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~80_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~81_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~91_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~9_cout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~11_cout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~13_cout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ : std_logic;
SIGNAL \u_fsm|Selector53~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector55~3_combout\ : std_logic;
SIGNAL \u_fsm|Selector53~1_combout\ : std_logic;
SIGNAL \u_seg|Mux0~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector47~3_combout\ : std_logic;
SIGNAL \u_fsm|WideOr12~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector57~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector57~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector47~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector47~4_combout\ : std_logic;
SIGNAL \u_fsm|Selector39~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector42~0_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~37_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~36_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~42_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~43_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~44_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~64_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~48_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~49_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~62_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~50_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~54_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~55_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~63_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~56_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~57_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~67_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~59_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~58_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~60_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~61_combout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ : std_logic;
SIGNAL \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ : std_logic;
SIGNAL \u_fsm|Selector52~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector52~1_combout\ : std_logic;
SIGNAL \u_seg|Mux4~0_combout\ : std_logic;
SIGNAL \u_seg|Mux4~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector51~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector46~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector39~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector41~0_combout\ : std_logic;
SIGNAL \u_seg|Mux3~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector55~0_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector56~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector56~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector49~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector51~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector51~1_combout\ : std_logic;
SIGNAL \u_seg|Mux3~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector49~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector49~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector39~2_combout\ : std_logic;
SIGNAL \u_fsm|WideOr16~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector44~0_combout\ : std_logic;
SIGNAL \u_seg|Mux1~0_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~4_combout\ : std_logic;
SIGNAL \u_fsm|Selector54~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector54~3_combout\ : std_logic;
SIGNAL \u_seg|Mux1~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector45~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector40~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector50~3_combout\ : std_logic;
SIGNAL \u_fsm|Selector50~2_combout\ : std_logic;
SIGNAL \u_seg|Mux2~0_combout\ : std_logic;
SIGNAL \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector55~1_combout\ : std_logic;
SIGNAL \u_fsm|Selector55~2_combout\ : std_logic;
SIGNAL \u_fsm|Selector55~4_combout\ : std_logic;
SIGNAL \u_seg|Mux2~1_combout\ : std_logic;
SIGNAL \u_seg|Mux11~0_combout\ : std_logic;
SIGNAL \u_seg|Mux11~1_combout\ : std_logic;
SIGNAL \u_seg|Mux10~0_combout\ : std_logic;
SIGNAL \u_seg|Mux10~1_combout\ : std_logic;
SIGNAL \u_seg|Mux10~2_combout\ : std_logic;
SIGNAL \u_seg|Mux9~0_combout\ : std_logic;
SIGNAL \u_seg|Mux9~1_combout\ : std_logic;
SIGNAL \u_seg|Mux8~1_combout\ : std_logic;
SIGNAL \u_seg|Mux8~0_combout\ : std_logic;
SIGNAL \u_seg|Mux8~2_combout\ : std_logic;
SIGNAL \u_seg|Mux7~0_combout\ : std_logic;
SIGNAL \u_seg|Mux7~1_combout\ : std_logic;
SIGNAL \u_seg|Mux7~2_combout\ : std_logic;
SIGNAL \u_seg|Mux6~0_combout\ : std_logic;
SIGNAL \u_seg|Mux6~1_combout\ : std_logic;
SIGNAL \u_seg|Mux5~1_combout\ : std_logic;
SIGNAL \u_seg|Mux5~0_combout\ : std_logic;
SIGNAL \u_seg|Mux5~2_combout\ : std_logic;
SIGNAL \u_seg|Decoder0~0_combout\ : std_logic;
SIGNAL \u_seg|Decoder0~1_combout\ : std_logic;
SIGNAL \u_seg|Decoder0~2_combout\ : std_logic;
SIGNAL \u_seg|Decoder0~3_combout\ : std_logic;
SIGNAL \u_buz|Add0~0_combout\ : std_logic;
SIGNAL \u_buz|Add0~1\ : std_logic;
SIGNAL \u_buz|Add0~2_combout\ : std_logic;
SIGNAL \u_buz|Add0~3\ : std_logic;
SIGNAL \u_buz|Add0~4_combout\ : std_logic;
SIGNAL \u_buz|tcnt~0_combout\ : std_logic;
SIGNAL \u_buz|Add0~5\ : std_logic;
SIGNAL \u_buz|Add0~6_combout\ : std_logic;
SIGNAL \u_buz|Add0~7\ : std_logic;
SIGNAL \u_buz|Add0~8_combout\ : std_logic;
SIGNAL \u_buz|tcnt~1_combout\ : std_logic;
SIGNAL \u_buz|Add0~9\ : std_logic;
SIGNAL \u_buz|Add0~10_combout\ : std_logic;
SIGNAL \u_buz|Add0~11\ : std_logic;
SIGNAL \u_buz|Add0~12_combout\ : std_logic;
SIGNAL \u_buz|tcnt~2_combout\ : std_logic;
SIGNAL \u_buz|Add0~13\ : std_logic;
SIGNAL \u_buz|Add0~14_combout\ : std_logic;
SIGNAL \u_buz|tcnt~3_combout\ : std_logic;
SIGNAL \u_buz|Add0~15\ : std_logic;
SIGNAL \u_buz|Add0~16_combout\ : std_logic;
SIGNAL \u_buz|Add0~17\ : std_logic;
SIGNAL \u_buz|Add0~18_combout\ : std_logic;
SIGNAL \u_buz|Add0~19\ : std_logic;
SIGNAL \u_buz|Add0~20_combout\ : std_logic;
SIGNAL \u_buz|Add0~21\ : std_logic;
SIGNAL \u_buz|Add0~22_combout\ : std_logic;
SIGNAL \u_buz|Add0~23\ : std_logic;
SIGNAL \u_buz|Add0~24_combout\ : std_logic;
SIGNAL \u_buz|tcnt~4_combout\ : std_logic;
SIGNAL \u_buz|Add0~25\ : std_logic;
SIGNAL \u_buz|Add0~26_combout\ : std_logic;
SIGNAL \u_buz|tcnt~5_combout\ : std_logic;
SIGNAL \u_buz|Equal0~3_combout\ : std_logic;
SIGNAL \u_buz|Equal0~0_combout\ : std_logic;
SIGNAL \u_buz|Equal0~1_combout\ : std_logic;
SIGNAL \u_buz|Equal0~2_combout\ : std_logic;
SIGNAL \u_buz|Equal0~4_combout\ : std_logic;
SIGNAL \u_buz|tone~0_combout\ : std_logic;
SIGNAL \u_buz|tone~q\ : std_logic;
SIGNAL \u_fsm|siren_t[0]~9_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[6]~23_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[3]~16\ : std_logic;
SIGNAL \u_fsm|siren_t[4]~17_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[4]~18\ : std_logic;
SIGNAL \u_fsm|siren_t[5]~19_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[5]~20\ : std_logic;
SIGNAL \u_fsm|siren_t[6]~21_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[6]~22\ : std_logic;
SIGNAL \u_fsm|siren_t[7]~27_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[6]~24_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[6]~25_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[6]~26_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[0]~10\ : std_logic;
SIGNAL \u_fsm|siren_t[1]~11_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[1]~12\ : std_logic;
SIGNAL \u_fsm|siren_t[2]~13_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[2]~14\ : std_logic;
SIGNAL \u_fsm|siren_t[3]~15_combout\ : std_logic;
SIGNAL \u_fsm|siren_t[6]~8_combout\ : std_logic;
SIGNAL \u_fsm|alarm~1_combout\ : std_logic;
SIGNAL \u_fsm|alarm~combout\ : std_logic;
SIGNAL \u_buz|scnt[0]~6_combout\ : std_logic;
SIGNAL \u_buz|scnt[4]~17\ : std_logic;
SIGNAL \u_buz|scnt[5]~18_combout\ : std_logic;
SIGNAL \u_buz|Equal1~0_combout\ : std_logic;
SIGNAL \u_buz|scnt[5]~10_combout\ : std_logic;
SIGNAL \u_buz|scnt[0]~7\ : std_logic;
SIGNAL \u_buz|scnt[1]~8_combout\ : std_logic;
SIGNAL \u_buz|scnt[1]~9\ : std_logic;
SIGNAL \u_buz|scnt[2]~12_combout\ : std_logic;
SIGNAL \u_buz|scnt[2]~13\ : std_logic;
SIGNAL \u_buz|scnt[3]~14_combout\ : std_logic;
SIGNAL \u_buz|scnt[3]~15\ : std_logic;
SIGNAL \u_buz|scnt[4]~16_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~8_combout\ : std_logic;
SIGNAL \u_buz|pat~26_combout\ : std_logic;
SIGNAL \u_fsm|Selector36~0_combout\ : std_logic;
SIGNAL \u_fsm|Selector36~1_combout\ : std_logic;
SIGNAL \u_fsm|ok_s~q\ : std_logic;
SIGNAL \u_fsm|Selector19~4_combout\ : std_logic;
SIGNAL \u_fsm|ck~q\ : std_logic;
SIGNAL \u_fsm|Selector37~0_combout\ : std_logic;
SIGNAL \u_fsm|er~q\ : std_logic;
SIGNAL \u_buz|pat~27_combout\ : std_logic;
SIGNAL \u_buz|pat~25_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~0_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~9_combout\ : std_logic;
SIGNAL \u_buz|pat~24_combout\ : std_logic;
SIGNAL \u_buz|pat~23_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~4_combout\ : std_logic;
SIGNAL \u_buz|pat~10_combout\ : std_logic;
SIGNAL \u_buz|pat~22_combout\ : std_logic;
SIGNAL \u_buz|pat~21_combout\ : std_logic;
SIGNAL \u_buz|pat~20_combout\ : std_logic;
SIGNAL \u_buz|pat~19_combout\ : std_logic;
SIGNAL \u_buz|pat~18_combout\ : std_logic;
SIGNAL \u_buz|pat~17_combout\ : std_logic;
SIGNAL \u_buz|pat~16_combout\ : std_logic;
SIGNAL \u_buz|pat~15_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~2_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~3_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~5_combout\ : std_logic;
SIGNAL \u_buz|pat~14_combout\ : std_logic;
SIGNAL \u_buz|pat~12_combout\ : std_logic;
SIGNAL \u_buz|pat~13_combout\ : std_logic;
SIGNAL \u_buz|pat~11_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~1_combout\ : std_logic;
SIGNAL \u_buz|pat[12]~6_combout\ : std_logic;
SIGNAL \u_buz|pat~7_combout\ : std_logic;
SIGNAL \u_buz|buzzer~combout\ : std_logic;
SIGNAL \g_keys:1:u_kf|cnt\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \g_keys:2:u_kf|cnt\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \g_keys:3:u_kf|cnt\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \u_fsm|siren_t\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_buz|pat\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \u_fsm|hold\ : std_logic_vector(11 DOWNTO 0);
SIGNAL \u_fsm|timer\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_clk|c_ms\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \u_seg|seg_i\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \g_keys:0:u_kf|cnt\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \u_clk|c_s\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \u_buz|scnt\ : std_logic_vector(5 DOWNTO 0);
SIGNAL \u_fsm|attempts\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \u_buz|tcnt\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \u_seg|dig_i\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \u_seg|idx\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \u_fsm|count\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \u_fsm|lvl\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \u_door|cnt\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \u_fsm|ALT_INV_leds[3]~6_combout\ : std_logic;
SIGNAL \u_clk|ALT_INV_t_ms~q\ : std_logic;
SIGNAL \ALT_INV_rst~q\ : std_logic;
SIGNAL \u_seg|ALT_INV_dig_i\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \u_seg|ALT_INV_seg_i\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \u_fsm|ALT_INV_leds[2]~4_combout\ : std_logic;
SIGNAL \u_fsm|ALT_INV_leds[1]~3_combout\ : std_logic;
SIGNAL \u_fsm|ALT_INV_leds[0]~2_combout\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst_n <= rst_n;
ww_key <= key;
ww_door <= door;
led <= ww_led;
seg <= ww_seg;
dig <= ww_dig;
buzzer <= ww_buzzer;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\u_fsm|ALT_INV_leds[3]~6_combout\ <= NOT \u_fsm|leds[3]~6_combout\;
\u_clk|ALT_INV_t_ms~q\ <= NOT \u_clk|t_ms~q\;
\ALT_INV_rst~q\ <= NOT \rst~q\;
\u_seg|ALT_INV_dig_i\(3) <= NOT \u_seg|dig_i\(3);
\u_seg|ALT_INV_dig_i\(2) <= NOT \u_seg|dig_i\(2);
\u_seg|ALT_INV_dig_i\(1) <= NOT \u_seg|dig_i\(1);
\u_seg|ALT_INV_dig_i\(0) <= NOT \u_seg|dig_i\(0);
\u_seg|ALT_INV_seg_i\(6) <= NOT \u_seg|seg_i\(6);
\u_seg|ALT_INV_seg_i\(5) <= NOT \u_seg|seg_i\(5);
\u_seg|ALT_INV_seg_i\(4) <= NOT \u_seg|seg_i\(4);
\u_seg|ALT_INV_seg_i\(3) <= NOT \u_seg|seg_i\(3);
\u_seg|ALT_INV_seg_i\(2) <= NOT \u_seg|seg_i\(2);
\u_seg|ALT_INV_seg_i\(1) <= NOT \u_seg|seg_i\(1);
\u_seg|ALT_INV_seg_i\(0) <= NOT \u_seg|seg_i\(0);
\u_fsm|ALT_INV_leds[2]~4_combout\ <= NOT \u_fsm|leds[2]~4_combout\;
\u_fsm|ALT_INV_leds[1]~3_combout\ <= NOT \u_fsm|leds[1]~3_combout\;
\u_fsm|ALT_INV_leds[0]~2_combout\ <= NOT \u_fsm|leds[0]~2_combout\;

-- Location: IOOBUF_X0_Y23_N2
\led[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_fsm|ALT_INV_leds[0]~2_combout\,
	devoe => ww_devoe,
	o => \led[0]~output_o\);

-- Location: IOOBUF_X0_Y18_N16
\led[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_fsm|ALT_INV_leds[1]~3_combout\,
	devoe => ww_devoe,
	o => \led[1]~output_o\);

-- Location: IOOBUF_X0_Y23_N16
\led[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_fsm|ALT_INV_leds[2]~4_combout\,
	devoe => ww_devoe,
	o => \led[2]~output_o\);

-- Location: IOOBUF_X13_Y24_N16
\led[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_fsm|ALT_INV_leds[3]~6_combout\,
	devoe => ww_devoe,
	o => \led[3]~output_o\);

-- Location: IOOBUF_X7_Y24_N9
\seg[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_seg_i\(0),
	devoe => ww_devoe,
	o => \seg[0]~output_o\);

-- Location: IOOBUF_X3_Y24_N23
\seg[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_seg_i\(1),
	devoe => ww_devoe,
	o => \seg[1]~output_o\);

-- Location: IOOBUF_X5_Y24_N9
\seg[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_seg_i\(2),
	devoe => ww_devoe,
	o => \seg[2]~output_o\);

-- Location: IOOBUF_X0_Y21_N9
\seg[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_seg_i\(3),
	devoe => ww_devoe,
	o => \seg[3]~output_o\);

-- Location: IOOBUF_X1_Y24_N9
\seg[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_seg_i\(4),
	devoe => ww_devoe,
	o => \seg[4]~output_o\);

-- Location: IOOBUF_X9_Y24_N9
\seg[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_seg_i\(5),
	devoe => ww_devoe,
	o => \seg[5]~output_o\);

-- Location: IOOBUF_X7_Y24_N2
\seg[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_seg_i\(6),
	devoe => ww_devoe,
	o => \seg[6]~output_o\);

-- Location: IOOBUF_X16_Y0_N2
\seg[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \seg[7]~output_o\);

-- Location: IOOBUF_X0_Y18_N23
\dig[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_dig_i\(0),
	devoe => ww_devoe,
	o => \dig[0]~output_o\);

-- Location: IOOBUF_X11_Y24_N16
\dig[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_dig_i\(1),
	devoe => ww_devoe,
	o => \dig[1]~output_o\);

-- Location: IOOBUF_X13_Y24_N23
\dig[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_dig_i\(2),
	devoe => ww_devoe,
	o => \dig[2]~output_o\);

-- Location: IOOBUF_X16_Y24_N9
\dig[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_seg|ALT_INV_dig_i\(3),
	devoe => ww_devoe,
	o => \dig[3]~output_o\);

-- Location: IOOBUF_X1_Y24_N2
\buzzer~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_buz|buzzer~combout\,
	devoe => ww_devoe,
	o => \buzzer~output_o\);

-- Location: IOIBUF_X0_Y11_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G2
\clk~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: LCCOMB_X11_Y18_N0
\u_fsm|timer[0]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[0]~9_combout\ = \u_fsm|timer\(0) $ (VCC)
-- \u_fsm|timer[0]~10\ = CARRY(\u_fsm|timer\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|timer\(0),
	datad => VCC,
	combout => \u_fsm|timer[0]~9_combout\,
	cout => \u_fsm|timer[0]~10\);

-- Location: LCCOMB_X6_Y21_N6
\g_keys:3:u_kf|cnt[0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|cnt[0]~5_combout\ = \g_keys:3:u_kf|cnt\(0) $ (VCC)
-- \g_keys:3:u_kf|cnt[0]~6\ = CARRY(\g_keys:3:u_kf|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:3:u_kf|cnt\(0),
	datad => VCC,
	combout => \g_keys:3:u_kf|cnt[0]~5_combout\,
	cout => \g_keys:3:u_kf|cnt[0]~6\);

-- Location: IOIBUF_X34_Y12_N8
\rst_n~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst_n,
	o => \rst_n~input_o\);

-- Location: LCCOMB_X10_Y19_N10
\r1~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \r1~feeder_combout\ = \rst_n~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst_n~input_o\,
	combout => \r1~feeder_combout\);

-- Location: FF_X10_Y19_N11
r1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \r1~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \r1~q\);

-- Location: LCCOMB_X10_Y19_N14
\rst~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \rst~feeder_combout\ = \r1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \r1~q\,
	combout => \rst~feeder_combout\);

-- Location: FF_X10_Y19_N15
rst : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \rst~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rst~q\);

-- Location: IOIBUF_X16_Y24_N1
\key[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key(3),
	o => \key[3]~input_o\);

-- Location: LCCOMB_X12_Y21_N0
\g_keys:3:u_kf|s1~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|s1~feeder_combout\ = \key[3]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key[3]~input_o\,
	combout => \g_keys:3:u_kf|s1~feeder_combout\);

-- Location: FF_X12_Y21_N1
\g_keys:3:u_kf|s1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|s1~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|s1~q\);

-- Location: LCCOMB_X12_Y21_N2
\g_keys:3:u_kf|s2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|s2~feeder_combout\ = \g_keys:3:u_kf|s1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:3:u_kf|s1~q\,
	combout => \g_keys:3:u_kf|s2~feeder_combout\);

-- Location: FF_X12_Y21_N3
\g_keys:3:u_kf|s2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|s2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|s2~q\);

-- Location: LCCOMB_X6_Y21_N2
\g_keys:3:u_kf|cnt[0]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|cnt[0]~11_combout\ = ((\g_keys:3:u_kf|stable~q\ $ (\g_keys:3:u_kf|s2~q\)) # (!\rst~q\)) # (!\g_keys:3:u_kf|Equal0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:3:u_kf|stable~q\,
	datab => \g_keys:3:u_kf|Equal0~1_combout\,
	datac => \rst~q\,
	datad => \g_keys:3:u_kf|s2~q\,
	combout => \g_keys:3:u_kf|cnt[0]~11_combout\);

-- Location: LCCOMB_X17_Y23_N0
\u_clk|c_ms[0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[0]~16_combout\ = \u_clk|c_ms\(0) $ (VCC)
-- \u_clk|c_ms[0]~17\ = CARRY(\u_clk|c_ms\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(0),
	datad => VCC,
	combout => \u_clk|c_ms[0]~16_combout\,
	cout => \u_clk|c_ms[0]~17\);

-- Location: LCCOMB_X16_Y20_N22
\u_clk|c_s[7]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[7]~10_combout\ = (!\u_clk|Equal0~4_combout\) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~q\,
	datad => \u_clk|Equal0~4_combout\,
	combout => \u_clk|c_s[7]~10_combout\);

-- Location: FF_X17_Y23_N1
\u_clk|c_ms[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[0]~16_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(0));

-- Location: LCCOMB_X17_Y23_N2
\u_clk|c_ms[1]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[1]~18_combout\ = (\u_clk|c_ms\(1) & (!\u_clk|c_ms[0]~17\)) # (!\u_clk|c_ms\(1) & ((\u_clk|c_ms[0]~17\) # (GND)))
-- \u_clk|c_ms[1]~19\ = CARRY((!\u_clk|c_ms[0]~17\) # (!\u_clk|c_ms\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(1),
	datad => VCC,
	cin => \u_clk|c_ms[0]~17\,
	combout => \u_clk|c_ms[1]~18_combout\,
	cout => \u_clk|c_ms[1]~19\);

-- Location: FF_X17_Y23_N3
\u_clk|c_ms[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[1]~18_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(1));

-- Location: LCCOMB_X17_Y23_N4
\u_clk|c_ms[2]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[2]~20_combout\ = (\u_clk|c_ms\(2) & (\u_clk|c_ms[1]~19\ $ (GND))) # (!\u_clk|c_ms\(2) & (!\u_clk|c_ms[1]~19\ & VCC))
-- \u_clk|c_ms[2]~21\ = CARRY((\u_clk|c_ms\(2) & !\u_clk|c_ms[1]~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(2),
	datad => VCC,
	cin => \u_clk|c_ms[1]~19\,
	combout => \u_clk|c_ms[2]~20_combout\,
	cout => \u_clk|c_ms[2]~21\);

-- Location: FF_X17_Y23_N5
\u_clk|c_ms[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[2]~20_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(2));

-- Location: LCCOMB_X17_Y23_N6
\u_clk|c_ms[3]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[3]~22_combout\ = (\u_clk|c_ms\(3) & (!\u_clk|c_ms[2]~21\)) # (!\u_clk|c_ms\(3) & ((\u_clk|c_ms[2]~21\) # (GND)))
-- \u_clk|c_ms[3]~23\ = CARRY((!\u_clk|c_ms[2]~21\) # (!\u_clk|c_ms\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(3),
	datad => VCC,
	cin => \u_clk|c_ms[2]~21\,
	combout => \u_clk|c_ms[3]~22_combout\,
	cout => \u_clk|c_ms[3]~23\);

-- Location: FF_X17_Y23_N7
\u_clk|c_ms[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[3]~22_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(3));

-- Location: LCCOMB_X17_Y23_N8
\u_clk|c_ms[4]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[4]~24_combout\ = (\u_clk|c_ms\(4) & (\u_clk|c_ms[3]~23\ $ (GND))) # (!\u_clk|c_ms\(4) & (!\u_clk|c_ms[3]~23\ & VCC))
-- \u_clk|c_ms[4]~25\ = CARRY((\u_clk|c_ms\(4) & !\u_clk|c_ms[3]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(4),
	datad => VCC,
	cin => \u_clk|c_ms[3]~23\,
	combout => \u_clk|c_ms[4]~24_combout\,
	cout => \u_clk|c_ms[4]~25\);

-- Location: FF_X17_Y23_N9
\u_clk|c_ms[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[4]~24_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(4));

-- Location: LCCOMB_X17_Y23_N10
\u_clk|c_ms[5]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[5]~26_combout\ = (\u_clk|c_ms\(5) & (!\u_clk|c_ms[4]~25\)) # (!\u_clk|c_ms\(5) & ((\u_clk|c_ms[4]~25\) # (GND)))
-- \u_clk|c_ms[5]~27\ = CARRY((!\u_clk|c_ms[4]~25\) # (!\u_clk|c_ms\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(5),
	datad => VCC,
	cin => \u_clk|c_ms[4]~25\,
	combout => \u_clk|c_ms[5]~26_combout\,
	cout => \u_clk|c_ms[5]~27\);

-- Location: FF_X17_Y23_N11
\u_clk|c_ms[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[5]~26_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(5));

-- Location: LCCOMB_X17_Y23_N12
\u_clk|c_ms[6]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[6]~28_combout\ = (\u_clk|c_ms\(6) & (\u_clk|c_ms[5]~27\ $ (GND))) # (!\u_clk|c_ms\(6) & (!\u_clk|c_ms[5]~27\ & VCC))
-- \u_clk|c_ms[6]~29\ = CARRY((\u_clk|c_ms\(6) & !\u_clk|c_ms[5]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(6),
	datad => VCC,
	cin => \u_clk|c_ms[5]~27\,
	combout => \u_clk|c_ms[6]~28_combout\,
	cout => \u_clk|c_ms[6]~29\);

-- Location: FF_X17_Y23_N13
\u_clk|c_ms[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[6]~28_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(6));

-- Location: LCCOMB_X17_Y23_N14
\u_clk|c_ms[7]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[7]~30_combout\ = (\u_clk|c_ms\(7) & (!\u_clk|c_ms[6]~29\)) # (!\u_clk|c_ms\(7) & ((\u_clk|c_ms[6]~29\) # (GND)))
-- \u_clk|c_ms[7]~31\ = CARRY((!\u_clk|c_ms[6]~29\) # (!\u_clk|c_ms\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(7),
	datad => VCC,
	cin => \u_clk|c_ms[6]~29\,
	combout => \u_clk|c_ms[7]~30_combout\,
	cout => \u_clk|c_ms[7]~31\);

-- Location: FF_X17_Y23_N15
\u_clk|c_ms[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[7]~30_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(7));

-- Location: LCCOMB_X17_Y23_N16
\u_clk|c_ms[8]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[8]~32_combout\ = (\u_clk|c_ms\(8) & (\u_clk|c_ms[7]~31\ $ (GND))) # (!\u_clk|c_ms\(8) & (!\u_clk|c_ms[7]~31\ & VCC))
-- \u_clk|c_ms[8]~33\ = CARRY((\u_clk|c_ms\(8) & !\u_clk|c_ms[7]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(8),
	datad => VCC,
	cin => \u_clk|c_ms[7]~31\,
	combout => \u_clk|c_ms[8]~32_combout\,
	cout => \u_clk|c_ms[8]~33\);

-- Location: FF_X17_Y23_N17
\u_clk|c_ms[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[8]~32_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(8));

-- Location: LCCOMB_X17_Y23_N18
\u_clk|c_ms[9]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[9]~34_combout\ = (\u_clk|c_ms\(9) & (!\u_clk|c_ms[8]~33\)) # (!\u_clk|c_ms\(9) & ((\u_clk|c_ms[8]~33\) # (GND)))
-- \u_clk|c_ms[9]~35\ = CARRY((!\u_clk|c_ms[8]~33\) # (!\u_clk|c_ms\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(9),
	datad => VCC,
	cin => \u_clk|c_ms[8]~33\,
	combout => \u_clk|c_ms[9]~34_combout\,
	cout => \u_clk|c_ms[9]~35\);

-- Location: FF_X17_Y23_N19
\u_clk|c_ms[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[9]~34_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(9));

-- Location: LCCOMB_X17_Y23_N20
\u_clk|c_ms[10]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[10]~36_combout\ = (\u_clk|c_ms\(10) & (\u_clk|c_ms[9]~35\ $ (GND))) # (!\u_clk|c_ms\(10) & (!\u_clk|c_ms[9]~35\ & VCC))
-- \u_clk|c_ms[10]~37\ = CARRY((\u_clk|c_ms\(10) & !\u_clk|c_ms[9]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(10),
	datad => VCC,
	cin => \u_clk|c_ms[9]~35\,
	combout => \u_clk|c_ms[10]~36_combout\,
	cout => \u_clk|c_ms[10]~37\);

-- Location: FF_X17_Y23_N21
\u_clk|c_ms[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[10]~36_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(10));

-- Location: LCCOMB_X17_Y23_N22
\u_clk|c_ms[11]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[11]~38_combout\ = (\u_clk|c_ms\(11) & (!\u_clk|c_ms[10]~37\)) # (!\u_clk|c_ms\(11) & ((\u_clk|c_ms[10]~37\) # (GND)))
-- \u_clk|c_ms[11]~39\ = CARRY((!\u_clk|c_ms[10]~37\) # (!\u_clk|c_ms\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(11),
	datad => VCC,
	cin => \u_clk|c_ms[10]~37\,
	combout => \u_clk|c_ms[11]~38_combout\,
	cout => \u_clk|c_ms[11]~39\);

-- Location: FF_X17_Y23_N23
\u_clk|c_ms[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[11]~38_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(11));

-- Location: LCCOMB_X16_Y23_N12
\u_clk|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal0~2_combout\ = (\u_clk|c_ms\(11)) # (((\u_clk|c_ms\(10)) # (!\u_clk|c_ms\(8))) # (!\u_clk|c_ms\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(11),
	datab => \u_clk|c_ms\(9),
	datac => \u_clk|c_ms\(10),
	datad => \u_clk|c_ms\(8),
	combout => \u_clk|Equal0~2_combout\);

-- Location: LCCOMB_X16_Y23_N2
\u_clk|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal0~1_combout\ = (\u_clk|c_ms\(5)) # (((\u_clk|c_ms\(4)) # (\u_clk|c_ms\(7))) # (!\u_clk|c_ms\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(5),
	datab => \u_clk|c_ms\(6),
	datac => \u_clk|c_ms\(4),
	datad => \u_clk|c_ms\(7),
	combout => \u_clk|Equal0~1_combout\);

-- Location: LCCOMB_X17_Y23_N24
\u_clk|c_ms[12]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[12]~40_combout\ = (\u_clk|c_ms\(12) & (\u_clk|c_ms[11]~39\ $ (GND))) # (!\u_clk|c_ms\(12) & (!\u_clk|c_ms[11]~39\ & VCC))
-- \u_clk|c_ms[12]~41\ = CARRY((\u_clk|c_ms\(12) & !\u_clk|c_ms[11]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(12),
	datad => VCC,
	cin => \u_clk|c_ms[11]~39\,
	combout => \u_clk|c_ms[12]~40_combout\,
	cout => \u_clk|c_ms[12]~41\);

-- Location: FF_X17_Y23_N25
\u_clk|c_ms[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[12]~40_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(12));

-- Location: LCCOMB_X17_Y23_N26
\u_clk|c_ms[13]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[13]~42_combout\ = (\u_clk|c_ms\(13) & (!\u_clk|c_ms[12]~41\)) # (!\u_clk|c_ms\(13) & ((\u_clk|c_ms[12]~41\) # (GND)))
-- \u_clk|c_ms[13]~43\ = CARRY((!\u_clk|c_ms[12]~41\) # (!\u_clk|c_ms\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(13),
	datad => VCC,
	cin => \u_clk|c_ms[12]~41\,
	combout => \u_clk|c_ms[13]~42_combout\,
	cout => \u_clk|c_ms[13]~43\);

-- Location: FF_X17_Y23_N27
\u_clk|c_ms[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[13]~42_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(13));

-- Location: LCCOMB_X17_Y23_N28
\u_clk|c_ms[14]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[14]~44_combout\ = (\u_clk|c_ms\(14) & (\u_clk|c_ms[13]~43\ $ (GND))) # (!\u_clk|c_ms\(14) & (!\u_clk|c_ms[13]~43\ & VCC))
-- \u_clk|c_ms[14]~45\ = CARRY((\u_clk|c_ms\(14) & !\u_clk|c_ms[13]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_ms\(14),
	datad => VCC,
	cin => \u_clk|c_ms[13]~43\,
	combout => \u_clk|c_ms[14]~44_combout\,
	cout => \u_clk|c_ms[14]~45\);

-- Location: FF_X17_Y23_N29
\u_clk|c_ms[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[14]~44_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(14));

-- Location: LCCOMB_X17_Y23_N30
\u_clk|c_ms[15]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_ms[15]~46_combout\ = \u_clk|c_ms\(15) $ (\u_clk|c_ms[14]~45\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(15),
	cin => \u_clk|c_ms[14]~45\,
	combout => \u_clk|c_ms[15]~46_combout\);

-- Location: FF_X17_Y23_N31
\u_clk|c_ms[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_ms[15]~46_combout\,
	sclr => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_ms\(15));

-- Location: LCCOMB_X16_Y23_N22
\u_clk|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal0~3_combout\ = (\u_clk|c_ms\(12)) # ((\u_clk|c_ms\(13)) # ((!\u_clk|c_ms\(14)) # (!\u_clk|c_ms\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(12),
	datab => \u_clk|c_ms\(13),
	datac => \u_clk|c_ms\(15),
	datad => \u_clk|c_ms\(14),
	combout => \u_clk|Equal0~3_combout\);

-- Location: LCCOMB_X16_Y23_N0
\u_clk|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal0~0_combout\ = (((!\u_clk|c_ms\(1)) # (!\u_clk|c_ms\(0))) # (!\u_clk|c_ms\(3))) # (!\u_clk|c_ms\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_ms\(2),
	datab => \u_clk|c_ms\(3),
	datac => \u_clk|c_ms\(0),
	datad => \u_clk|c_ms\(1),
	combout => \u_clk|Equal0~0_combout\);

-- Location: LCCOMB_X16_Y23_N28
\u_clk|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal0~4_combout\ = (\u_clk|Equal0~2_combout\) # ((\u_clk|Equal0~1_combout\) # ((\u_clk|Equal0~3_combout\) # (\u_clk|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|Equal0~2_combout\,
	datab => \u_clk|Equal0~1_combout\,
	datac => \u_clk|Equal0~3_combout\,
	datad => \u_clk|Equal0~0_combout\,
	combout => \u_clk|Equal0~4_combout\);

-- Location: LCCOMB_X16_Y21_N4
\u_clk|t_ms~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|t_ms~0_combout\ = (\rst~q\ & !\u_clk|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~q\,
	datad => \u_clk|Equal0~4_combout\,
	combout => \u_clk|t_ms~0_combout\);

-- Location: FF_X16_Y21_N5
\u_clk|t_ms\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|t_ms~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|t_ms~q\);

-- Location: LCCOMB_X6_Y21_N24
\u_buz|scnt[5]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[5]~11_combout\ = (\u_clk|t_ms~q\) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~q\,
	datad => \u_clk|t_ms~q\,
	combout => \u_buz|scnt[5]~11_combout\);

-- Location: FF_X6_Y21_N7
\g_keys:3:u_kf|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|cnt[0]~5_combout\,
	sclr => \g_keys:3:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|cnt\(0));

-- Location: LCCOMB_X6_Y21_N8
\g_keys:3:u_kf|cnt[1]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|cnt[1]~7_combout\ = (\g_keys:3:u_kf|cnt\(1) & (!\g_keys:3:u_kf|cnt[0]~6\)) # (!\g_keys:3:u_kf|cnt\(1) & ((\g_keys:3:u_kf|cnt[0]~6\) # (GND)))
-- \g_keys:3:u_kf|cnt[1]~8\ = CARRY((!\g_keys:3:u_kf|cnt[0]~6\) # (!\g_keys:3:u_kf|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:3:u_kf|cnt\(1),
	datad => VCC,
	cin => \g_keys:3:u_kf|cnt[0]~6\,
	combout => \g_keys:3:u_kf|cnt[1]~7_combout\,
	cout => \g_keys:3:u_kf|cnt[1]~8\);

-- Location: FF_X6_Y21_N9
\g_keys:3:u_kf|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|cnt[1]~7_combout\,
	sclr => \g_keys:3:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|cnt\(1));

-- Location: LCCOMB_X6_Y21_N10
\g_keys:3:u_kf|cnt[2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|cnt[2]~9_combout\ = (\g_keys:3:u_kf|cnt\(2) & (\g_keys:3:u_kf|cnt[1]~8\ $ (GND))) # (!\g_keys:3:u_kf|cnt\(2) & (!\g_keys:3:u_kf|cnt[1]~8\ & VCC))
-- \g_keys:3:u_kf|cnt[2]~10\ = CARRY((\g_keys:3:u_kf|cnt\(2) & !\g_keys:3:u_kf|cnt[1]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:3:u_kf|cnt\(2),
	datad => VCC,
	cin => \g_keys:3:u_kf|cnt[1]~8\,
	combout => \g_keys:3:u_kf|cnt[2]~9_combout\,
	cout => \g_keys:3:u_kf|cnt[2]~10\);

-- Location: FF_X6_Y21_N11
\g_keys:3:u_kf|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|cnt[2]~9_combout\,
	sclr => \g_keys:3:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|cnt\(2));

-- Location: LCCOMB_X6_Y21_N12
\g_keys:3:u_kf|cnt[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|cnt[3]~12_combout\ = (\g_keys:3:u_kf|cnt\(3) & (!\g_keys:3:u_kf|cnt[2]~10\)) # (!\g_keys:3:u_kf|cnt\(3) & ((\g_keys:3:u_kf|cnt[2]~10\) # (GND)))
-- \g_keys:3:u_kf|cnt[3]~13\ = CARRY((!\g_keys:3:u_kf|cnt[2]~10\) # (!\g_keys:3:u_kf|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:3:u_kf|cnt\(3),
	datad => VCC,
	cin => \g_keys:3:u_kf|cnt[2]~10\,
	combout => \g_keys:3:u_kf|cnt[3]~12_combout\,
	cout => \g_keys:3:u_kf|cnt[3]~13\);

-- Location: FF_X6_Y21_N13
\g_keys:3:u_kf|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|cnt[3]~12_combout\,
	sclr => \g_keys:3:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|cnt\(3));

-- Location: LCCOMB_X6_Y21_N14
\g_keys:3:u_kf|cnt[4]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|cnt[4]~14_combout\ = \g_keys:3:u_kf|cnt\(4) $ (!\g_keys:3:u_kf|cnt[3]~13\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:3:u_kf|cnt\(4),
	cin => \g_keys:3:u_kf|cnt[3]~13\,
	combout => \g_keys:3:u_kf|cnt[4]~14_combout\);

-- Location: FF_X6_Y21_N15
\g_keys:3:u_kf|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|cnt[4]~14_combout\,
	sclr => \g_keys:3:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|cnt\(4));

-- Location: LCCOMB_X6_Y21_N28
\g_keys:3:u_kf|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|Equal0~0_combout\ = ((\g_keys:3:u_kf|cnt\(3)) # ((\g_keys:3:u_kf|cnt\(2)) # (!\g_keys:3:u_kf|cnt\(1)))) # (!\g_keys:3:u_kf|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:3:u_kf|cnt\(0),
	datab => \g_keys:3:u_kf|cnt\(3),
	datac => \g_keys:3:u_kf|cnt\(1),
	datad => \g_keys:3:u_kf|cnt\(2),
	combout => \g_keys:3:u_kf|Equal0~0_combout\);

-- Location: LCCOMB_X6_Y21_N26
\g_keys:3:u_kf|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|Equal0~1_combout\ = (\g_keys:3:u_kf|Equal0~0_combout\) # (!\g_keys:3:u_kf|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \g_keys:3:u_kf|cnt\(4),
	datad => \g_keys:3:u_kf|Equal0~0_combout\,
	combout => \g_keys:3:u_kf|Equal0~1_combout\);

-- Location: LCCOMB_X9_Y19_N16
\g_keys:3:u_kf|stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|stable~0_combout\ = (\g_keys:3:u_kf|Equal0~1_combout\ & (((\g_keys:3:u_kf|stable~q\)))) # (!\g_keys:3:u_kf|Equal0~1_combout\ & ((\u_clk|t_ms~q\ & (!\g_keys:3:u_kf|s2~q\)) # (!\u_clk|t_ms~q\ & ((\g_keys:3:u_kf|stable~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:3:u_kf|Equal0~1_combout\,
	datab => \g_keys:3:u_kf|s2~q\,
	datac => \g_keys:3:u_kf|stable~q\,
	datad => \u_clk|t_ms~q\,
	combout => \g_keys:3:u_kf|stable~0_combout\);

-- Location: FF_X9_Y19_N17
\g_keys:3:u_kf|stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|stable~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|stable~q\);

-- Location: LCCOMB_X6_Y22_N22
\g_keys:0:u_kf|cnt[0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|cnt[0]~5_combout\ = \g_keys:0:u_kf|cnt\(0) $ (VCC)
-- \g_keys:0:u_kf|cnt[0]~6\ = CARRY(\g_keys:0:u_kf|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|cnt\(0),
	datad => VCC,
	combout => \g_keys:0:u_kf|cnt[0]~5_combout\,
	cout => \g_keys:0:u_kf|cnt[0]~6\);

-- Location: IOIBUF_X0_Y23_N8
\key[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key(0),
	o => \key[0]~input_o\);

-- Location: LCCOMB_X6_Y19_N28
\g_keys:0:u_kf|s1~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|s1~feeder_combout\ = \key[0]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key[0]~input_o\,
	combout => \g_keys:0:u_kf|s1~feeder_combout\);

-- Location: FF_X6_Y19_N29
\g_keys:0:u_kf|s1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|s1~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|s1~q\);

-- Location: LCCOMB_X10_Y19_N26
\g_keys:0:u_kf|s2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|s2~feeder_combout\ = \g_keys:0:u_kf|s1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:0:u_kf|s1~q\,
	combout => \g_keys:0:u_kf|s2~feeder_combout\);

-- Location: FF_X10_Y19_N27
\g_keys:0:u_kf|s2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|s2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|s2~q\);

-- Location: LCCOMB_X10_Y19_N16
\g_keys:0:u_kf|cnt[3]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|cnt[3]~11_combout\ = ((\g_keys:0:u_kf|s2~q\ $ (\g_keys:0:u_kf|stable~q\)) # (!\g_keys:0:u_kf|Equal0~1_combout\)) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|s2~q\,
	datab => \g_keys:0:u_kf|stable~q\,
	datac => \rst~q\,
	datad => \g_keys:0:u_kf|Equal0~1_combout\,
	combout => \g_keys:0:u_kf|cnt[3]~11_combout\);

-- Location: FF_X6_Y22_N23
\g_keys:0:u_kf|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|cnt[0]~5_combout\,
	sclr => \g_keys:0:u_kf|cnt[3]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|cnt\(0));

-- Location: LCCOMB_X6_Y22_N24
\g_keys:0:u_kf|cnt[1]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|cnt[1]~7_combout\ = (\g_keys:0:u_kf|cnt\(1) & (!\g_keys:0:u_kf|cnt[0]~6\)) # (!\g_keys:0:u_kf|cnt\(1) & ((\g_keys:0:u_kf|cnt[0]~6\) # (GND)))
-- \g_keys:0:u_kf|cnt[1]~8\ = CARRY((!\g_keys:0:u_kf|cnt[0]~6\) # (!\g_keys:0:u_kf|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:0:u_kf|cnt\(1),
	datad => VCC,
	cin => \g_keys:0:u_kf|cnt[0]~6\,
	combout => \g_keys:0:u_kf|cnt[1]~7_combout\,
	cout => \g_keys:0:u_kf|cnt[1]~8\);

-- Location: FF_X6_Y22_N25
\g_keys:0:u_kf|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|cnt[1]~7_combout\,
	sclr => \g_keys:0:u_kf|cnt[3]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|cnt\(1));

-- Location: LCCOMB_X6_Y22_N26
\g_keys:0:u_kf|cnt[2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|cnt[2]~9_combout\ = (\g_keys:0:u_kf|cnt\(2) & (\g_keys:0:u_kf|cnt[1]~8\ $ (GND))) # (!\g_keys:0:u_kf|cnt\(2) & (!\g_keys:0:u_kf|cnt[1]~8\ & VCC))
-- \g_keys:0:u_kf|cnt[2]~10\ = CARRY((\g_keys:0:u_kf|cnt\(2) & !\g_keys:0:u_kf|cnt[1]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|cnt\(2),
	datad => VCC,
	cin => \g_keys:0:u_kf|cnt[1]~8\,
	combout => \g_keys:0:u_kf|cnt[2]~9_combout\,
	cout => \g_keys:0:u_kf|cnt[2]~10\);

-- Location: FF_X6_Y22_N27
\g_keys:0:u_kf|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|cnt[2]~9_combout\,
	sclr => \g_keys:0:u_kf|cnt[3]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|cnt\(2));

-- Location: LCCOMB_X6_Y22_N28
\g_keys:0:u_kf|cnt[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|cnt[3]~12_combout\ = (\g_keys:0:u_kf|cnt\(3) & (!\g_keys:0:u_kf|cnt[2]~10\)) # (!\g_keys:0:u_kf|cnt\(3) & ((\g_keys:0:u_kf|cnt[2]~10\) # (GND)))
-- \g_keys:0:u_kf|cnt[3]~13\ = CARRY((!\g_keys:0:u_kf|cnt[2]~10\) # (!\g_keys:0:u_kf|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:0:u_kf|cnt\(3),
	datad => VCC,
	cin => \g_keys:0:u_kf|cnt[2]~10\,
	combout => \g_keys:0:u_kf|cnt[3]~12_combout\,
	cout => \g_keys:0:u_kf|cnt[3]~13\);

-- Location: FF_X6_Y22_N29
\g_keys:0:u_kf|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|cnt[3]~12_combout\,
	sclr => \g_keys:0:u_kf|cnt[3]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|cnt\(3));

-- Location: LCCOMB_X6_Y22_N30
\g_keys:0:u_kf|cnt[4]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|cnt[4]~14_combout\ = \g_keys:0:u_kf|cnt\(4) $ (!\g_keys:0:u_kf|cnt[3]~13\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|cnt\(4),
	cin => \g_keys:0:u_kf|cnt[3]~13\,
	combout => \g_keys:0:u_kf|cnt[4]~14_combout\);

-- Location: FF_X6_Y22_N31
\g_keys:0:u_kf|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|cnt[4]~14_combout\,
	sclr => \g_keys:0:u_kf|cnt[3]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|cnt\(4));

-- Location: LCCOMB_X6_Y22_N12
\g_keys:0:u_kf|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|Equal0~0_combout\ = ((\g_keys:0:u_kf|cnt\(3)) # ((\g_keys:0:u_kf|cnt\(2)) # (!\g_keys:0:u_kf|cnt\(1)))) # (!\g_keys:0:u_kf|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|cnt\(0),
	datab => \g_keys:0:u_kf|cnt\(3),
	datac => \g_keys:0:u_kf|cnt\(2),
	datad => \g_keys:0:u_kf|cnt\(1),
	combout => \g_keys:0:u_kf|Equal0~0_combout\);

-- Location: LCCOMB_X6_Y22_N14
\g_keys:0:u_kf|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|Equal0~1_combout\ = (\g_keys:0:u_kf|Equal0~0_combout\) # (!\g_keys:0:u_kf|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \g_keys:0:u_kf|cnt\(4),
	datad => \g_keys:0:u_kf|Equal0~0_combout\,
	combout => \g_keys:0:u_kf|Equal0~1_combout\);

-- Location: LCCOMB_X10_Y19_N30
\g_keys:0:u_kf|stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|stable~0_combout\ = (\u_clk|t_ms~q\ & ((\g_keys:0:u_kf|Equal0~1_combout\ & (\g_keys:0:u_kf|stable~q\)) # (!\g_keys:0:u_kf|Equal0~1_combout\ & ((!\g_keys:0:u_kf|s2~q\))))) # (!\u_clk|t_ms~q\ & (((\g_keys:0:u_kf|stable~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|t_ms~q\,
	datab => \g_keys:0:u_kf|Equal0~1_combout\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \g_keys:0:u_kf|s2~q\,
	combout => \g_keys:0:u_kf|stable~0_combout\);

-- Location: FF_X10_Y19_N31
\g_keys:0:u_kf|stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|stable~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|stable~q\);

-- Location: IOIBUF_X34_Y12_N1
\door~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_door,
	o => \door~input_o\);

-- Location: LCCOMB_X10_Y19_N20
\u_door|s1~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|s1~feeder_combout\ = \door~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \door~input_o\,
	combout => \u_door|s1~feeder_combout\);

-- Location: FF_X10_Y19_N21
\u_door|s1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|s1~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|s1~q\);

-- Location: LCCOMB_X10_Y19_N0
\u_door|s2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|s2~feeder_combout\ = \u_door|s1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_door|s1~q\,
	combout => \u_door|s2~feeder_combout\);

-- Location: FF_X10_Y19_N1
\u_door|s2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|s2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|s2~q\);

-- Location: LCCOMB_X11_Y19_N20
\u_door|cnt[0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|cnt[0]~5_combout\ = \u_door|cnt\(0) $ (VCC)
-- \u_door|cnt[0]~6\ = CARRY(\u_door|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_door|cnt\(0),
	datad => VCC,
	combout => \u_door|cnt[0]~5_combout\,
	cout => \u_door|cnt[0]~6\);

-- Location: LCCOMB_X10_Y19_N6
\u_door|cnt[4]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|cnt[4]~11_combout\ = ((\u_door|stable~q\ $ (!\u_door|s2~q\)) # (!\rst~q\)) # (!\u_door|Equal0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_door|Equal0~1_combout\,
	datab => \u_door|stable~q\,
	datac => \rst~q\,
	datad => \u_door|s2~q\,
	combout => \u_door|cnt[4]~11_combout\);

-- Location: FF_X11_Y19_N21
\u_door|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|cnt[0]~5_combout\,
	sclr => \u_door|cnt[4]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|cnt\(0));

-- Location: LCCOMB_X11_Y19_N22
\u_door|cnt[1]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|cnt[1]~7_combout\ = (\u_door|cnt\(1) & (!\u_door|cnt[0]~6\)) # (!\u_door|cnt\(1) & ((\u_door|cnt[0]~6\) # (GND)))
-- \u_door|cnt[1]~8\ = CARRY((!\u_door|cnt[0]~6\) # (!\u_door|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_door|cnt\(1),
	datad => VCC,
	cin => \u_door|cnt[0]~6\,
	combout => \u_door|cnt[1]~7_combout\,
	cout => \u_door|cnt[1]~8\);

-- Location: FF_X11_Y19_N23
\u_door|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|cnt[1]~7_combout\,
	sclr => \u_door|cnt[4]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|cnt\(1));

-- Location: LCCOMB_X11_Y19_N24
\u_door|cnt[2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|cnt[2]~9_combout\ = (\u_door|cnt\(2) & (\u_door|cnt[1]~8\ $ (GND))) # (!\u_door|cnt\(2) & (!\u_door|cnt[1]~8\ & VCC))
-- \u_door|cnt[2]~10\ = CARRY((\u_door|cnt\(2) & !\u_door|cnt[1]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_door|cnt\(2),
	datad => VCC,
	cin => \u_door|cnt[1]~8\,
	combout => \u_door|cnt[2]~9_combout\,
	cout => \u_door|cnt[2]~10\);

-- Location: FF_X11_Y19_N25
\u_door|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|cnt[2]~9_combout\,
	sclr => \u_door|cnt[4]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|cnt\(2));

-- Location: LCCOMB_X11_Y19_N26
\u_door|cnt[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|cnt[3]~12_combout\ = (\u_door|cnt\(3) & (!\u_door|cnt[2]~10\)) # (!\u_door|cnt\(3) & ((\u_door|cnt[2]~10\) # (GND)))
-- \u_door|cnt[3]~13\ = CARRY((!\u_door|cnt[2]~10\) # (!\u_door|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_door|cnt\(3),
	datad => VCC,
	cin => \u_door|cnt[2]~10\,
	combout => \u_door|cnt[3]~12_combout\,
	cout => \u_door|cnt[3]~13\);

-- Location: FF_X11_Y19_N27
\u_door|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|cnt[3]~12_combout\,
	sclr => \u_door|cnt[4]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|cnt\(3));

-- Location: LCCOMB_X11_Y19_N28
\u_door|cnt[4]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|cnt[4]~14_combout\ = \u_door|cnt[3]~13\ $ (!\u_door|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \u_door|cnt\(4),
	cin => \u_door|cnt[3]~13\,
	combout => \u_door|cnt[4]~14_combout\);

-- Location: FF_X11_Y19_N29
\u_door|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|cnt[4]~14_combout\,
	sclr => \u_door|cnt[4]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|cnt\(4));

-- Location: LCCOMB_X11_Y19_N0
\u_door|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|Equal0~0_combout\ = (\u_door|cnt\(3)) # (((\u_door|cnt\(2)) # (!\u_door|cnt\(1))) # (!\u_door|cnt\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_door|cnt\(3),
	datab => \u_door|cnt\(0),
	datac => \u_door|cnt\(1),
	datad => \u_door|cnt\(2),
	combout => \u_door|Equal0~0_combout\);

-- Location: LCCOMB_X11_Y19_N2
\u_door|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|Equal0~1_combout\ = (\u_door|Equal0~0_combout\) # (!\u_door|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_door|cnt\(4),
	datad => \u_door|Equal0~0_combout\,
	combout => \u_door|Equal0~1_combout\);

-- Location: LCCOMB_X10_Y19_N4
\u_door|stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_door|stable~0_combout\ = (\u_clk|t_ms~q\ & ((\u_door|Equal0~1_combout\ & ((\u_door|stable~q\))) # (!\u_door|Equal0~1_combout\ & (\u_door|s2~q\)))) # (!\u_clk|t_ms~q\ & (((\u_door|stable~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|t_ms~q\,
	datab => \u_door|s2~q\,
	datac => \u_door|stable~q\,
	datad => \u_door|Equal0~1_combout\,
	combout => \u_door|stable~0_combout\);

-- Location: FF_X10_Y19_N5
\u_door|stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_door|stable~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_door|stable~q\);

-- Location: LCCOMB_X9_Y19_N20
\u_fsm|Selector35~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector35~0_combout\ = (\u_door|stable~q\) # ((\u_fsm|opened~q\ & (\g_keys:3:u_kf|stable~q\ & \g_keys:0:u_kf|stable~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|opened~q\,
	datab => \g_keys:3:u_kf|stable~q\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \u_door|stable~q\,
	combout => \u_fsm|Selector35~0_combout\);

-- Location: LCCOMB_X11_Y18_N2
\u_fsm|timer[1]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[1]~20_combout\ = (\u_fsm|timer\(1) & (!\u_fsm|timer[0]~10\)) # (!\u_fsm|timer\(1) & ((\u_fsm|timer[0]~10\) # (GND)))
-- \u_fsm|timer[1]~21\ = CARRY((!\u_fsm|timer[0]~10\) # (!\u_fsm|timer\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|timer\(1),
	datad => VCC,
	cin => \u_fsm|timer[0]~10\,
	combout => \u_fsm|timer[1]~20_combout\,
	cout => \u_fsm|timer[1]~21\);

-- Location: LCCOMB_X9_Y19_N30
\g_keys:0:u_kf|pulse_i~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|pulse_i~0_combout\ = (!\g_keys:0:u_kf|Equal0~0_combout\ & (!\g_keys:0:u_kf|s2~q\ & (!\g_keys:0:u_kf|stable~q\ & \g_keys:0:u_kf|cnt\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|Equal0~0_combout\,
	datab => \g_keys:0:u_kf|s2~q\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \g_keys:0:u_kf|cnt\(4),
	combout => \g_keys:0:u_kf|pulse_i~0_combout\);

-- Location: LCCOMB_X9_Y18_N10
\g_keys:0:u_kf|pulse_i~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:0:u_kf|pulse_i~feeder_combout\ = \g_keys:0:u_kf|pulse_i~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|pulse_i~0_combout\,
	combout => \g_keys:0:u_kf|pulse_i~feeder_combout\);

-- Location: LCCOMB_X14_Y20_N6
\~GND\ : cycloneive_lcell_comb
-- Equation(s):
-- \~GND~combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~GND~combout\);

-- Location: FF_X9_Y18_N11
\g_keys:0:u_kf|pulse_i\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:0:u_kf|pulse_i~feeder_combout\,
	asdata => \~GND~combout\,
	sclr => \ALT_INV_rst~q\,
	sload => \u_clk|ALT_INV_t_ms~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:0:u_kf|pulse_i~q\);

-- Location: LCCOMB_X17_Y21_N8
\g_keys:1:u_kf|cnt[0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|cnt[0]~5_combout\ = \g_keys:1:u_kf|cnt\(0) $ (VCC)
-- \g_keys:1:u_kf|cnt[0]~6\ = CARRY(\g_keys:1:u_kf|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:1:u_kf|cnt\(0),
	datad => VCC,
	combout => \g_keys:1:u_kf|cnt[0]~5_combout\,
	cout => \g_keys:1:u_kf|cnt[0]~6\);

-- Location: LCCOMB_X17_Y21_N10
\g_keys:1:u_kf|cnt[1]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|cnt[1]~7_combout\ = (\g_keys:1:u_kf|cnt\(1) & (!\g_keys:1:u_kf|cnt[0]~6\)) # (!\g_keys:1:u_kf|cnt\(1) & ((\g_keys:1:u_kf|cnt[0]~6\) # (GND)))
-- \g_keys:1:u_kf|cnt[1]~8\ = CARRY((!\g_keys:1:u_kf|cnt[0]~6\) # (!\g_keys:1:u_kf|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:1:u_kf|cnt\(1),
	datad => VCC,
	cin => \g_keys:1:u_kf|cnt[0]~6\,
	combout => \g_keys:1:u_kf|cnt[1]~7_combout\,
	cout => \g_keys:1:u_kf|cnt[1]~8\);

-- Location: LCCOMB_X17_Y21_N12
\g_keys:1:u_kf|cnt[2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|cnt[2]~9_combout\ = (\g_keys:1:u_kf|cnt\(2) & (\g_keys:1:u_kf|cnt[1]~8\ $ (GND))) # (!\g_keys:1:u_kf|cnt\(2) & (!\g_keys:1:u_kf|cnt[1]~8\ & VCC))
-- \g_keys:1:u_kf|cnt[2]~10\ = CARRY((\g_keys:1:u_kf|cnt\(2) & !\g_keys:1:u_kf|cnt[1]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:1:u_kf|cnt\(2),
	datad => VCC,
	cin => \g_keys:1:u_kf|cnt[1]~8\,
	combout => \g_keys:1:u_kf|cnt[2]~9_combout\,
	cout => \g_keys:1:u_kf|cnt[2]~10\);

-- Location: FF_X17_Y21_N13
\g_keys:1:u_kf|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|cnt[2]~9_combout\,
	sclr => \g_keys:1:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|cnt\(2));

-- Location: LCCOMB_X17_Y21_N14
\g_keys:1:u_kf|cnt[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|cnt[3]~12_combout\ = (\g_keys:1:u_kf|cnt\(3) & (!\g_keys:1:u_kf|cnt[2]~10\)) # (!\g_keys:1:u_kf|cnt\(3) & ((\g_keys:1:u_kf|cnt[2]~10\) # (GND)))
-- \g_keys:1:u_kf|cnt[3]~13\ = CARRY((!\g_keys:1:u_kf|cnt[2]~10\) # (!\g_keys:1:u_kf|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:1:u_kf|cnt\(3),
	datad => VCC,
	cin => \g_keys:1:u_kf|cnt[2]~10\,
	combout => \g_keys:1:u_kf|cnt[3]~12_combout\,
	cout => \g_keys:1:u_kf|cnt[3]~13\);

-- Location: FF_X17_Y21_N15
\g_keys:1:u_kf|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|cnt[3]~12_combout\,
	sclr => \g_keys:1:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|cnt\(3));

-- Location: LCCOMB_X17_Y21_N16
\g_keys:1:u_kf|cnt[4]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|cnt[4]~14_combout\ = \g_keys:1:u_kf|cnt[3]~13\ $ (!\g_keys:1:u_kf|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:1:u_kf|cnt\(4),
	cin => \g_keys:1:u_kf|cnt[3]~13\,
	combout => \g_keys:1:u_kf|cnt[4]~14_combout\);

-- Location: FF_X17_Y21_N17
\g_keys:1:u_kf|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|cnt[4]~14_combout\,
	sclr => \g_keys:1:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|cnt\(4));

-- Location: LCCOMB_X16_Y21_N18
\g_keys:1:u_kf|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|Equal0~1_combout\ = (\g_keys:1:u_kf|Equal0~0_combout\) # (!\g_keys:1:u_kf|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:1:u_kf|Equal0~0_combout\,
	datad => \g_keys:1:u_kf|cnt\(4),
	combout => \g_keys:1:u_kf|Equal0~1_combout\);

-- Location: IOIBUF_X16_Y24_N22
\key[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key(1),
	o => \key[1]~input_o\);

-- Location: LCCOMB_X16_Y21_N10
\g_keys:1:u_kf|s1~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|s1~feeder_combout\ = \key[1]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key[1]~input_o\,
	combout => \g_keys:1:u_kf|s1~feeder_combout\);

-- Location: FF_X16_Y21_N11
\g_keys:1:u_kf|s1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|s1~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|s1~q\);

-- Location: LCCOMB_X16_Y21_N2
\g_keys:1:u_kf|s2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|s2~feeder_combout\ = \g_keys:1:u_kf|s1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:1:u_kf|s1~q\,
	combout => \g_keys:1:u_kf|s2~feeder_combout\);

-- Location: FF_X16_Y21_N3
\g_keys:1:u_kf|s2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|s2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|s2~q\);

-- Location: LCCOMB_X16_Y21_N22
\g_keys:1:u_kf|stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|stable~0_combout\ = (\u_clk|t_ms~q\ & ((\g_keys:1:u_kf|Equal0~1_combout\ & (\g_keys:1:u_kf|stable~q\)) # (!\g_keys:1:u_kf|Equal0~1_combout\ & ((!\g_keys:1:u_kf|s2~q\))))) # (!\u_clk|t_ms~q\ & (((\g_keys:1:u_kf|stable~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|t_ms~q\,
	datab => \g_keys:1:u_kf|Equal0~1_combout\,
	datac => \g_keys:1:u_kf|stable~q\,
	datad => \g_keys:1:u_kf|s2~q\,
	combout => \g_keys:1:u_kf|stable~0_combout\);

-- Location: FF_X16_Y21_N23
\g_keys:1:u_kf|stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|stable~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|stable~q\);

-- Location: LCCOMB_X16_Y21_N16
\g_keys:1:u_kf|cnt[0]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|cnt[0]~11_combout\ = ((\g_keys:1:u_kf|stable~q\ $ (\g_keys:1:u_kf|s2~q\)) # (!\g_keys:1:u_kf|Equal0~1_combout\)) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~q\,
	datab => \g_keys:1:u_kf|Equal0~1_combout\,
	datac => \g_keys:1:u_kf|stable~q\,
	datad => \g_keys:1:u_kf|s2~q\,
	combout => \g_keys:1:u_kf|cnt[0]~11_combout\);

-- Location: FF_X17_Y21_N9
\g_keys:1:u_kf|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|cnt[0]~5_combout\,
	sclr => \g_keys:1:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|cnt\(0));

-- Location: FF_X17_Y21_N11
\g_keys:1:u_kf|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|cnt[1]~7_combout\,
	sclr => \g_keys:1:u_kf|cnt[0]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|cnt\(1));

-- Location: LCCOMB_X17_Y21_N4
\g_keys:1:u_kf|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|Equal0~0_combout\ = ((\g_keys:1:u_kf|cnt\(3)) # ((\g_keys:1:u_kf|cnt\(2)) # (!\g_keys:1:u_kf|cnt\(0)))) # (!\g_keys:1:u_kf|cnt\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:1:u_kf|cnt\(1),
	datab => \g_keys:1:u_kf|cnt\(3),
	datac => \g_keys:1:u_kf|cnt\(0),
	datad => \g_keys:1:u_kf|cnt\(2),
	combout => \g_keys:1:u_kf|Equal0~0_combout\);

-- Location: LCCOMB_X16_Y21_N20
\g_keys:1:u_kf|pulse_i~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|pulse_i~0_combout\ = (!\g_keys:1:u_kf|Equal0~0_combout\ & (!\g_keys:1:u_kf|s2~q\ & (!\g_keys:1:u_kf|stable~q\ & \g_keys:1:u_kf|cnt\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:1:u_kf|Equal0~0_combout\,
	datab => \g_keys:1:u_kf|s2~q\,
	datac => \g_keys:1:u_kf|stable~q\,
	datad => \g_keys:1:u_kf|cnt\(4),
	combout => \g_keys:1:u_kf|pulse_i~0_combout\);

-- Location: LCCOMB_X9_Y18_N0
\g_keys:1:u_kf|pulse_i~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:1:u_kf|pulse_i~feeder_combout\ = \g_keys:1:u_kf|pulse_i~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:1:u_kf|pulse_i~0_combout\,
	combout => \g_keys:1:u_kf|pulse_i~feeder_combout\);

-- Location: FF_X9_Y18_N1
\g_keys:1:u_kf|pulse_i\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:1:u_kf|pulse_i~feeder_combout\,
	asdata => \~GND~combout\,
	sclr => \ALT_INV_rst~q\,
	sload => \u_clk|ALT_INV_t_ms~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:1:u_kf|pulse_i~q\);

-- Location: LCCOMB_X6_Y21_N16
\g_keys:3:u_kf|pulse_i~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|pulse_i~0_combout\ = (!\g_keys:3:u_kf|stable~q\ & (!\g_keys:3:u_kf|Equal0~0_combout\ & (\g_keys:3:u_kf|cnt\(4) & !\g_keys:3:u_kf|s2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:3:u_kf|stable~q\,
	datab => \g_keys:3:u_kf|Equal0~0_combout\,
	datac => \g_keys:3:u_kf|cnt\(4),
	datad => \g_keys:3:u_kf|s2~q\,
	combout => \g_keys:3:u_kf|pulse_i~0_combout\);

-- Location: LCCOMB_X9_Y18_N8
\g_keys:3:u_kf|pulse_i~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:3:u_kf|pulse_i~feeder_combout\ = \g_keys:3:u_kf|pulse_i~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:3:u_kf|pulse_i~0_combout\,
	combout => \g_keys:3:u_kf|pulse_i~feeder_combout\);

-- Location: FF_X9_Y18_N9
\g_keys:3:u_kf|pulse_i\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:3:u_kf|pulse_i~feeder_combout\,
	asdata => \~GND~combout\,
	sclr => \ALT_INV_rst~q\,
	sload => \u_clk|ALT_INV_t_ms~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:3:u_kf|pulse_i~q\);

-- Location: IOIBUF_X16_Y24_N15
\key[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key(2),
	o => \key[2]~input_o\);

-- Location: LCCOMB_X14_Y21_N22
\g_keys:2:u_kf|s1~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|s1~feeder_combout\ = \key[2]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \key[2]~input_o\,
	combout => \g_keys:2:u_kf|s1~feeder_combout\);

-- Location: FF_X14_Y21_N23
\g_keys:2:u_kf|s1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|s1~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|s1~q\);

-- Location: LCCOMB_X14_Y21_N26
\g_keys:2:u_kf|s2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|s2~feeder_combout\ = \g_keys:2:u_kf|s1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \g_keys:2:u_kf|s1~q\,
	combout => \g_keys:2:u_kf|s2~feeder_combout\);

-- Location: FF_X14_Y21_N27
\g_keys:2:u_kf|s2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|s2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|s2~q\);

-- Location: LCCOMB_X13_Y21_N12
\g_keys:2:u_kf|cnt[0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|cnt[0]~5_combout\ = \g_keys:2:u_kf|cnt\(0) $ (VCC)
-- \g_keys:2:u_kf|cnt[0]~6\ = CARRY(\g_keys:2:u_kf|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:2:u_kf|cnt\(0),
	datad => VCC,
	combout => \g_keys:2:u_kf|cnt[0]~5_combout\,
	cout => \g_keys:2:u_kf|cnt[0]~6\);

-- Location: LCCOMB_X14_Y21_N12
\g_keys:2:u_kf|cnt[2]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|cnt[2]~11_combout\ = ((\g_keys:2:u_kf|s2~q\ $ (\g_keys:2:u_kf|stable~q\)) # (!\rst~q\)) # (!\g_keys:2:u_kf|Equal0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:2:u_kf|s2~q\,
	datab => \g_keys:2:u_kf|Equal0~1_combout\,
	datac => \g_keys:2:u_kf|stable~q\,
	datad => \rst~q\,
	combout => \g_keys:2:u_kf|cnt[2]~11_combout\);

-- Location: FF_X13_Y21_N13
\g_keys:2:u_kf|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|cnt[0]~5_combout\,
	sclr => \g_keys:2:u_kf|cnt[2]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|cnt\(0));

-- Location: LCCOMB_X13_Y21_N14
\g_keys:2:u_kf|cnt[1]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|cnt[1]~7_combout\ = (\g_keys:2:u_kf|cnt\(1) & (!\g_keys:2:u_kf|cnt[0]~6\)) # (!\g_keys:2:u_kf|cnt\(1) & ((\g_keys:2:u_kf|cnt[0]~6\) # (GND)))
-- \g_keys:2:u_kf|cnt[1]~8\ = CARRY((!\g_keys:2:u_kf|cnt[0]~6\) # (!\g_keys:2:u_kf|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:2:u_kf|cnt\(1),
	datad => VCC,
	cin => \g_keys:2:u_kf|cnt[0]~6\,
	combout => \g_keys:2:u_kf|cnt[1]~7_combout\,
	cout => \g_keys:2:u_kf|cnt[1]~8\);

-- Location: FF_X13_Y21_N15
\g_keys:2:u_kf|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|cnt[1]~7_combout\,
	sclr => \g_keys:2:u_kf|cnt[2]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|cnt\(1));

-- Location: LCCOMB_X13_Y21_N16
\g_keys:2:u_kf|cnt[2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|cnt[2]~9_combout\ = (\g_keys:2:u_kf|cnt\(2) & (\g_keys:2:u_kf|cnt[1]~8\ $ (GND))) # (!\g_keys:2:u_kf|cnt\(2) & (!\g_keys:2:u_kf|cnt[1]~8\ & VCC))
-- \g_keys:2:u_kf|cnt[2]~10\ = CARRY((\g_keys:2:u_kf|cnt\(2) & !\g_keys:2:u_kf|cnt[1]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:2:u_kf|cnt\(2),
	datad => VCC,
	cin => \g_keys:2:u_kf|cnt[1]~8\,
	combout => \g_keys:2:u_kf|cnt[2]~9_combout\,
	cout => \g_keys:2:u_kf|cnt[2]~10\);

-- Location: FF_X13_Y21_N17
\g_keys:2:u_kf|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|cnt[2]~9_combout\,
	sclr => \g_keys:2:u_kf|cnt[2]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|cnt\(2));

-- Location: LCCOMB_X13_Y21_N18
\g_keys:2:u_kf|cnt[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|cnt[3]~12_combout\ = (\g_keys:2:u_kf|cnt\(3) & (!\g_keys:2:u_kf|cnt[2]~10\)) # (!\g_keys:2:u_kf|cnt\(3) & ((\g_keys:2:u_kf|cnt[2]~10\) # (GND)))
-- \g_keys:2:u_kf|cnt[3]~13\ = CARRY((!\g_keys:2:u_kf|cnt[2]~10\) # (!\g_keys:2:u_kf|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:2:u_kf|cnt\(3),
	datad => VCC,
	cin => \g_keys:2:u_kf|cnt[2]~10\,
	combout => \g_keys:2:u_kf|cnt[3]~12_combout\,
	cout => \g_keys:2:u_kf|cnt[3]~13\);

-- Location: FF_X13_Y21_N19
\g_keys:2:u_kf|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|cnt[3]~12_combout\,
	sclr => \g_keys:2:u_kf|cnt[2]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|cnt\(3));

-- Location: LCCOMB_X13_Y21_N24
\g_keys:2:u_kf|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|Equal0~0_combout\ = ((\g_keys:2:u_kf|cnt\(3)) # ((\g_keys:2:u_kf|cnt\(2)) # (!\g_keys:2:u_kf|cnt\(1)))) # (!\g_keys:2:u_kf|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:2:u_kf|cnt\(0),
	datab => \g_keys:2:u_kf|cnt\(3),
	datac => \g_keys:2:u_kf|cnt\(1),
	datad => \g_keys:2:u_kf|cnt\(2),
	combout => \g_keys:2:u_kf|Equal0~0_combout\);

-- Location: LCCOMB_X13_Y21_N20
\g_keys:2:u_kf|cnt[4]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|cnt[4]~14_combout\ = \g_keys:2:u_kf|cnt[3]~13\ $ (!\g_keys:2:u_kf|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:2:u_kf|cnt\(4),
	cin => \g_keys:2:u_kf|cnt[3]~13\,
	combout => \g_keys:2:u_kf|cnt[4]~14_combout\);

-- Location: FF_X13_Y21_N21
\g_keys:2:u_kf|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|cnt[4]~14_combout\,
	sclr => \g_keys:2:u_kf|cnt[2]~11_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|cnt\(4));

-- Location: LCCOMB_X14_Y21_N2
\g_keys:2:u_kf|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|Equal0~1_combout\ = (\g_keys:2:u_kf|Equal0~0_combout\) # (!\g_keys:2:u_kf|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:2:u_kf|Equal0~0_combout\,
	datad => \g_keys:2:u_kf|cnt\(4),
	combout => \g_keys:2:u_kf|Equal0~1_combout\);

-- Location: LCCOMB_X14_Y21_N0
\g_keys:2:u_kf|stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|stable~0_combout\ = (\g_keys:2:u_kf|Equal0~1_combout\ & (((\g_keys:2:u_kf|stable~q\)))) # (!\g_keys:2:u_kf|Equal0~1_combout\ & ((\u_clk|t_ms~q\ & (!\g_keys:2:u_kf|s2~q\)) # (!\u_clk|t_ms~q\ & ((\g_keys:2:u_kf|stable~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:2:u_kf|s2~q\,
	datab => \g_keys:2:u_kf|Equal0~1_combout\,
	datac => \g_keys:2:u_kf|stable~q\,
	datad => \u_clk|t_ms~q\,
	combout => \g_keys:2:u_kf|stable~0_combout\);

-- Location: FF_X14_Y21_N1
\g_keys:2:u_kf|stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|stable~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|stable~q\);

-- Location: LCCOMB_X14_Y21_N20
\g_keys:2:u_kf|pulse_i~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|pulse_i~0_combout\ = (!\g_keys:2:u_kf|stable~q\ & (\g_keys:2:u_kf|cnt\(4) & (!\g_keys:2:u_kf|s2~q\ & !\g_keys:2:u_kf|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:2:u_kf|stable~q\,
	datab => \g_keys:2:u_kf|cnt\(4),
	datac => \g_keys:2:u_kf|s2~q\,
	datad => \g_keys:2:u_kf|Equal0~0_combout\,
	combout => \g_keys:2:u_kf|pulse_i~0_combout\);

-- Location: LCCOMB_X14_Y20_N16
\g_keys:2:u_kf|pulse_i~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \g_keys:2:u_kf|pulse_i~feeder_combout\ = \g_keys:2:u_kf|pulse_i~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \g_keys:2:u_kf|pulse_i~0_combout\,
	combout => \g_keys:2:u_kf|pulse_i~feeder_combout\);

-- Location: FF_X14_Y20_N17
\g_keys:2:u_kf|pulse_i\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \g_keys:2:u_kf|pulse_i~feeder_combout\,
	asdata => \~GND~combout\,
	sclr => \ALT_INV_rst~q\,
	sload => \u_clk|ALT_INV_t_ms~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \g_keys:2:u_kf|pulse_i~q\);

-- Location: LCCOMB_X9_Y18_N24
\u_fsm|any_key\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|any_key~combout\ = (\g_keys:0:u_kf|pulse_i~q\) # ((\g_keys:1:u_kf|pulse_i~q\) # ((\g_keys:3:u_kf|pulse_i~q\) # (\g_keys:2:u_kf|pulse_i~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|pulse_i~q\,
	datab => \g_keys:1:u_kf|pulse_i~q\,
	datac => \g_keys:3:u_kf|pulse_i~q\,
	datad => \g_keys:2:u_kf|pulse_i~q\,
	combout => \u_fsm|any_key~combout\);

-- Location: LCCOMB_X11_Y18_N4
\u_fsm|timer[2]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[2]~22_combout\ = (\u_fsm|timer\(2) & (\u_fsm|timer[1]~21\ $ (GND))) # (!\u_fsm|timer\(2) & (!\u_fsm|timer[1]~21\ & VCC))
-- \u_fsm|timer[2]~23\ = CARRY((\u_fsm|timer\(2) & !\u_fsm|timer[1]~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|timer\(2),
	datad => VCC,
	cin => \u_fsm|timer[1]~21\,
	combout => \u_fsm|timer[2]~22_combout\,
	cout => \u_fsm|timer[2]~23\);

-- Location: LCCOMB_X11_Y18_N6
\u_fsm|timer[3]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~24_combout\ = (\u_fsm|timer\(3) & (!\u_fsm|timer[2]~23\)) # (!\u_fsm|timer\(3) & ((\u_fsm|timer[2]~23\) # (GND)))
-- \u_fsm|timer[3]~25\ = CARRY((!\u_fsm|timer[2]~23\) # (!\u_fsm|timer\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(3),
	datad => VCC,
	cin => \u_fsm|timer[2]~23\,
	combout => \u_fsm|timer[3]~24_combout\,
	cout => \u_fsm|timer[3]~25\);

-- Location: FF_X11_Y18_N7
\u_fsm|timer[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[3]~24_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(3));

-- Location: LCCOMB_X11_Y18_N8
\u_fsm|timer[4]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[4]~26_combout\ = (\u_fsm|timer\(4) & (\u_fsm|timer[3]~25\ $ (GND))) # (!\u_fsm|timer\(4) & (!\u_fsm|timer[3]~25\ & VCC))
-- \u_fsm|timer[4]~27\ = CARRY((\u_fsm|timer\(4) & !\u_fsm|timer[3]~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|timer\(4),
	datad => VCC,
	cin => \u_fsm|timer[3]~25\,
	combout => \u_fsm|timer[4]~26_combout\,
	cout => \u_fsm|timer[4]~27\);

-- Location: FF_X11_Y18_N9
\u_fsm|timer[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[4]~26_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(4));

-- Location: LCCOMB_X11_Y18_N10
\u_fsm|timer[5]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[5]~28_combout\ = (\u_fsm|timer\(5) & (!\u_fsm|timer[4]~27\)) # (!\u_fsm|timer\(5) & ((\u_fsm|timer[4]~27\) # (GND)))
-- \u_fsm|timer[5]~29\ = CARRY((!\u_fsm|timer[4]~27\) # (!\u_fsm|timer\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(5),
	datad => VCC,
	cin => \u_fsm|timer[4]~27\,
	combout => \u_fsm|timer[5]~28_combout\,
	cout => \u_fsm|timer[5]~29\);

-- Location: FF_X11_Y18_N11
\u_fsm|timer[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[5]~28_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(5));

-- Location: LCCOMB_X11_Y18_N12
\u_fsm|timer[6]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[6]~30_combout\ = (\u_fsm|timer\(6) & (\u_fsm|timer[5]~29\ $ (GND))) # (!\u_fsm|timer\(6) & (!\u_fsm|timer[5]~29\ & VCC))
-- \u_fsm|timer[6]~31\ = CARRY((\u_fsm|timer\(6) & !\u_fsm|timer[5]~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(6),
	datad => VCC,
	cin => \u_fsm|timer[5]~29\,
	combout => \u_fsm|timer[6]~30_combout\,
	cout => \u_fsm|timer[6]~31\);

-- Location: FF_X11_Y18_N13
\u_fsm|timer[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[6]~30_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(6));

-- Location: LCCOMB_X11_Y18_N20
\u_fsm|Equal1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal1~0_combout\ = (!\u_fsm|timer\(6) & (!\u_fsm|timer\(1) & (!\u_fsm|timer\(4) & !\u_fsm|timer\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(6),
	datab => \u_fsm|timer\(1),
	datac => \u_fsm|timer\(4),
	datad => \u_fsm|timer\(5),
	combout => \u_fsm|Equal1~0_combout\);

-- Location: LCCOMB_X11_Y18_N14
\u_fsm|timer[7]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[7]~32_combout\ = \u_fsm|timer\(7) $ (\u_fsm|timer[6]~31\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|timer\(7),
	cin => \u_fsm|timer[6]~31\,
	combout => \u_fsm|timer[7]~32_combout\);

-- Location: FF_X11_Y18_N15
\u_fsm|timer[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[7]~32_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(7));

-- Location: LCCOMB_X11_Y18_N22
\u_fsm|Equal1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal1~1_combout\ = (\u_fsm|Equal1~0_combout\ & (!\u_fsm|timer\(2) & (!\u_fsm|timer\(7) & \u_fsm|timer\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal1~0_combout\,
	datab => \u_fsm|timer\(2),
	datac => \u_fsm|timer\(7),
	datad => \u_fsm|timer\(0),
	combout => \u_fsm|Equal1~1_combout\);

-- Location: LCCOMB_X16_Y20_N0
\u_clk|c_s[0]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[0]~11_combout\ = \u_clk|c_s\(0) $ (VCC)
-- \u_clk|c_s[0]~12\ = CARRY(\u_clk|c_s\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_s\(0),
	datad => VCC,
	combout => \u_clk|c_s[0]~11_combout\,
	cout => \u_clk|c_s[0]~12\);

-- Location: LCCOMB_X16_Y20_N24
\u_clk|c_s[7]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[7]~19_combout\ = (!\u_clk|Equal1~2_combout\) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~q\,
	datad => \u_clk|Equal1~2_combout\,
	combout => \u_clk|c_s[7]~19_combout\);

-- Location: FF_X16_Y20_N1
\u_clk|c_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[0]~11_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(0));

-- Location: LCCOMB_X16_Y20_N2
\u_clk|c_s[1]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[1]~13_combout\ = (\u_clk|c_s\(1) & (!\u_clk|c_s[0]~12\)) # (!\u_clk|c_s\(1) & ((\u_clk|c_s[0]~12\) # (GND)))
-- \u_clk|c_s[1]~14\ = CARRY((!\u_clk|c_s[0]~12\) # (!\u_clk|c_s\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_s\(1),
	datad => VCC,
	cin => \u_clk|c_s[0]~12\,
	combout => \u_clk|c_s[1]~13_combout\,
	cout => \u_clk|c_s[1]~14\);

-- Location: FF_X16_Y20_N3
\u_clk|c_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[1]~13_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(1));

-- Location: LCCOMB_X16_Y20_N4
\u_clk|c_s[2]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[2]~15_combout\ = (\u_clk|c_s\(2) & (\u_clk|c_s[1]~14\ $ (GND))) # (!\u_clk|c_s\(2) & (!\u_clk|c_s[1]~14\ & VCC))
-- \u_clk|c_s[2]~16\ = CARRY((\u_clk|c_s\(2) & !\u_clk|c_s[1]~14\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_s\(2),
	datad => VCC,
	cin => \u_clk|c_s[1]~14\,
	combout => \u_clk|c_s[2]~15_combout\,
	cout => \u_clk|c_s[2]~16\);

-- Location: FF_X16_Y20_N5
\u_clk|c_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[2]~15_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(2));

-- Location: LCCOMB_X16_Y20_N6
\u_clk|c_s[3]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[3]~17_combout\ = (\u_clk|c_s\(3) & (!\u_clk|c_s[2]~16\)) # (!\u_clk|c_s\(3) & ((\u_clk|c_s[2]~16\) # (GND)))
-- \u_clk|c_s[3]~18\ = CARRY((!\u_clk|c_s[2]~16\) # (!\u_clk|c_s\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_s\(3),
	datad => VCC,
	cin => \u_clk|c_s[2]~16\,
	combout => \u_clk|c_s[3]~17_combout\,
	cout => \u_clk|c_s[3]~18\);

-- Location: FF_X16_Y20_N7
\u_clk|c_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[3]~17_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(3));

-- Location: LCCOMB_X16_Y20_N28
\u_clk|Equal1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal1~0_combout\ = (\u_clk|c_s\(3)) # (((!\u_clk|c_s\(0)) # (!\u_clk|c_s\(2))) # (!\u_clk|c_s\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_s\(3),
	datab => \u_clk|c_s\(1),
	datac => \u_clk|c_s\(2),
	datad => \u_clk|c_s\(0),
	combout => \u_clk|Equal1~0_combout\);

-- Location: LCCOMB_X16_Y20_N8
\u_clk|c_s[4]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[4]~20_combout\ = (\u_clk|c_s\(4) & (\u_clk|c_s[3]~18\ $ (GND))) # (!\u_clk|c_s\(4) & (!\u_clk|c_s[3]~18\ & VCC))
-- \u_clk|c_s[4]~21\ = CARRY((\u_clk|c_s\(4) & !\u_clk|c_s[3]~18\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_s\(4),
	datad => VCC,
	cin => \u_clk|c_s[3]~18\,
	combout => \u_clk|c_s[4]~20_combout\,
	cout => \u_clk|c_s[4]~21\);

-- Location: FF_X16_Y20_N9
\u_clk|c_s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[4]~20_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(4));

-- Location: LCCOMB_X16_Y20_N10
\u_clk|c_s[5]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[5]~22_combout\ = (\u_clk|c_s\(5) & (!\u_clk|c_s[4]~21\)) # (!\u_clk|c_s\(5) & ((\u_clk|c_s[4]~21\) # (GND)))
-- \u_clk|c_s[5]~23\ = CARRY((!\u_clk|c_s[4]~21\) # (!\u_clk|c_s\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_s\(5),
	datad => VCC,
	cin => \u_clk|c_s[4]~21\,
	combout => \u_clk|c_s[5]~22_combout\,
	cout => \u_clk|c_s[5]~23\);

-- Location: FF_X16_Y20_N11
\u_clk|c_s[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[5]~22_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(5));

-- Location: LCCOMB_X16_Y20_N12
\u_clk|c_s[6]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[6]~24_combout\ = (\u_clk|c_s\(6) & (\u_clk|c_s[5]~23\ $ (GND))) # (!\u_clk|c_s\(6) & (!\u_clk|c_s[5]~23\ & VCC))
-- \u_clk|c_s[6]~25\ = CARRY((\u_clk|c_s\(6) & !\u_clk|c_s[5]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_s\(6),
	datad => VCC,
	cin => \u_clk|c_s[5]~23\,
	combout => \u_clk|c_s[6]~24_combout\,
	cout => \u_clk|c_s[6]~25\);

-- Location: FF_X16_Y20_N13
\u_clk|c_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[6]~24_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(6));

-- Location: LCCOMB_X16_Y20_N14
\u_clk|c_s[7]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[7]~26_combout\ = (\u_clk|c_s\(7) & (!\u_clk|c_s[6]~25\)) # (!\u_clk|c_s\(7) & ((\u_clk|c_s[6]~25\) # (GND)))
-- \u_clk|c_s[7]~27\ = CARRY((!\u_clk|c_s[6]~25\) # (!\u_clk|c_s\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_s\(7),
	datad => VCC,
	cin => \u_clk|c_s[6]~25\,
	combout => \u_clk|c_s[7]~26_combout\,
	cout => \u_clk|c_s[7]~27\);

-- Location: FF_X16_Y20_N15
\u_clk|c_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[7]~26_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(7));

-- Location: LCCOMB_X16_Y20_N16
\u_clk|c_s[8]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[8]~28_combout\ = (\u_clk|c_s\(8) & (\u_clk|c_s[7]~27\ $ (GND))) # (!\u_clk|c_s\(8) & (!\u_clk|c_s[7]~27\ & VCC))
-- \u_clk|c_s[8]~29\ = CARRY((\u_clk|c_s\(8) & !\u_clk|c_s[7]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_clk|c_s\(8),
	datad => VCC,
	cin => \u_clk|c_s[7]~27\,
	combout => \u_clk|c_s[8]~28_combout\,
	cout => \u_clk|c_s[8]~29\);

-- Location: FF_X16_Y20_N17
\u_clk|c_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[8]~28_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(8));

-- Location: LCCOMB_X16_Y20_N18
\u_clk|c_s[9]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|c_s[9]~30_combout\ = \u_clk|c_s[8]~29\ $ (\u_clk|c_s\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \u_clk|c_s\(9),
	cin => \u_clk|c_s[8]~29\,
	combout => \u_clk|c_s[9]~30_combout\);

-- Location: FF_X16_Y20_N19
\u_clk|c_s[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|c_s[9]~30_combout\,
	sclr => \u_clk|c_s[7]~19_combout\,
	ena => \u_clk|c_s[7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|c_s\(9));

-- Location: LCCOMB_X16_Y20_N26
\u_clk|Equal1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal1~1_combout\ = (((\u_clk|c_s\(4)) # (!\u_clk|c_s\(6))) # (!\u_clk|c_s\(7))) # (!\u_clk|c_s\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|c_s\(5),
	datab => \u_clk|c_s\(7),
	datac => \u_clk|c_s\(4),
	datad => \u_clk|c_s\(6),
	combout => \u_clk|Equal1~1_combout\);

-- Location: LCCOMB_X16_Y20_N20
\u_clk|Equal1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|Equal1~2_combout\ = (\u_clk|Equal1~0_combout\) # (((\u_clk|Equal1~1_combout\) # (!\u_clk|c_s\(8))) # (!\u_clk|c_s\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_clk|Equal1~0_combout\,
	datab => \u_clk|c_s\(9),
	datac => \u_clk|Equal1~1_combout\,
	datad => \u_clk|c_s\(8),
	combout => \u_clk|Equal1~2_combout\);

-- Location: LCCOMB_X16_Y21_N12
\u_clk|t_s~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_clk|t_s~0_combout\ = (!\u_clk|Equal1~2_combout\ & !\u_clk|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_clk|Equal1~2_combout\,
	datad => \u_clk|Equal0~4_combout\,
	combout => \u_clk|t_s~0_combout\);

-- Location: FF_X16_Y21_N13
\u_clk|t_s\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_clk|t_s~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_clk|t_s~q\);

-- Location: LCCOMB_X10_Y18_N24
\u_fsm|state~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~25_combout\ = (\u_fsm|timer\(3) & (\u_fsm|Equal1~1_combout\ & \u_clk|t_s~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(3),
	datab => \u_fsm|Equal1~1_combout\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|state~25_combout\);

-- Location: LCCOMB_X9_Y18_N18
\u_fsm|state~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~23_combout\ = (!\g_keys:1:u_kf|pulse_i~q\ & (!\u_fsm|opened~q\ & !\g_keys:2:u_kf|pulse_i~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:1:u_kf|pulse_i~q\,
	datac => \u_fsm|opened~q\,
	datad => \g_keys:2:u_kf|pulse_i~q\,
	combout => \u_fsm|state~23_combout\);

-- Location: LCCOMB_X13_Y19_N4
\u_fsm|hold[0]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[0]~12_combout\ = \u_fsm|hold\(0) $ (VCC)
-- \u_fsm|hold[0]~13\ = CARRY(\u_fsm|hold\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|hold\(0),
	datad => VCC,
	combout => \u_fsm|hold[0]~12_combout\,
	cout => \u_fsm|hold[0]~13\);

-- Location: LCCOMB_X13_Y19_N12
\u_fsm|hold[4]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[4]~22_combout\ = (\u_fsm|hold\(4) & (\u_fsm|hold[3]~21\ $ (GND))) # (!\u_fsm|hold\(4) & (!\u_fsm|hold[3]~21\ & VCC))
-- \u_fsm|hold[4]~23\ = CARRY((\u_fsm|hold\(4) & !\u_fsm|hold[3]~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(4),
	datad => VCC,
	cin => \u_fsm|hold[3]~21\,
	combout => \u_fsm|hold[4]~22_combout\,
	cout => \u_fsm|hold[4]~23\);

-- Location: LCCOMB_X13_Y19_N14
\u_fsm|hold[5]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[5]~24_combout\ = (\u_fsm|hold\(5) & (!\u_fsm|hold[4]~23\)) # (!\u_fsm|hold\(5) & ((\u_fsm|hold[4]~23\) # (GND)))
-- \u_fsm|hold[5]~25\ = CARRY((!\u_fsm|hold[4]~23\) # (!\u_fsm|hold\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|hold\(5),
	datad => VCC,
	cin => \u_fsm|hold[4]~23\,
	combout => \u_fsm|hold[5]~24_combout\,
	cout => \u_fsm|hold[5]~25\);

-- Location: LCCOMB_X9_Y19_N10
\u_fsm|process_1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|process_1~0_combout\ = (\g_keys:0:u_kf|stable~q\ & \g_keys:3:u_kf|stable~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \g_keys:3:u_kf|stable~q\,
	combout => \u_fsm|process_1~0_combout\);

-- Location: LCCOMB_X9_Y19_N2
\u_fsm|hold[5]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[5]~15_combout\ = ((\u_fsm|state.S_UNLOCKED~q\ & ((\u_clk|t_ms~q\) # (!\u_fsm|process_1~0_combout\)))) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|process_1~0_combout\,
	datab => \u_fsm|state.S_UNLOCKED~q\,
	datac => \rst~q\,
	datad => \u_clk|t_ms~q\,
	combout => \u_fsm|hold[5]~15_combout\);

-- Location: FF_X13_Y19_N15
\u_fsm|hold[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[5]~24_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(5));

-- Location: LCCOMB_X13_Y19_N16
\u_fsm|hold[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[6]~26_combout\ = (\u_fsm|hold\(6) & (\u_fsm|hold[5]~25\ $ (GND))) # (!\u_fsm|hold\(6) & (!\u_fsm|hold[5]~25\ & VCC))
-- \u_fsm|hold[6]~27\ = CARRY((\u_fsm|hold\(6) & !\u_fsm|hold[5]~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|hold\(6),
	datad => VCC,
	cin => \u_fsm|hold[5]~25\,
	combout => \u_fsm|hold[6]~26_combout\,
	cout => \u_fsm|hold[6]~27\);

-- Location: FF_X13_Y19_N17
\u_fsm|hold[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[6]~26_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(6));

-- Location: LCCOMB_X13_Y19_N18
\u_fsm|hold[7]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[7]~28_combout\ = (\u_fsm|hold\(7) & (!\u_fsm|hold[6]~27\)) # (!\u_fsm|hold\(7) & ((\u_fsm|hold[6]~27\) # (GND)))
-- \u_fsm|hold[7]~29\ = CARRY((!\u_fsm|hold[6]~27\) # (!\u_fsm|hold\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|hold\(7),
	datad => VCC,
	cin => \u_fsm|hold[6]~27\,
	combout => \u_fsm|hold[7]~28_combout\,
	cout => \u_fsm|hold[7]~29\);

-- Location: FF_X13_Y19_N19
\u_fsm|hold[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[7]~28_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(7));

-- Location: LCCOMB_X13_Y19_N20
\u_fsm|hold[8]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[8]~30_combout\ = (\u_fsm|hold\(8) & (\u_fsm|hold[7]~29\ $ (GND))) # (!\u_fsm|hold\(8) & (!\u_fsm|hold[7]~29\ & VCC))
-- \u_fsm|hold[8]~31\ = CARRY((\u_fsm|hold\(8) & !\u_fsm|hold[7]~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|hold\(8),
	datad => VCC,
	cin => \u_fsm|hold[7]~29\,
	combout => \u_fsm|hold[8]~30_combout\,
	cout => \u_fsm|hold[8]~31\);

-- Location: FF_X13_Y19_N21
\u_fsm|hold[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[8]~30_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(8));

-- Location: LCCOMB_X13_Y19_N22
\u_fsm|hold[9]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[9]~32_combout\ = (\u_fsm|hold\(9) & (!\u_fsm|hold[8]~31\)) # (!\u_fsm|hold\(9) & ((\u_fsm|hold[8]~31\) # (GND)))
-- \u_fsm|hold[9]~33\ = CARRY((!\u_fsm|hold[8]~31\) # (!\u_fsm|hold\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(9),
	datad => VCC,
	cin => \u_fsm|hold[8]~31\,
	combout => \u_fsm|hold[9]~32_combout\,
	cout => \u_fsm|hold[9]~33\);

-- Location: FF_X13_Y19_N23
\u_fsm|hold[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[9]~32_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(9));

-- Location: LCCOMB_X13_Y19_N24
\u_fsm|hold[10]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[10]~34_combout\ = (\u_fsm|hold\(10) & (\u_fsm|hold[9]~33\ $ (GND))) # (!\u_fsm|hold\(10) & (!\u_fsm|hold[9]~33\ & VCC))
-- \u_fsm|hold[10]~35\ = CARRY((\u_fsm|hold\(10) & !\u_fsm|hold[9]~33\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|hold\(10),
	datad => VCC,
	cin => \u_fsm|hold[9]~33\,
	combout => \u_fsm|hold[10]~34_combout\,
	cout => \u_fsm|hold[10]~35\);

-- Location: FF_X13_Y19_N25
\u_fsm|hold[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[10]~34_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(10));

-- Location: LCCOMB_X13_Y19_N26
\u_fsm|hold[11]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[11]~36_combout\ = \u_fsm|hold\(11) $ (\u_fsm|hold[10]~35\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(11),
	cin => \u_fsm|hold[10]~35\,
	combout => \u_fsm|hold[11]~36_combout\);

-- Location: FF_X13_Y19_N27
\u_fsm|hold[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[11]~36_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(11));

-- Location: LCCOMB_X13_Y19_N28
\u_fsm|Equal3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal3~2_combout\ = (!\u_fsm|hold\(11) & (\u_fsm|hold\(10) & (\u_fsm|hold\(9) & \u_fsm|hold\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(11),
	datab => \u_fsm|hold\(10),
	datac => \u_fsm|hold\(9),
	datad => \u_fsm|hold\(8),
	combout => \u_fsm|Equal3~2_combout\);

-- Location: LCCOMB_X13_Y19_N0
\u_fsm|Equal3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal3~0_combout\ = (\u_fsm|hold\(3) & (\u_fsm|hold\(2) & (\u_fsm|hold\(0) & \u_fsm|hold\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(3),
	datab => \u_fsm|hold\(2),
	datac => \u_fsm|hold\(0),
	datad => \u_fsm|hold\(1),
	combout => \u_fsm|Equal3~0_combout\);

-- Location: LCCOMB_X9_Y19_N24
\u_fsm|state~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~28_combout\ = (\rst~q\ & (\g_keys:0:u_kf|stable~q\ & \g_keys:3:u_kf|stable~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst~q\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \g_keys:3:u_kf|stable~q\,
	combout => \u_fsm|state~28_combout\);

-- Location: LCCOMB_X12_Y19_N6
\u_fsm|hold[5]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[5]~14_combout\ = ((\u_fsm|Equal3~1_combout\ & (\u_fsm|Equal3~2_combout\ & \u_fsm|Equal3~0_combout\))) # (!\u_fsm|state~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal3~1_combout\,
	datab => \u_fsm|Equal3~2_combout\,
	datac => \u_fsm|Equal3~0_combout\,
	datad => \u_fsm|state~28_combout\,
	combout => \u_fsm|hold[5]~14_combout\);

-- Location: FF_X13_Y19_N5
\u_fsm|hold[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[0]~12_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(0));

-- Location: LCCOMB_X13_Y19_N6
\u_fsm|hold[1]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[1]~16_combout\ = (\u_fsm|hold\(1) & (!\u_fsm|hold[0]~13\)) # (!\u_fsm|hold\(1) & ((\u_fsm|hold[0]~13\) # (GND)))
-- \u_fsm|hold[1]~17\ = CARRY((!\u_fsm|hold[0]~13\) # (!\u_fsm|hold\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(1),
	datad => VCC,
	cin => \u_fsm|hold[0]~13\,
	combout => \u_fsm|hold[1]~16_combout\,
	cout => \u_fsm|hold[1]~17\);

-- Location: FF_X13_Y19_N7
\u_fsm|hold[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[1]~16_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(1));

-- Location: LCCOMB_X13_Y19_N8
\u_fsm|hold[2]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[2]~18_combout\ = (\u_fsm|hold\(2) & (\u_fsm|hold[1]~17\ $ (GND))) # (!\u_fsm|hold\(2) & (!\u_fsm|hold[1]~17\ & VCC))
-- \u_fsm|hold[2]~19\ = CARRY((\u_fsm|hold\(2) & !\u_fsm|hold[1]~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|hold\(2),
	datad => VCC,
	cin => \u_fsm|hold[1]~17\,
	combout => \u_fsm|hold[2]~18_combout\,
	cout => \u_fsm|hold[2]~19\);

-- Location: FF_X13_Y19_N9
\u_fsm|hold[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[2]~18_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(2));

-- Location: LCCOMB_X13_Y19_N10
\u_fsm|hold[3]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|hold[3]~20_combout\ = (\u_fsm|hold\(3) & (!\u_fsm|hold[2]~19\)) # (!\u_fsm|hold\(3) & ((\u_fsm|hold[2]~19\) # (GND)))
-- \u_fsm|hold[3]~21\ = CARRY((!\u_fsm|hold[2]~19\) # (!\u_fsm|hold\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(3),
	datad => VCC,
	cin => \u_fsm|hold[2]~19\,
	combout => \u_fsm|hold[3]~20_combout\,
	cout => \u_fsm|hold[3]~21\);

-- Location: FF_X13_Y19_N11
\u_fsm|hold[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[3]~20_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(3));

-- Location: FF_X13_Y19_N13
\u_fsm|hold[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|hold[4]~22_combout\,
	sclr => \u_fsm|hold[5]~14_combout\,
	ena => \u_fsm|hold[5]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|hold\(4));

-- Location: LCCOMB_X13_Y19_N30
\u_fsm|Equal3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal3~1_combout\ = (!\u_fsm|hold\(4) & (\u_fsm|hold\(7) & (!\u_fsm|hold\(5) & \u_fsm|hold\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|hold\(4),
	datab => \u_fsm|hold\(7),
	datac => \u_fsm|hold\(5),
	datad => \u_fsm|hold\(6),
	combout => \u_fsm|Equal3~1_combout\);

-- Location: LCCOMB_X12_Y19_N0
\u_fsm|Equal3~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal3~3_combout\ = (\u_fsm|Equal3~1_combout\ & (\u_fsm|Equal3~2_combout\ & \u_fsm|Equal3~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal3~1_combout\,
	datab => \u_fsm|Equal3~2_combout\,
	datac => \u_fsm|Equal3~0_combout\,
	combout => \u_fsm|Equal3~3_combout\);

-- Location: LCCOMB_X9_Y19_N8
\u_fsm|state~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~52_combout\ = (\u_fsm|Equal3~3_combout\ & (\u_clk|t_ms~q\ & (\g_keys:0:u_kf|stable~q\ & \g_keys:3:u_kf|stable~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal3~3_combout\,
	datab => \u_clk|t_ms~q\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \g_keys:3:u_kf|stable~q\,
	combout => \u_fsm|state~52_combout\);

-- Location: LCCOMB_X9_Y19_N28
\u_fsm|Selector19~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector19~2_combout\ = (!\u_door|stable~q\ & ((!\g_keys:3:u_kf|stable~q\) # (!\g_keys:0:u_kf|stable~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_door|stable~q\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \g_keys:3:u_kf|stable~q\,
	combout => \u_fsm|Selector19~2_combout\);

-- Location: LCCOMB_X9_Y19_N26
\u_fsm|state~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~27_combout\ = (\u_fsm|state.S_UNLOCKED~q\ & ((\u_fsm|state~52_combout\) # ((!\u_fsm|state~23_combout\ & \u_fsm|Selector19~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~23_combout\,
	datab => \u_fsm|state.S_UNLOCKED~q\,
	datac => \u_fsm|state~52_combout\,
	datad => \u_fsm|Selector19~2_combout\,
	combout => \u_fsm|state~27_combout\);

-- Location: LCCOMB_X9_Y20_N28
\u_fsm|state~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~39_combout\ = (\u_fsm|state~27_combout\ & ((\u_fsm|state~28_combout\) # ((\u_fsm|state.S_NEW1~q\ & !\u_fsm|state~38_combout\)))) # (!\u_fsm|state~27_combout\ & (((\u_fsm|state.S_NEW1~q\ & !\u_fsm|state~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~27_combout\,
	datab => \u_fsm|state~28_combout\,
	datac => \u_fsm|state.S_NEW1~q\,
	datad => \u_fsm|state~38_combout\,
	combout => \u_fsm|state~39_combout\);

-- Location: FF_X9_Y20_N29
\u_fsm|state.S_NEW1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|state~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_NEW1~q\);

-- Location: LCCOMB_X8_Y19_N0
\u_fsm|count[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|count[1]~0_combout\ = (!\u_fsm|state.S_ENTERING~q\ & (!\u_fsm|state.S_NEW2~q\ & !\u_fsm|state.S_NEW1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_ENTERING~q\,
	datac => \u_fsm|state.S_NEW2~q\,
	datad => \u_fsm|state.S_NEW1~q\,
	combout => \u_fsm|count[1]~0_combout\);

-- Location: LCCOMB_X8_Y19_N28
\u_fsm|count[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|count[1]~1_combout\ = (\u_fsm|any_key~combout\ & (!\u_fsm|count[1]~0_combout\ & (\u_fsm|Equal0~0_combout\ & \rst~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|count[1]~0_combout\,
	datac => \u_fsm|Equal0~0_combout\,
	datad => \rst~q\,
	combout => \u_fsm|count[1]~1_combout\);

-- Location: LCCOMB_X10_Y19_N24
\u_fsm|state~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~26_combout\ = (\u_fsm|state.S_NEW2~q\ & (\rst~q\ & (\u_fsm|any_key~combout\ & !\u_fsm|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEW2~q\,
	datab => \rst~q\,
	datac => \u_fsm|any_key~combout\,
	datad => \u_fsm|Equal0~0_combout\,
	combout => \u_fsm|state~26_combout\);

-- Location: FF_X10_Y19_N25
\u_fsm|state.S_NEWCHK\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|state~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_NEWCHK~q\);

-- Location: LCCOMB_X10_Y19_N22
\u_fsm|timer~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer~8_combout\ = (!\u_fsm|state.S_CHECK~q\ & (!\u_fsm|state.S_NEWCHK~q\ & \rst~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_CHECK~q\,
	datab => \u_fsm|state.S_NEWCHK~q\,
	datac => \rst~q\,
	combout => \u_fsm|timer~8_combout\);

-- Location: LCCOMB_X8_Y19_N20
\u_fsm|count~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|count~2_combout\ = (\u_fsm|count[1]~1_combout\ & (((!\u_fsm|count\(0))))) # (!\u_fsm|count[1]~1_combout\ & (!\u_fsm|state.S_LOCKED~q\ & ((\u_fsm|timer~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKED~q\,
	datab => \u_fsm|count[1]~1_combout\,
	datac => \u_fsm|count\(0),
	datad => \u_fsm|timer~8_combout\,
	combout => \u_fsm|count~2_combout\);

-- Location: LCCOMB_X9_Y19_N22
\u_fsm|count[1]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|count[1]~3_combout\ = ((!\u_fsm|state.S_UNLOCKED~q\ & (!\u_fsm|count[1]~0_combout\ & !\u_fsm|state~25_combout\))) # (!\u_fsm|state.S_LOCKED~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKED~q\,
	datab => \u_fsm|state.S_UNLOCKED~q\,
	datac => \u_fsm|count[1]~0_combout\,
	datad => \u_fsm|state~25_combout\,
	combout => \u_fsm|count[1]~3_combout\);

-- Location: LCCOMB_X9_Y18_N4
\u_fsm|code[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|code[1]~1_combout\ = (!\g_keys:0:u_kf|pulse_i~q\ & !\g_keys:1:u_kf|pulse_i~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|pulse_i~q\,
	datad => \g_keys:1:u_kf|pulse_i~q\,
	combout => \u_fsm|code[1]~1_combout\);

-- Location: LCCOMB_X7_Y19_N4
\u_fsm|entered[2][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[2][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|entered[2][1]~feeder_combout\);

-- Location: LCCOMB_X8_Y19_N26
\u_fsm|entered[1][1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[1][1]~4_combout\ = (\u_fsm|any_key~combout\ & (\rst~q\ & ((\u_fsm|state.S_NEW2~q\) # (\u_fsm|state.S_ENTERING~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|state.S_NEW2~q\,
	datac => \u_fsm|state.S_ENTERING~q\,
	datad => \rst~q\,
	combout => \u_fsm|entered[1][1]~4_combout\);

-- Location: LCCOMB_X8_Y19_N8
\u_fsm|entered[2][1]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[2][1]~5_combout\ = (\u_fsm|count\(1) & (\u_fsm|entered[1][1]~4_combout\ & !\u_fsm|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|entered[1][1]~4_combout\,
	datad => \u_fsm|count\(0),
	combout => \u_fsm|entered[2][1]~5_combout\);

-- Location: FF_X7_Y19_N5
\u_fsm|entered[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[2][1]~feeder_combout\,
	ena => \u_fsm|entered[2][1]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[2][1]~q\);

-- Location: LCCOMB_X7_Y19_N12
\u_fsm|new_pw[2][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[2][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|new_pw[2][1]~feeder_combout\);

-- Location: LCCOMB_X8_Y19_N22
\u_fsm|new_pw[3][1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[3][1]~1_combout\ = (\u_fsm|state.S_NEW1~q\ & (\rst~q\ & \u_fsm|any_key~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEW1~q\,
	datac => \rst~q\,
	datad => \u_fsm|any_key~combout\,
	combout => \u_fsm|new_pw[3][1]~1_combout\);

-- Location: LCCOMB_X8_Y19_N24
\u_fsm|new_pw[2][1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[2][1]~2_combout\ = (\u_fsm|count\(1) & (\u_fsm|new_pw[3][1]~1_combout\ & !\u_fsm|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|new_pw[3][1]~1_combout\,
	datad => \u_fsm|count\(0),
	combout => \u_fsm|new_pw[2][1]~2_combout\);

-- Location: FF_X7_Y19_N13
\u_fsm|new_pw[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|new_pw[2][1]~feeder_combout\,
	ena => \u_fsm|new_pw[2][1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[2][1]~q\);

-- Location: LCCOMB_X9_Y18_N2
\u_fsm|code[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|code[0]~0_combout\ = (!\g_keys:0:u_kf|pulse_i~q\ & ((\g_keys:1:u_kf|pulse_i~q\) # (!\g_keys:2:u_kf|pulse_i~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \g_keys:0:u_kf|pulse_i~q\,
	datab => \g_keys:1:u_kf|pulse_i~q\,
	datad => \g_keys:2:u_kf|pulse_i~q\,
	combout => \u_fsm|code[0]~0_combout\);

-- Location: LCCOMB_X7_Y19_N6
\u_fsm|entered[2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[2][0]~feeder_combout\ = \u_fsm|code[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[0]~0_combout\,
	combout => \u_fsm|entered[2][0]~feeder_combout\);

-- Location: FF_X7_Y19_N7
\u_fsm|entered[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[2][0]~feeder_combout\,
	ena => \u_fsm|entered[2][1]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[2][0]~q\);

-- Location: LCCOMB_X7_Y19_N26
\u_fsm|new_pw[2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[2][0]~feeder_combout\ = \u_fsm|code[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[0]~0_combout\,
	combout => \u_fsm|new_pw[2][0]~feeder_combout\);

-- Location: FF_X7_Y19_N27
\u_fsm|new_pw[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|new_pw[2][0]~feeder_combout\,
	ena => \u_fsm|new_pw[2][1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[2][0]~q\);

-- Location: LCCOMB_X7_Y23_N12
\u_fsm|Equal8~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal8~1_combout\ = (\u_fsm|entered[2][1]~q\ & (\u_fsm|new_pw[2][1]~q\ & (\u_fsm|entered[2][0]~q\ $ (!\u_fsm|new_pw[2][0]~q\)))) # (!\u_fsm|entered[2][1]~q\ & (!\u_fsm|new_pw[2][1]~q\ & (\u_fsm|entered[2][0]~q\ $ (!\u_fsm|new_pw[2][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|entered[2][1]~q\,
	datab => \u_fsm|new_pw[2][1]~q\,
	datac => \u_fsm|entered[2][0]~q\,
	datad => \u_fsm|new_pw[2][0]~q\,
	combout => \u_fsm|Equal8~1_combout\);

-- Location: LCCOMB_X8_Y19_N4
\u_fsm|new_pw[0][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[0][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|new_pw[0][1]~feeder_combout\);

-- Location: LCCOMB_X8_Y19_N16
\u_fsm|new_pw[0][1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[0][1]~4_combout\ = (!\u_fsm|count\(1) & (\u_fsm|new_pw[3][1]~1_combout\ & !\u_fsm|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|new_pw[3][1]~1_combout\,
	datad => \u_fsm|count\(0),
	combout => \u_fsm|new_pw[0][1]~4_combout\);

-- Location: FF_X8_Y19_N5
\u_fsm|new_pw[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|new_pw[0][1]~feeder_combout\,
	ena => \u_fsm|new_pw[0][1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[0][1]~q\);

-- Location: FF_X8_Y19_N7
\u_fsm|new_pw[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_fsm|code[0]~0_combout\,
	sload => VCC,
	ena => \u_fsm|new_pw[0][1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[0][0]~q\);

-- Location: LCCOMB_X10_Y19_N18
\u_fsm|entered[0][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[0][0]~feeder_combout\ = \u_fsm|code[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[0]~0_combout\,
	combout => \u_fsm|entered[0][0]~feeder_combout\);

-- Location: LCCOMB_X8_Y19_N12
\u_fsm|entered[0][1]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[0][1]~7_combout\ = (\u_fsm|state.S_LOCKED~q\ & ((\u_fsm|count\(1)) # (\u_fsm|count\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|count\(0),
	combout => \u_fsm|entered[0][1]~7_combout\);

-- Location: LCCOMB_X8_Y19_N2
\u_fsm|entered[0][1]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[0][1]~8_combout\ = ((\u_fsm|entered[0][1]~7_combout\) # ((!\u_fsm|state.S_NEW2~q\ & !\u_fsm|state.S_ENTERING~q\))) # (!\u_fsm|any_key~combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|state.S_NEW2~q\,
	datac => \u_fsm|state.S_ENTERING~q\,
	datad => \u_fsm|entered[0][1]~7_combout\,
	combout => \u_fsm|entered[0][1]~8_combout\);

-- Location: LCCOMB_X9_Y19_N14
\u_fsm|entered[0][1]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[0][1]~10_combout\ = (\rst~q\ & (((!\u_fsm|state.S_LOCKED~q\ & \u_fsm|any_key~combout\)) # (!\u_fsm|entered[0][1]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|entered[0][1]~8_combout\,
	datab => \rst~q\,
	datac => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|any_key~combout\,
	combout => \u_fsm|entered[0][1]~10_combout\);

-- Location: FF_X10_Y19_N19
\u_fsm|entered[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[0][0]~feeder_combout\,
	ena => \u_fsm|entered[0][1]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[0][0]~q\);

-- Location: LCCOMB_X10_Y19_N28
\u_fsm|entered[0][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[0][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|entered[0][1]~feeder_combout\);

-- Location: FF_X10_Y19_N29
\u_fsm|entered[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[0][1]~feeder_combout\,
	ena => \u_fsm|entered[0][1]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[0][1]~q\);

-- Location: LCCOMB_X8_Y23_N24
\u_fsm|Equal8~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal8~3_combout\ = (\u_fsm|new_pw[0][1]~q\ & (\u_fsm|entered[0][1]~q\ & (\u_fsm|new_pw[0][0]~q\ $ (!\u_fsm|entered[0][0]~q\)))) # (!\u_fsm|new_pw[0][1]~q\ & (!\u_fsm|entered[0][1]~q\ & (\u_fsm|new_pw[0][0]~q\ $ (!\u_fsm|entered[0][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|new_pw[0][1]~q\,
	datab => \u_fsm|new_pw[0][0]~q\,
	datac => \u_fsm|entered[0][0]~q\,
	datad => \u_fsm|entered[0][1]~q\,
	combout => \u_fsm|Equal8~3_combout\);

-- Location: LCCOMB_X7_Y23_N14
\u_fsm|new_pw[3][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[3][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|new_pw[3][1]~feeder_combout\);

-- Location: LCCOMB_X10_Y22_N18
\u_fsm|LessThan5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan5~1_combout\ = (\u_fsm|count\(0) & \u_fsm|count\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(0),
	datad => \u_fsm|count\(1),
	combout => \u_fsm|LessThan5~1_combout\);

-- Location: LCCOMB_X10_Y22_N2
\u_fsm|new_pw[3][1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[3][1]~0_combout\ = (\rst~q\ & (\u_fsm|state.S_NEW1~q\ & (\u_fsm|any_key~combout\ & \u_fsm|LessThan5~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~q\,
	datab => \u_fsm|state.S_NEW1~q\,
	datac => \u_fsm|any_key~combout\,
	datad => \u_fsm|LessThan5~1_combout\,
	combout => \u_fsm|new_pw[3][1]~0_combout\);

-- Location: FF_X7_Y23_N15
\u_fsm|new_pw[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|new_pw[3][1]~feeder_combout\,
	ena => \u_fsm|new_pw[3][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[3][1]~q\);

-- Location: LCCOMB_X7_Y23_N24
\u_fsm|new_pw[3][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[3][0]~feeder_combout\ = \u_fsm|code[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[0]~0_combout\,
	combout => \u_fsm|new_pw[3][0]~feeder_combout\);

-- Location: FF_X7_Y23_N25
\u_fsm|new_pw[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|new_pw[3][0]~feeder_combout\,
	ena => \u_fsm|new_pw[3][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[3][0]~q\);

-- Location: LCCOMB_X8_Y23_N22
\u_fsm|entered[3][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[3][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|entered[3][1]~feeder_combout\);

-- Location: LCCOMB_X8_Y19_N14
\u_fsm|entered[3][1]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[3][1]~9_combout\ = (\u_fsm|count\(1) & (\u_fsm|entered[1][1]~4_combout\ & \u_fsm|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|entered[1][1]~4_combout\,
	datad => \u_fsm|count\(0),
	combout => \u_fsm|entered[3][1]~9_combout\);

-- Location: FF_X8_Y23_N23
\u_fsm|entered[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[3][1]~feeder_combout\,
	ena => \u_fsm|entered[3][1]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[3][1]~q\);

-- Location: LCCOMB_X8_Y23_N0
\u_fsm|entered[3][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[3][0]~feeder_combout\ = \u_fsm|code[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|code[0]~0_combout\,
	combout => \u_fsm|entered[3][0]~feeder_combout\);

-- Location: FF_X8_Y23_N1
\u_fsm|entered[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[3][0]~feeder_combout\,
	ena => \u_fsm|entered[3][1]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[3][0]~q\);

-- Location: LCCOMB_X8_Y23_N8
\u_fsm|Equal8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal8~0_combout\ = (\u_fsm|new_pw[3][1]~q\ & (\u_fsm|entered[3][1]~q\ & (\u_fsm|new_pw[3][0]~q\ $ (!\u_fsm|entered[3][0]~q\)))) # (!\u_fsm|new_pw[3][1]~q\ & (!\u_fsm|entered[3][1]~q\ & (\u_fsm|new_pw[3][0]~q\ $ (!\u_fsm|entered[3][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|new_pw[3][1]~q\,
	datab => \u_fsm|new_pw[3][0]~q\,
	datac => \u_fsm|entered[3][1]~q\,
	datad => \u_fsm|entered[3][0]~q\,
	combout => \u_fsm|Equal8~0_combout\);

-- Location: LCCOMB_X9_Y23_N2
\u_fsm|entered[1][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[1][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|entered[1][1]~feeder_combout\);

-- Location: LCCOMB_X8_Y19_N18
\u_fsm|entered[1][1]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[1][1]~6_combout\ = (!\u_fsm|count\(1) & (\u_fsm|entered[1][1]~4_combout\ & \u_fsm|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|entered[1][1]~4_combout\,
	datad => \u_fsm|count\(0),
	combout => \u_fsm|entered[1][1]~6_combout\);

-- Location: FF_X9_Y23_N3
\u_fsm|entered[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[1][1]~feeder_combout\,
	ena => \u_fsm|entered[1][1]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[1][1]~q\);

-- Location: LCCOMB_X9_Y23_N28
\u_fsm|entered[1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|entered[1][0]~feeder_combout\ = \u_fsm|code[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|code[0]~0_combout\,
	combout => \u_fsm|entered[1][0]~feeder_combout\);

-- Location: FF_X9_Y23_N29
\u_fsm|entered[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|entered[1][0]~feeder_combout\,
	ena => \u_fsm|entered[1][1]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|entered[1][0]~q\);

-- Location: LCCOMB_X9_Y23_N30
\u_fsm|new_pw[1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[1][0]~feeder_combout\ = \u_fsm|code[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|code[0]~0_combout\,
	combout => \u_fsm|new_pw[1][0]~feeder_combout\);

-- Location: LCCOMB_X8_Y19_N30
\u_fsm|new_pw[1][1]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[1][1]~3_combout\ = (!\u_fsm|count\(1) & (\u_fsm|new_pw[3][1]~1_combout\ & \u_fsm|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|new_pw[3][1]~1_combout\,
	datad => \u_fsm|count\(0),
	combout => \u_fsm|new_pw[1][1]~3_combout\);

-- Location: FF_X9_Y23_N31
\u_fsm|new_pw[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|new_pw[1][0]~feeder_combout\,
	ena => \u_fsm|new_pw[1][1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[1][0]~q\);

-- Location: LCCOMB_X9_Y23_N4
\u_fsm|new_pw[1][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|new_pw[1][1]~feeder_combout\ = \u_fsm|code[1]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|code[1]~1_combout\,
	combout => \u_fsm|new_pw[1][1]~feeder_combout\);

-- Location: FF_X9_Y23_N5
\u_fsm|new_pw[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|new_pw[1][1]~feeder_combout\,
	ena => \u_fsm|new_pw[1][1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|new_pw[1][1]~q\);

-- Location: LCCOMB_X8_Y23_N18
\u_fsm|Equal8~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal8~2_combout\ = (\u_fsm|entered[1][1]~q\ & (\u_fsm|new_pw[1][1]~q\ & (\u_fsm|entered[1][0]~q\ $ (!\u_fsm|new_pw[1][0]~q\)))) # (!\u_fsm|entered[1][1]~q\ & (!\u_fsm|new_pw[1][1]~q\ & (\u_fsm|entered[1][0]~q\ $ (!\u_fsm|new_pw[1][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|entered[1][1]~q\,
	datab => \u_fsm|entered[1][0]~q\,
	datac => \u_fsm|new_pw[1][0]~q\,
	datad => \u_fsm|new_pw[1][1]~q\,
	combout => \u_fsm|Equal8~2_combout\);

-- Location: LCCOMB_X8_Y23_N26
\u_fsm|Equal8~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal8~4_combout\ = (\u_fsm|Equal8~1_combout\ & (\u_fsm|Equal8~3_combout\ & (\u_fsm|Equal8~0_combout\ & \u_fsm|Equal8~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal8~1_combout\,
	datab => \u_fsm|Equal8~3_combout\,
	datac => \u_fsm|Equal8~0_combout\,
	datad => \u_fsm|Equal8~2_combout\,
	combout => \u_fsm|Equal8~4_combout\);

-- Location: LCCOMB_X8_Y20_N12
\u_fsm|pw[0][1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|pw[0][1]~0_combout\ = (\u_fsm|state.S_NEWCHK~q\ & (\u_fsm|Equal8~4_combout\ & \rst~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEWCHK~q\,
	datab => \u_fsm|Equal8~4_combout\,
	datad => \rst~q\,
	combout => \u_fsm|pw[0][1]~0_combout\);

-- Location: LCCOMB_X8_Y20_N4
\u_fsm|state.S_SAVED~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state.S_SAVED~feeder_combout\ = \u_fsm|pw[0][1]~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|pw[0][1]~0_combout\,
	combout => \u_fsm|state.S_SAVED~feeder_combout\);

-- Location: LCCOMB_X9_Y18_N6
\u_fsm|Selector19~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector19~5_combout\ = (\u_fsm|Selector19~3_combout\ & ((\u_fsm|opened~q\) # ((\g_keys:1:u_kf|pulse_i~q\) # (\g_keys:2:u_kf|pulse_i~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|opened~q\,
	datab => \g_keys:1:u_kf|pulse_i~q\,
	datac => \u_fsm|Selector19~3_combout\,
	datad => \g_keys:2:u_kf|pulse_i~q\,
	combout => \u_fsm|Selector19~5_combout\);

-- Location: LCCOMB_X9_Y20_N10
\u_fsm|state~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~30_combout\ = ((!\u_fsm|state.S_NEW1~q\ & (!\u_fsm|state.S_NEW2~q\ & !\u_fsm|state.S_ENTERING~q\))) # (!\u_fsm|any_key~combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|state.S_NEW1~q\,
	datac => \u_fsm|state.S_NEW2~q\,
	datad => \u_fsm|state.S_ENTERING~q\,
	combout => \u_fsm|state~30_combout\);

-- Location: LCCOMB_X9_Y20_N26
\u_fsm|state~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~29_combout\ = (\u_fsm|state.S_UNLOCKED~q\ & (((\u_fsm|process_1~0_combout\) # (\u_door|stable~q\)) # (!\u_fsm|state~23_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_UNLOCKED~q\,
	datab => \u_fsm|state~23_combout\,
	datac => \u_fsm|process_1~0_combout\,
	datad => \u_door|stable~q\,
	combout => \u_fsm|state~29_combout\);

-- Location: LCCOMB_X9_Y20_N14
\u_fsm|state~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~44_combout\ = (\u_fsm|state~29_combout\ & (\u_fsm|process_1~0_combout\ & (\u_clk|t_ms~q\))) # (!\u_fsm|state~29_combout\ & (((\u_clk|t_s~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~29_combout\,
	datab => \u_fsm|process_1~0_combout\,
	datac => \u_clk|t_ms~q\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|state~44_combout\);

-- Location: LCCOMB_X10_Y18_N22
\u_fsm|state~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~32_combout\ = (\u_fsm|Equal1~1_combout\ & ((\u_fsm|timer\(3) & (!\u_fsm|count[1]~0_combout\)) # (!\u_fsm|timer\(3) & ((!\u_fsm|Selector40~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(3),
	datab => \u_fsm|Equal1~1_combout\,
	datac => \u_fsm|count[1]~0_combout\,
	datad => \u_fsm|Selector40~0_combout\,
	combout => \u_fsm|state~32_combout\);

-- Location: LCCOMB_X10_Y18_N20
\u_fsm|state~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~33_combout\ = (!\u_fsm|count[1]~0_combout\ & ((\u_fsm|any_key~combout\ & ((!\u_fsm|Equal0~0_combout\))) # (!\u_fsm|any_key~combout\ & (\u_fsm|state~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~32_combout\,
	datab => \u_fsm|any_key~combout\,
	datac => \u_fsm|count[1]~0_combout\,
	datad => \u_fsm|Equal0~0_combout\,
	combout => \u_fsm|state~33_combout\);

-- Location: LCCOMB_X10_Y18_N18
\u_fsm|state~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~34_combout\ = (!\u_fsm|state.S_LOCKOUT~q\ & ((\u_fsm|state~33_combout\) # ((\u_fsm|state~32_combout\ & !\u_fsm|Selector40~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~32_combout\,
	datab => \u_fsm|state~33_combout\,
	datac => \u_fsm|state.S_LOCKOUT~q\,
	datad => \u_fsm|Selector40~0_combout\,
	combout => \u_fsm|state~34_combout\);

-- Location: LCCOMB_X9_Y18_N30
\u_fsm|state~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~35_combout\ = (!\u_fsm|state.S_UNLOCKED~q\ & ((\u_fsm|state~34_combout\) # ((\u_fsm|state.S_LOCKOUT~q\ & \u_fsm|Equal7~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_UNLOCKED~q\,
	datab => \u_fsm|state~34_combout\,
	datac => \u_fsm|state.S_LOCKOUT~q\,
	datad => \u_fsm|Equal7~4_combout\,
	combout => \u_fsm|state~35_combout\);

-- Location: LCCOMB_X9_Y20_N2
\u_fsm|state~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~42_combout\ = (\u_fsm|state.S_UNLOCKED~q\ & ((\u_fsm|process_1~0_combout\ & (\u_fsm|Equal3~3_combout\)) # (!\u_fsm|process_1~0_combout\ & ((\u_fsm|Equal4~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_UNLOCKED~q\,
	datab => \u_fsm|process_1~0_combout\,
	datac => \u_fsm|Equal3~3_combout\,
	datad => \u_fsm|Equal4~1_combout\,
	combout => \u_fsm|state~42_combout\);

-- Location: LCCOMB_X9_Y20_N16
\u_fsm|state~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~43_combout\ = (\u_fsm|state.S_LOCKED~q\ & (((\u_fsm|state~35_combout\) # (\u_fsm|state~42_combout\)))) # (!\u_fsm|state.S_LOCKED~q\ & (\u_fsm|any_key~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|state~35_combout\,
	datac => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|state~42_combout\,
	combout => \u_fsm|state~43_combout\);

-- Location: LCCOMB_X9_Y20_N4
\u_fsm|state~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~45_combout\ = (\u_fsm|state~43_combout\ & (((\u_fsm|state~44_combout\) # (!\u_fsm|state.S_LOCKED~q\)) # (!\u_fsm|state~30_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~30_combout\,
	datab => \u_fsm|state~44_combout\,
	datac => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|state~43_combout\,
	combout => \u_fsm|state~45_combout\);

-- Location: LCCOMB_X8_Y20_N14
\u_fsm|state~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~46_combout\ = (\u_fsm|Selector19~5_combout\) # ((\u_fsm|state~45_combout\) # (!\u_fsm|timer~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Selector19~5_combout\,
	datac => \u_fsm|timer~8_combout\,
	datad => \u_fsm|state~45_combout\,
	combout => \u_fsm|state~46_combout\);

-- Location: FF_X8_Y20_N5
\u_fsm|state.S_SAVED\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|state.S_SAVED~feeder_combout\,
	ena => \u_fsm|state~46_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_SAVED~q\);

-- Location: LCCOMB_X8_Y20_N10
\u_fsm|state~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~41_combout\ = (\u_fsm|state.S_NEWCHK~q\ & (!\u_fsm|Equal8~4_combout\ & \rst~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEWCHK~q\,
	datab => \u_fsm|Equal8~4_combout\,
	datad => \rst~q\,
	combout => \u_fsm|state~41_combout\);

-- Location: FF_X8_Y20_N11
\u_fsm|state.S_CHGERR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|state~41_combout\,
	ena => \u_fsm|state~46_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_CHGERR~q\);

-- Location: LCCOMB_X8_Y23_N28
\u_fsm|pw[0][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|pw[0][1]~feeder_combout\ = \u_fsm|new_pw[0][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|new_pw[0][1]~q\,
	combout => \u_fsm|pw[0][1]~feeder_combout\);

-- Location: FF_X8_Y23_N29
\u_fsm|pw[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|pw[0][1]~feeder_combout\,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[0][1]~q\);

-- Location: FF_X8_Y23_N11
\u_fsm|pw[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_fsm|new_pw[0][0]~q\,
	sload => VCC,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[0][0]~q\);

-- Location: LCCOMB_X8_Y23_N10
\u_fsm|Equal2~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal2~3_combout\ = (\u_fsm|entered[0][0]~q\ & (\u_fsm|pw[0][0]~q\ & (\u_fsm|pw[0][1]~q\ $ (!\u_fsm|entered[0][1]~q\)))) # (!\u_fsm|entered[0][0]~q\ & (!\u_fsm|pw[0][0]~q\ & (\u_fsm|pw[0][1]~q\ $ (!\u_fsm|entered[0][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|entered[0][0]~q\,
	datab => \u_fsm|pw[0][1]~q\,
	datac => \u_fsm|pw[0][0]~q\,
	datad => \u_fsm|entered[0][1]~q\,
	combout => \u_fsm|Equal2~3_combout\);

-- Location: LCCOMB_X8_Y23_N12
\u_fsm|pw[1][1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|pw[1][1]~4_combout\ = !\u_fsm|new_pw[1][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|new_pw[1][1]~q\,
	combout => \u_fsm|pw[1][1]~4_combout\);

-- Location: FF_X8_Y23_N13
\u_fsm|pw[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|pw[1][1]~4_combout\,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[1][1]~q\);

-- Location: FF_X8_Y23_N15
\u_fsm|pw[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_fsm|new_pw[1][0]~q\,
	sload => VCC,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[1][0]~q\);

-- Location: LCCOMB_X8_Y23_N14
\u_fsm|Equal2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal2~2_combout\ = (\u_fsm|pw[1][1]~q\ & (!\u_fsm|entered[1][1]~q\ & (\u_fsm|entered[1][0]~q\ $ (!\u_fsm|pw[1][0]~q\)))) # (!\u_fsm|pw[1][1]~q\ & (\u_fsm|entered[1][1]~q\ & (\u_fsm|entered[1][0]~q\ $ (!\u_fsm|pw[1][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|pw[1][1]~q\,
	datab => \u_fsm|entered[1][0]~q\,
	datac => \u_fsm|pw[1][0]~q\,
	datad => \u_fsm|entered[1][1]~q\,
	combout => \u_fsm|Equal2~2_combout\);

-- Location: FF_X7_Y23_N17
\u_fsm|pw[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_fsm|new_pw[2][1]~q\,
	sload => VCC,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[2][1]~q\);

-- Location: LCCOMB_X7_Y23_N2
\u_fsm|pw[2][0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|pw[2][0]~3_combout\ = !\u_fsm|new_pw[2][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|new_pw[2][0]~q\,
	combout => \u_fsm|pw[2][0]~3_combout\);

-- Location: FF_X7_Y23_N3
\u_fsm|pw[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|pw[2][0]~3_combout\,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[2][0]~q\);

-- Location: LCCOMB_X7_Y23_N16
\u_fsm|Equal2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal2~1_combout\ = (\u_fsm|entered[2][1]~q\ & (\u_fsm|pw[2][1]~q\ & (\u_fsm|entered[2][0]~q\ $ (\u_fsm|pw[2][0]~q\)))) # (!\u_fsm|entered[2][1]~q\ & (!\u_fsm|pw[2][1]~q\ & (\u_fsm|entered[2][0]~q\ $ (\u_fsm|pw[2][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|entered[2][1]~q\,
	datab => \u_fsm|entered[2][0]~q\,
	datac => \u_fsm|pw[2][1]~q\,
	datad => \u_fsm|pw[2][0]~q\,
	combout => \u_fsm|Equal2~1_combout\);

-- Location: LCCOMB_X8_Y23_N2
\u_fsm|pw[3][0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|pw[3][0]~1_combout\ = !\u_fsm|new_pw[3][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|new_pw[3][0]~q\,
	combout => \u_fsm|pw[3][0]~1_combout\);

-- Location: FF_X8_Y23_N3
\u_fsm|pw[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|pw[3][0]~1_combout\,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[3][0]~q\);

-- Location: LCCOMB_X8_Y23_N4
\u_fsm|pw[3][1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|pw[3][1]~2_combout\ = !\u_fsm|new_pw[3][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|new_pw[3][1]~q\,
	combout => \u_fsm|pw[3][1]~2_combout\);

-- Location: FF_X8_Y23_N5
\u_fsm|pw[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|pw[3][1]~2_combout\,
	ena => \u_fsm|pw[0][1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|pw[3][1]~q\);

-- Location: LCCOMB_X8_Y23_N16
\u_fsm|Equal2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal2~0_combout\ = (\u_fsm|entered[3][1]~q\ & (!\u_fsm|pw[3][1]~q\ & (\u_fsm|pw[3][0]~q\ $ (\u_fsm|entered[3][0]~q\)))) # (!\u_fsm|entered[3][1]~q\ & (\u_fsm|pw[3][1]~q\ & (\u_fsm|pw[3][0]~q\ $ (\u_fsm|entered[3][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|entered[3][1]~q\,
	datab => \u_fsm|pw[3][0]~q\,
	datac => \u_fsm|pw[3][1]~q\,
	datad => \u_fsm|entered[3][0]~q\,
	combout => \u_fsm|Equal2~0_combout\);

-- Location: LCCOMB_X8_Y23_N30
\u_fsm|Equal2~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal2~4_combout\ = (\u_fsm|Equal2~3_combout\ & (\u_fsm|Equal2~2_combout\ & (\u_fsm|Equal2~1_combout\ & \u_fsm|Equal2~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal2~3_combout\,
	datab => \u_fsm|Equal2~2_combout\,
	datac => \u_fsm|Equal2~1_combout\,
	datad => \u_fsm|Equal2~0_combout\,
	combout => \u_fsm|Equal2~4_combout\);

-- Location: LCCOMB_X10_Y18_N28
\u_fsm|Selector23~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector23~0_combout\ = (!\u_fsm|timer\(3) & (\u_fsm|Equal1~1_combout\ & \u_clk|t_s~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(3),
	datab => \u_fsm|Equal1~1_combout\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|Selector23~0_combout\);

-- Location: LCCOMB_X7_Y22_N10
\u_fsm|Selector24~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector24~0_combout\ = (\u_fsm|Equal2~4_combout\ & (((\u_fsm|state.S_ERROR~q\ & !\u_fsm|Selector23~0_combout\)))) # (!\u_fsm|Equal2~4_combout\ & ((\u_fsm|state.S_CHECK~q\) # ((\u_fsm|state.S_ERROR~q\ & !\u_fsm|Selector23~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal2~4_combout\,
	datab => \u_fsm|state.S_CHECK~q\,
	datac => \u_fsm|state.S_ERROR~q\,
	datad => \u_fsm|Selector23~0_combout\,
	combout => \u_fsm|Selector24~0_combout\);

-- Location: FF_X7_Y22_N11
\u_fsm|state.S_ERROR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector24~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_ERROR~q\);

-- Location: LCCOMB_X9_Y22_N12
\u_fsm|Selector40~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector40~0_combout\ = (!\u_fsm|state.S_SAVED~q\ & (!\u_fsm|state.S_CHGERR~q\ & !\u_fsm|state.S_ERROR~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_SAVED~q\,
	datac => \u_fsm|state.S_CHGERR~q\,
	datad => \u_fsm|state.S_ERROR~q\,
	combout => \u_fsm|Selector40~0_combout\);

-- Location: LCCOMB_X9_Y19_N4
\u_fsm|Selector8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector8~0_combout\ = (!\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|Selector40~0_combout\ & ((\u_fsm|state~52_combout\) # (!\u_fsm|state.S_UNLOCKED~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datab => \u_fsm|state~52_combout\,
	datac => \u_fsm|Selector40~0_combout\,
	datad => \u_fsm|state.S_UNLOCKED~q\,
	combout => \u_fsm|Selector8~0_combout\);

-- Location: LCCOMB_X9_Y19_N12
\u_fsm|count[1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|count[1]~4_combout\ = ((\u_fsm|Selector8~0_combout\ & ((\u_fsm|any_key~combout\) # (!\u_fsm|count[1]~3_combout\)))) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count[1]~3_combout\,
	datab => \u_fsm|Selector8~0_combout\,
	datac => \rst~q\,
	datad => \u_fsm|any_key~combout\,
	combout => \u_fsm|count[1]~4_combout\);

-- Location: FF_X8_Y19_N21
\u_fsm|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|count~2_combout\,
	ena => \u_fsm|count[1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|count\(0));

-- Location: LCCOMB_X8_Y19_N10
\u_fsm|count~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|count~5_combout\ = (\u_fsm|count[1]~1_combout\ & (\u_fsm|count\(1) $ (\u_fsm|count\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|count[1]~1_combout\,
	datac => \u_fsm|count\(1),
	datad => \u_fsm|count\(0),
	combout => \u_fsm|count~5_combout\);

-- Location: FF_X8_Y19_N11
\u_fsm|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|count~5_combout\,
	ena => \u_fsm|count[1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|count\(1));

-- Location: LCCOMB_X10_Y22_N8
\u_fsm|Selector8~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector8~1_combout\ = (\u_fsm|state.S_ENTERING~q\) # ((\u_fsm|state.S_NEW2~q\) # ((\u_fsm|count\(2) & \u_fsm|state.S_NEW1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(2),
	datab => \u_fsm|state.S_NEW1~q\,
	datac => \u_fsm|state.S_ENTERING~q\,
	datad => \u_fsm|state.S_NEW2~q\,
	combout => \u_fsm|Selector8~1_combout\);

-- Location: LCCOMB_X10_Y22_N10
\u_fsm|Selector8~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector8~2_combout\ = (\u_fsm|any_key~combout\ & (((\u_fsm|Selector8~1_combout\)))) # (!\u_fsm|any_key~combout\ & (\u_fsm|state.S_LOCKED~q\ & ((\u_fsm|state~25_combout\) # (!\u_fsm|Selector8~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|state~25_combout\,
	datac => \u_fsm|Selector8~1_combout\,
	datad => \u_fsm|state.S_LOCKED~q\,
	combout => \u_fsm|Selector8~2_combout\);

-- Location: LCCOMB_X10_Y22_N24
\u_fsm|Selector8~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector8~3_combout\ = (\u_fsm|Selector8~2_combout\ & ((\u_fsm|any_key~combout\ & (\u_fsm|LessThan5~1_combout\)) # (!\u_fsm|any_key~combout\ & ((\u_fsm|count\(2)))))) # (!\u_fsm|Selector8~2_combout\ & (((\u_fsm|any_key~combout\ & 
-- \u_fsm|count\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector8~2_combout\,
	datab => \u_fsm|LessThan5~1_combout\,
	datac => \u_fsm|any_key~combout\,
	datad => \u_fsm|count\(2),
	combout => \u_fsm|Selector8~3_combout\);

-- Location: LCCOMB_X10_Y22_N12
\u_fsm|Selector8~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector8~4_combout\ = (\u_fsm|count\(2) & ((!\u_fsm|Selector8~3_combout\) # (!\u_fsm|Selector8~0_combout\))) # (!\u_fsm|count\(2) & ((\u_fsm|Selector8~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Selector8~0_combout\,
	datac => \u_fsm|count\(2),
	datad => \u_fsm|Selector8~3_combout\,
	combout => \u_fsm|Selector8~4_combout\);

-- Location: FF_X10_Y22_N13
\u_fsm|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector8~4_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|count\(2));

-- Location: LCCOMB_X10_Y22_N26
\u_fsm|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal0~0_combout\ = ((\u_fsm|count\(2)) # (!\u_fsm|count\(0))) # (!\u_fsm|count\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|count\(0),
	datad => \u_fsm|count\(2),
	combout => \u_fsm|Equal0~0_combout\);

-- Location: LCCOMB_X8_Y22_N28
\u_fsm|Selector27~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector27~0_combout\ = (\u_fsm|any_key~combout\ & ((\u_fsm|Equal0~0_combout\ & ((\u_fsm|state.S_NEW2~q\))) # (!\u_fsm|Equal0~0_combout\ & (\u_fsm|state.S_NEW1~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal0~0_combout\,
	datab => \u_fsm|state.S_NEW1~q\,
	datac => \u_fsm|any_key~combout\,
	datad => \u_fsm|state.S_NEW2~q\,
	combout => \u_fsm|Selector27~0_combout\);

-- Location: LCCOMB_X8_Y22_N2
\u_fsm|Selector27~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector27~1_combout\ = (\u_fsm|Selector27~0_combout\) # ((!\u_fsm|state~25_combout\ & (!\u_fsm|any_key~combout\ & \u_fsm|state.S_NEW2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~25_combout\,
	datab => \u_fsm|any_key~combout\,
	datac => \u_fsm|state.S_NEW2~q\,
	datad => \u_fsm|Selector27~0_combout\,
	combout => \u_fsm|Selector27~1_combout\);

-- Location: FF_X8_Y22_N3
\u_fsm|state.S_NEW2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector27~1_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_NEW2~q\);

-- Location: LCCOMB_X8_Y22_N22
\u_fsm|WideOr16~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|WideOr16~0_combout\ = (!\u_fsm|state.S_NEW2~q\ & !\u_fsm|state.S_NEW1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|state.S_NEW2~q\,
	datad => \u_fsm|state.S_NEW1~q\,
	combout => \u_fsm|WideOr16~0_combout\);

-- Location: LCCOMB_X9_Y20_N30
\u_fsm|state~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~24_combout\ = (\u_fsm|state~23_combout\ & ((!\u_clk|t_s~q\) # (!\u_fsm|Equal4~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal4~1_combout\,
	datac => \u_fsm|state~23_combout\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|state~24_combout\);

-- Location: LCCOMB_X9_Y19_N0
\u_fsm|Selector23~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector23~1_combout\ = (\g_keys:3:u_kf|stable~q\ & ((\g_keys:0:u_kf|stable~q\ & ((!\u_clk|t_ms~q\))) # (!\g_keys:0:u_kf|stable~q\ & (\u_door|stable~q\)))) # (!\g_keys:3:u_kf|stable~q\ & (\u_door|stable~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_door|stable~q\,
	datab => \g_keys:3:u_kf|stable~q\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \u_clk|t_ms~q\,
	combout => \u_fsm|Selector23~1_combout\);

-- Location: LCCOMB_X9_Y20_N8
\u_fsm|Selector23~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector23~2_combout\ = (\u_fsm|Selector23~1_combout\) # ((\u_fsm|process_1~0_combout\ & ((!\u_fsm|Equal3~3_combout\))) # (!\u_fsm|process_1~0_combout\ & (\u_fsm|state~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~24_combout\,
	datab => \u_fsm|process_1~0_combout\,
	datac => \u_fsm|Equal3~3_combout\,
	datad => \u_fsm|Selector23~1_combout\,
	combout => \u_fsm|Selector23~2_combout\);

-- Location: LCCOMB_X8_Y20_N0
\u_fsm|Selector23~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector23~3_combout\ = (\u_fsm|state.S_CHGERR~q\ & ((\u_fsm|Selector23~0_combout\) # ((\u_fsm|state.S_UNLOCKED~q\ & \u_fsm|Selector23~2_combout\)))) # (!\u_fsm|state.S_CHGERR~q\ & (\u_fsm|state.S_UNLOCKED~q\ & (\u_fsm|Selector23~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_CHGERR~q\,
	datab => \u_fsm|state.S_UNLOCKED~q\,
	datac => \u_fsm|Selector23~2_combout\,
	datad => \u_fsm|Selector23~0_combout\,
	combout => \u_fsm|Selector23~3_combout\);

-- Location: LCCOMB_X8_Y22_N0
\u_fsm|Selector23~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector23~4_combout\ = (\u_fsm|state.S_UNLOCKED~q\ & (((\u_fsm|Equal0~0_combout\) # (!\u_fsm|any_key~combout\)))) # (!\u_fsm|state.S_UNLOCKED~q\ & (\u_fsm|state~25_combout\ & (!\u_fsm|any_key~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~25_combout\,
	datab => \u_fsm|state.S_UNLOCKED~q\,
	datac => \u_fsm|any_key~combout\,
	datad => \u_fsm|Equal0~0_combout\,
	combout => \u_fsm|Selector23~4_combout\);

-- Location: LCCOMB_X8_Y22_N20
\u_fsm|Selector23~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector23~5_combout\ = (\u_fsm|Selector23~3_combout\) # ((\u_fsm|Selector34~2_combout\) # ((!\u_fsm|WideOr16~0_combout\ & \u_fsm|Selector23~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|WideOr16~0_combout\,
	datab => \u_fsm|Selector23~3_combout\,
	datac => \u_fsm|Selector34~2_combout\,
	datad => \u_fsm|Selector23~4_combout\,
	combout => \u_fsm|Selector23~5_combout\);

-- Location: FF_X8_Y22_N21
\u_fsm|state.S_UNLOCKED\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector23~5_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_UNLOCKED~q\);

-- Location: LCCOMB_X9_Y19_N18
\u_fsm|Selector19~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector19~3_combout\ = (!\u_door|stable~q\ & (\u_fsm|state.S_UNLOCKED~q\ & ((!\g_keys:0:u_kf|stable~q\) # (!\g_keys:3:u_kf|stable~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_door|stable~q\,
	datab => \g_keys:3:u_kf|stable~q\,
	datac => \g_keys:0:u_kf|stable~q\,
	datad => \u_fsm|state.S_UNLOCKED~q\,
	combout => \u_fsm|Selector19~3_combout\);

-- Location: LCCOMB_X7_Y22_N22
\u_fsm|attempts[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|attempts[0]~0_combout\ = (!\u_fsm|state.S_LOCKOUT~q\ & (!\u_fsm|Equal2~4_combout\ & \rst~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|Equal2~4_combout\,
	datad => \rst~q\,
	combout => \u_fsm|attempts[0]~0_combout\);

-- Location: LCCOMB_X7_Y22_N12
\u_fsm|attempts[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|attempts[1]~1_combout\ = (\rst~q\ & (((!\u_clk|t_s~q\) # (!\u_fsm|state.S_LOCKOUT~q\)) # (!\u_fsm|Equal7~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal7~4_combout\,
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \rst~q\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|attempts[1]~1_combout\);

-- Location: LCCOMB_X7_Y22_N24
\u_fsm|Selector25~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector25~2_combout\ = (\u_fsm|attempts\(0) & \u_fsm|attempts\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|attempts\(0),
	datac => \u_fsm|attempts\(1),
	combout => \u_fsm|Selector25~2_combout\);

-- Location: LCCOMB_X7_Y22_N18
\u_fsm|attempts[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|attempts[1]~2_combout\ = (\u_fsm|attempts[1]~1_combout\ & (((!\u_fsm|Equal2~4_combout\ & \u_fsm|Selector25~2_combout\)) # (!\u_fsm|state.S_CHECK~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|attempts[1]~1_combout\,
	datab => \u_fsm|Equal2~4_combout\,
	datac => \u_fsm|state.S_CHECK~q\,
	datad => \u_fsm|Selector25~2_combout\,
	combout => \u_fsm|attempts[1]~2_combout\);

-- Location: LCCOMB_X7_Y22_N20
\u_fsm|attempts[0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|attempts[0]~3_combout\ = (\u_fsm|attempts\(0) & ((\u_fsm|attempts[1]~2_combout\))) # (!\u_fsm|attempts\(0) & (\u_fsm|attempts[0]~0_combout\ & !\u_fsm|attempts[1]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|attempts[0]~0_combout\,
	datac => \u_fsm|attempts\(0),
	datad => \u_fsm|attempts[1]~2_combout\,
	combout => \u_fsm|attempts[0]~3_combout\);

-- Location: FF_X7_Y22_N21
\u_fsm|attempts[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|attempts[0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|attempts\(0));

-- Location: LCCOMB_X7_Y22_N14
\u_fsm|attempts[1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|attempts[1]~4_combout\ = (\u_fsm|attempts[1]~2_combout\ & (((\u_fsm|attempts\(1))))) # (!\u_fsm|attempts[1]~2_combout\ & (\u_fsm|attempts[0]~0_combout\ & (\u_fsm|attempts\(0) $ (\u_fsm|attempts\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|attempts[0]~0_combout\,
	datab => \u_fsm|attempts\(0),
	datac => \u_fsm|attempts\(1),
	datad => \u_fsm|attempts[1]~2_combout\,
	combout => \u_fsm|attempts[1]~4_combout\);

-- Location: FF_X7_Y22_N15
\u_fsm|attempts[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|attempts[1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|attempts\(1));

-- Location: LCCOMB_X7_Y22_N28
\u_fsm|state~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~48_combout\ = (\u_fsm|state.S_SAVED~q\) # ((\u_fsm|state.S_ERROR~q\ & ((!\u_fsm|attempts\(0)) # (!\u_fsm|attempts\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_ERROR~q\,
	datab => \u_fsm|attempts\(1),
	datac => \u_fsm|state.S_SAVED~q\,
	datad => \u_fsm|attempts\(0),
	combout => \u_fsm|state~48_combout\);

-- Location: LCCOMB_X8_Y20_N6
\u_fsm|state~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~49_combout\ = (\u_fsm|Selector19~3_combout\ & (((\u_fsm|state~48_combout\ & \u_fsm|Selector23~0_combout\)) # (!\u_fsm|state~24_combout\))) # (!\u_fsm|Selector19~3_combout\ & (\u_fsm|state~48_combout\ & ((\u_fsm|Selector23~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector19~3_combout\,
	datab => \u_fsm|state~48_combout\,
	datac => \u_fsm|state~24_combout\,
	datad => \u_fsm|Selector23~0_combout\,
	combout => \u_fsm|state~49_combout\);

-- Location: LCCOMB_X8_Y20_N20
\u_fsm|state~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~47_combout\ = (!\u_fsm|any_key~combout\ & (((\u_fsm|state.S_ENTERING~q\ & \u_fsm|state~25_combout\)) # (!\u_fsm|state.S_LOCKED~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|state.S_ENTERING~q\,
	datac => \u_fsm|state~25_combout\,
	datad => \u_fsm|state.S_LOCKED~q\,
	combout => \u_fsm|state~47_combout\);

-- Location: LCCOMB_X8_Y20_N2
\u_fsm|state~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~50_combout\ = (!\u_fsm|state~49_combout\ & (\u_fsm|attempts[1]~1_combout\ & !\u_fsm|state~47_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~49_combout\,
	datab => \u_fsm|attempts[1]~1_combout\,
	datad => \u_fsm|state~47_combout\,
	combout => \u_fsm|state~50_combout\);

-- Location: FF_X8_Y20_N3
\u_fsm|state.S_LOCKED\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|state~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_LOCKED~q\);

-- Location: LCCOMB_X9_Y18_N22
\u_fsm|timer[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~12_combout\ = (!\u_fsm|state.S_UNLOCKED~q\ & ((\g_keys:3:u_kf|pulse_i~q\) # (\g_keys:0:u_kf|pulse_i~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:3:u_kf|pulse_i~q\,
	datac => \u_fsm|state.S_UNLOCKED~q\,
	datad => \g_keys:0:u_kf|pulse_i~q\,
	combout => \u_fsm|timer[3]~12_combout\);

-- Location: LCCOMB_X9_Y18_N20
\u_fsm|timer[3]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~13_combout\ = (\g_keys:1:u_kf|pulse_i~q\) # ((\u_fsm|timer[3]~12_combout\) # (\g_keys:2:u_kf|pulse_i~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \g_keys:1:u_kf|pulse_i~q\,
	datac => \u_fsm|timer[3]~12_combout\,
	datad => \g_keys:2:u_kf|pulse_i~q\,
	combout => \u_fsm|timer[3]~13_combout\);

-- Location: LCCOMB_X9_Y18_N28
\u_fsm|timer[3]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~17_combout\ = (!\u_fsm|timer[3]~13_combout\ & (((!\u_fsm|opened~q\ & \u_fsm|Selector19~3_combout\)) # (!\u_fsm|count[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|opened~q\,
	datab => \u_fsm|count[1]~0_combout\,
	datac => \u_fsm|Selector19~3_combout\,
	datad => \u_fsm|timer[3]~13_combout\,
	combout => \u_fsm|timer[3]~17_combout\);

-- Location: LCCOMB_X10_Y18_N0
\u_fsm|timer[3]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~18_combout\ = (!\u_clk|t_s~q\ & (((\u_fsm|timer[3]~17_combout\) # (\u_fsm|state.S_LOCKOUT~q\)) # (!\u_fsm|Selector40~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector40~0_combout\,
	datab => \u_fsm|timer[3]~17_combout\,
	datac => \u_fsm|state.S_LOCKOUT~q\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|timer[3]~18_combout\);

-- Location: LCCOMB_X10_Y18_N26
\u_fsm|timer[3]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~19_combout\ = ((!\u_fsm|timer[3]~18_combout\ & ((\u_fsm|any_key~combout\) # (\u_fsm|state.S_LOCKED~q\)))) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~q\,
	datab => \u_fsm|any_key~combout\,
	datac => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|timer[3]~18_combout\,
	combout => \u_fsm|timer[3]~19_combout\);

-- Location: FF_X11_Y18_N3
\u_fsm|timer[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[1]~20_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(1));

-- Location: FF_X11_Y18_N5
\u_fsm|timer[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[2]~22_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(2));

-- Location: LCCOMB_X11_Y18_N30
\u_fsm|Equal4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal4~0_combout\ = (!\u_fsm|timer\(0) & (\u_fsm|timer\(2) & !\u_fsm|timer\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|timer\(0),
	datac => \u_fsm|timer\(2),
	datad => \u_fsm|timer\(3),
	combout => \u_fsm|Equal4~0_combout\);

-- Location: LCCOMB_X10_Y18_N30
\u_fsm|Equal4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal4~1_combout\ = (\u_fsm|Equal4~0_combout\ & (!\u_fsm|timer\(7) & \u_fsm|Equal1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal4~0_combout\,
	datab => \u_fsm|timer\(7),
	datac => \u_fsm|Equal1~0_combout\,
	combout => \u_fsm|Equal4~1_combout\);

-- Location: LCCOMB_X9_Y20_N20
\u_fsm|state~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~31_combout\ = ((\u_fsm|state.S_LOCKED~q\ & (!\u_fsm|state~29_combout\ & \u_clk|t_s~q\))) # (!\u_fsm|state~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~30_combout\,
	datab => \u_fsm|state.S_LOCKED~q\,
	datac => \u_fsm|state~29_combout\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|state~31_combout\);

-- Location: LCCOMB_X9_Y20_N22
\u_fsm|state~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~36_combout\ = (\u_fsm|state~31_combout\ & ((\u_fsm|state~35_combout\) # ((\u_fsm|Equal4~1_combout\ & \u_fsm|state.S_UNLOCKED~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal4~1_combout\,
	datab => \u_fsm|state~35_combout\,
	datac => \u_fsm|state.S_UNLOCKED~q\,
	datad => \u_fsm|state~31_combout\,
	combout => \u_fsm|state~36_combout\);

-- Location: LCCOMB_X9_Y20_N0
\u_fsm|state~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~37_combout\ = (!\u_fsm|state.S_LOCKED~q\ & \u_fsm|any_key~combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|any_key~combout\,
	combout => \u_fsm|state~37_combout\);

-- Location: LCCOMB_X9_Y20_N18
\u_fsm|state~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~38_combout\ = (\u_fsm|state~36_combout\) # ((\u_fsm|state~37_combout\) # ((\u_fsm|state~27_combout\) # (!\u_fsm|timer~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state~36_combout\,
	datab => \u_fsm|state~37_combout\,
	datac => \u_fsm|state~27_combout\,
	datad => \u_fsm|timer~8_combout\,
	combout => \u_fsm|state~38_combout\);

-- Location: LCCOMB_X9_Y20_N12
\u_fsm|state~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~51_combout\ = (\rst~q\ & ((\u_fsm|state~37_combout\) # ((!\u_fsm|state~38_combout\ & \u_fsm|state.S_ENTERING~q\)))) # (!\rst~q\ & (!\u_fsm|state~38_combout\ & (\u_fsm|state.S_ENTERING~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~q\,
	datab => \u_fsm|state~38_combout\,
	datac => \u_fsm|state.S_ENTERING~q\,
	datad => \u_fsm|state~37_combout\,
	combout => \u_fsm|state~51_combout\);

-- Location: FF_X9_Y20_N13
\u_fsm|state.S_ENTERING\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|state~51_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_ENTERING~q\);

-- Location: LCCOMB_X10_Y19_N8
\u_fsm|state~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|state~40_combout\ = (\u_fsm|state.S_ENTERING~q\ & (\rst~q\ & (\u_fsm|any_key~combout\ & !\u_fsm|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_ENTERING~q\,
	datab => \rst~q\,
	datac => \u_fsm|any_key~combout\,
	datad => \u_fsm|Equal0~0_combout\,
	combout => \u_fsm|state~40_combout\);

-- Location: FF_X10_Y19_N9
\u_fsm|state.S_CHECK\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|state~40_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_CHECK~q\);

-- Location: LCCOMB_X7_Y22_N8
\u_fsm|Selector34~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector34~2_combout\ = (\u_fsm|state.S_CHECK~q\ & \u_fsm|Equal2~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|state.S_CHECK~q\,
	datac => \u_fsm|Equal2~4_combout\,
	combout => \u_fsm|Selector34~2_combout\);

-- Location: LCCOMB_X9_Y19_N6
\u_fsm|Selector35~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector35~1_combout\ = (\u_fsm|state.S_UNLOCKED~q\ & (\u_fsm|Selector35~0_combout\)) # (!\u_fsm|state.S_UNLOCKED~q\ & (((!\u_fsm|Selector34~2_combout\ & \u_fsm|opened~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector35~0_combout\,
	datab => \u_fsm|Selector34~2_combout\,
	datac => \u_fsm|opened~q\,
	datad => \u_fsm|state.S_UNLOCKED~q\,
	combout => \u_fsm|Selector35~1_combout\);

-- Location: FF_X9_Y19_N7
\u_fsm|opened\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector35~1_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|opened~q\);

-- Location: LCCOMB_X9_Y18_N12
\u_fsm|timer[3]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~15_combout\ = (\u_fsm|opened~q\) # ((\u_fsm|timer[3]~13_combout\) # ((\u_fsm|Equal4~1_combout\) # (!\u_fsm|Selector19~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|opened~q\,
	datab => \u_fsm|timer[3]~13_combout\,
	datac => \u_fsm|Equal4~1_combout\,
	datad => \u_fsm|Selector19~2_combout\,
	combout => \u_fsm|timer[3]~15_combout\);

-- Location: LCCOMB_X9_Y18_N14
\u_fsm|timer[3]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~14_combout\ = (((!\u_fsm|count[1]~0_combout\ & \u_fsm|timer[3]~13_combout\)) # (!\u_fsm|timer~8_combout\)) # (!\u_fsm|state.S_LOCKED~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKED~q\,
	datab => \u_fsm|count[1]~0_combout\,
	datac => \u_fsm|timer~8_combout\,
	datad => \u_fsm|timer[3]~13_combout\,
	combout => \u_fsm|timer[3]~14_combout\);

-- Location: LCCOMB_X9_Y18_N16
\u_fsm|timer[3]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~11_combout\ = (!\u_fsm|state.S_UNLOCKED~q\ & ((\u_fsm|state.S_LOCKOUT~q\ & ((\u_fsm|Equal7~4_combout\))) # (!\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|state~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_UNLOCKED~q\,
	datab => \u_fsm|state~32_combout\,
	datac => \u_fsm|state.S_LOCKOUT~q\,
	datad => \u_fsm|Equal7~4_combout\,
	combout => \u_fsm|timer[3]~11_combout\);

-- Location: LCCOMB_X9_Y18_N26
\u_fsm|timer[3]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|timer[3]~16_combout\ = (\u_fsm|timer[3]~14_combout\) # ((\u_fsm|timer[3]~11_combout\) # ((\u_fsm|timer[3]~15_combout\ & \u_fsm|state.S_UNLOCKED~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer[3]~15_combout\,
	datab => \u_fsm|timer[3]~14_combout\,
	datac => \u_fsm|state.S_UNLOCKED~q\,
	datad => \u_fsm|timer[3]~11_combout\,
	combout => \u_fsm|timer[3]~16_combout\);

-- Location: FF_X11_Y18_N1
\u_fsm|timer[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|timer[0]~9_combout\,
	sclr => \u_fsm|timer[3]~16_combout\,
	ena => \u_fsm|timer[3]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|timer\(0));

-- Location: LCCOMB_X7_Y22_N26
\u_fsm|Selector34~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector34~3_combout\ = (\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|Equal7~4_combout\ & ((\u_clk|t_s~q\)))) # (!\u_fsm|state.S_LOCKOUT~q\ & (((\u_fsm|Selector34~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal7~4_combout\,
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|Selector34~2_combout\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|Selector34~3_combout\);

-- Location: LCCOMB_X12_Y18_N22
\u_fsm|Selector33~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector33~2_combout\ = (\u_fsm|Selector34~3_combout\ & (\u_fsm|state.S_LOCKOUT~q\ & ((\u_fsm|lvl\(0)) # (\u_fsm|lvl\(1))))) # (!\u_fsm|Selector34~3_combout\ & (((\u_fsm|lvl\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|lvl\(1),
	datad => \u_fsm|Selector34~3_combout\,
	combout => \u_fsm|Selector33~2_combout\);

-- Location: FF_X12_Y18_N23
\u_fsm|lvl[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector33~2_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|lvl\(1));

-- Location: LCCOMB_X12_Y18_N28
\u_fsm|Selector34~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector34~4_combout\ = (\u_fsm|Selector34~3_combout\ & (\u_fsm|state.S_LOCKOUT~q\ & ((\u_fsm|lvl\(1)) # (!\u_fsm|lvl\(0))))) # (!\u_fsm|Selector34~3_combout\ & (((\u_fsm|lvl\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(1),
	datab => \u_fsm|Selector34~3_combout\,
	datac => \u_fsm|lvl\(0),
	datad => \u_fsm|state.S_LOCKOUT~q\,
	combout => \u_fsm|Selector34~4_combout\);

-- Location: FF_X12_Y18_N29
\u_fsm|lvl[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector34~4_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|lvl\(0));

-- Location: LCCOMB_X10_Y18_N2
\u_fsm|Add5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~1_cout\ = CARRY((!\u_fsm|lvl\(0) & !\u_fsm|lvl\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datab => \u_fsm|lvl\(1),
	datad => VCC,
	cout => \u_fsm|Add5~1_cout\);

-- Location: LCCOMB_X10_Y18_N4
\u_fsm|Add5~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~2_combout\ = (\u_fsm|lvl\(0) & ((\u_fsm|lvl\(1) & (!\u_fsm|Add5~1_cout\)) # (!\u_fsm|lvl\(1) & (\u_fsm|Add5~1_cout\ & VCC)))) # (!\u_fsm|lvl\(0) & (((!\u_fsm|Add5~1_cout\))))
-- \u_fsm|Add5~3\ = CARRY((!\u_fsm|Add5~1_cout\ & ((\u_fsm|lvl\(1)) # (!\u_fsm|lvl\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datab => \u_fsm|lvl\(1),
	datad => VCC,
	cin => \u_fsm|Add5~1_cout\,
	combout => \u_fsm|Add5~2_combout\,
	cout => \u_fsm|Add5~3\);

-- Location: LCCOMB_X10_Y18_N6
\u_fsm|Add5~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~4_combout\ = (\u_fsm|lvl\(0) & (\u_fsm|Add5~3\ $ (GND))) # (!\u_fsm|lvl\(0) & ((GND) # (!\u_fsm|Add5~3\)))
-- \u_fsm|Add5~5\ = CARRY((!\u_fsm|Add5~3\) # (!\u_fsm|lvl\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datad => VCC,
	cin => \u_fsm|Add5~3\,
	combout => \u_fsm|Add5~4_combout\,
	cout => \u_fsm|Add5~5\);

-- Location: LCCOMB_X10_Y18_N8
\u_fsm|Add5~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~6_combout\ = (\u_fsm|lvl\(0) & (\u_fsm|Add5~5\ & VCC)) # (!\u_fsm|lvl\(0) & (!\u_fsm|Add5~5\))
-- \u_fsm|Add5~7\ = CARRY((!\u_fsm|lvl\(0) & !\u_fsm|Add5~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datad => VCC,
	cin => \u_fsm|Add5~5\,
	combout => \u_fsm|Add5~6_combout\,
	cout => \u_fsm|Add5~7\);

-- Location: LCCOMB_X10_Y18_N10
\u_fsm|Add5~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~8_combout\ = (\u_fsm|Add5~7\ & ((((!\u_fsm|lvl\(0) & \u_fsm|lvl\(1)))))) # (!\u_fsm|Add5~7\ & (((!\u_fsm|lvl\(0) & \u_fsm|lvl\(1))) # (GND)))
-- \u_fsm|Add5~9\ = CARRY(((!\u_fsm|lvl\(0) & \u_fsm|lvl\(1))) # (!\u_fsm|Add5~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010001001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datab => \u_fsm|lvl\(1),
	datad => VCC,
	cin => \u_fsm|Add5~7\,
	combout => \u_fsm|Add5~8_combout\,
	cout => \u_fsm|Add5~9\);

-- Location: LCCOMB_X11_Y18_N18
\u_fsm|Equal7~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal7~1_combout\ = (\u_fsm|Add5~8_combout\ & (\u_fsm|timer\(5) & (\u_fsm|Add5~6_combout\ $ (!\u_fsm|timer\(4))))) # (!\u_fsm|Add5~8_combout\ & (!\u_fsm|timer\(5) & (\u_fsm|Add5~6_combout\ $ (!\u_fsm|timer\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add5~8_combout\,
	datab => \u_fsm|Add5~6_combout\,
	datac => \u_fsm|timer\(4),
	datad => \u_fsm|timer\(5),
	combout => \u_fsm|Equal7~1_combout\);

-- Location: LCCOMB_X12_Y18_N30
\u_fsm|LessThan2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan2~1_combout\ = (\u_fsm|lvl\(1)) # (\u_fsm|lvl\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|lvl\(1),
	datad => \u_fsm|lvl\(0),
	combout => \u_fsm|LessThan2~1_combout\);

-- Location: LCCOMB_X10_Y18_N12
\u_fsm|Add5~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~10_combout\ = (\u_fsm|lvl\(0) & ((\u_fsm|lvl\(1) & (\u_fsm|Add5~9\ & VCC)) # (!\u_fsm|lvl\(1) & (!\u_fsm|Add5~9\)))) # (!\u_fsm|lvl\(0) & (((!\u_fsm|Add5~9\))))
-- \u_fsm|Add5~11\ = CARRY((!\u_fsm|Add5~9\ & ((!\u_fsm|lvl\(1)) # (!\u_fsm|lvl\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011100000111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datab => \u_fsm|lvl\(1),
	datad => VCC,
	cin => \u_fsm|Add5~9\,
	combout => \u_fsm|Add5~10_combout\,
	cout => \u_fsm|Add5~11\);

-- Location: LCCOMB_X10_Y18_N14
\u_fsm|Add5~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~12_combout\ = \u_fsm|Add5~11\ $ (GND)
-- \u_fsm|Add5~13\ = CARRY(!\u_fsm|Add5~11\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \u_fsm|Add5~11\,
	combout => \u_fsm|Add5~12_combout\,
	cout => \u_fsm|Add5~13\);

-- Location: LCCOMB_X10_Y18_N16
\u_fsm|Add5~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add5~14_combout\ = \u_fsm|Add5~13\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Add5~13\,
	combout => \u_fsm|Add5~14_combout\);

-- Location: LCCOMB_X11_Y18_N24
\u_fsm|Equal7~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal7~2_combout\ = (\u_fsm|Add5~12_combout\ & (\u_fsm|timer\(7) & (\u_fsm|Add5~10_combout\ $ (!\u_fsm|timer\(6))))) # (!\u_fsm|Add5~12_combout\ & (!\u_fsm|timer\(7) & (\u_fsm|Add5~10_combout\ $ (!\u_fsm|timer\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add5~12_combout\,
	datab => \u_fsm|Add5~10_combout\,
	datac => \u_fsm|timer\(7),
	datad => \u_fsm|timer\(6),
	combout => \u_fsm|Equal7~2_combout\);

-- Location: LCCOMB_X11_Y18_N26
\u_fsm|Equal7~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal7~3_combout\ = (\u_fsm|Add5~14_combout\ & (\u_fsm|Equal7~2_combout\ & (\u_fsm|LessThan2~1_combout\ $ (!\u_fsm|timer\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|LessThan2~1_combout\,
	datab => \u_fsm|timer\(1),
	datac => \u_fsm|Add5~14_combout\,
	datad => \u_fsm|Equal7~2_combout\,
	combout => \u_fsm|Equal7~3_combout\);

-- Location: LCCOMB_X11_Y18_N16
\u_fsm|Equal7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal7~0_combout\ = (\u_fsm|Add5~2_combout\ & (\u_fsm|timer\(2) & (\u_fsm|Add5~4_combout\ $ (!\u_fsm|timer\(3))))) # (!\u_fsm|Add5~2_combout\ & (!\u_fsm|timer\(2) & (\u_fsm|Add5~4_combout\ $ (!\u_fsm|timer\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add5~2_combout\,
	datab => \u_fsm|Add5~4_combout\,
	datac => \u_fsm|timer\(2),
	datad => \u_fsm|timer\(3),
	combout => \u_fsm|Equal7~0_combout\);

-- Location: LCCOMB_X11_Y18_N28
\u_fsm|Equal7~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Equal7~4_combout\ = (\u_fsm|timer\(0) & (\u_fsm|Equal7~1_combout\ & (\u_fsm|Equal7~3_combout\ & \u_fsm|Equal7~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(0),
	datab => \u_fsm|Equal7~1_combout\,
	datac => \u_fsm|Equal7~3_combout\,
	datad => \u_fsm|Equal7~0_combout\,
	combout => \u_fsm|Equal7~4_combout\);

-- Location: LCCOMB_X7_Y22_N2
\u_fsm|Selector25~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector25~4_combout\ = (\u_fsm|state.S_ERROR~q\ & (\u_fsm|attempts\(0) & (\u_fsm|attempts\(1) & \u_fsm|Selector23~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_ERROR~q\,
	datab => \u_fsm|attempts\(0),
	datac => \u_fsm|attempts\(1),
	datad => \u_fsm|Selector23~0_combout\,
	combout => \u_fsm|Selector25~4_combout\);

-- Location: LCCOMB_X7_Y22_N4
\u_fsm|Selector25~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector25~3_combout\ = (\u_fsm|Selector25~4_combout\) # ((\u_fsm|state.S_LOCKOUT~q\ & ((!\u_clk|t_s~q\) # (!\u_fsm|Equal7~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal7~4_combout\,
	datab => \u_fsm|Selector25~4_combout\,
	datac => \u_fsm|state.S_LOCKOUT~q\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|Selector25~3_combout\);

-- Location: FF_X7_Y22_N5
\u_fsm|state.S_LOCKOUT\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector25~3_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|state.S_LOCKOUT~q\);

-- Location: LCCOMB_X7_Y22_N0
\u_fsm|leds[0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|leds[0]~2_combout\ = (\u_fsm|state.S_LOCKOUT~q\) # ((!\u_fsm|attempts\(0)) # (!\u_fsm|attempts\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|attempts\(1),
	datad => \u_fsm|attempts\(0),
	combout => \u_fsm|leds[0]~2_combout\);

-- Location: LCCOMB_X8_Y18_N20
\u_fsm|leds[1]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|leds[1]~3_combout\ = (\u_fsm|state.S_LOCKOUT~q\ & ((\u_fsm|lvl\(1)) # ((\u_fsm|lvl\(0))))) # (!\u_fsm|state.S_LOCKOUT~q\ & (((!\u_fsm|attempts\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(1),
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|lvl\(0),
	datad => \u_fsm|attempts\(1),
	combout => \u_fsm|leds[1]~3_combout\);

-- Location: LCCOMB_X7_Y22_N30
\u_fsm|leds[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|leds[2]~4_combout\ = (\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|lvl\(1))) # (!\u_fsm|state.S_LOCKOUT~q\ & (((!\u_fsm|attempts\(1) & !\u_fsm|attempts\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(1),
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|attempts\(1),
	datad => \u_fsm|attempts\(0),
	combout => \u_fsm|leds[2]~4_combout\);

-- Location: LCCOMB_X8_Y20_N28
\u_fsm|leds[3]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|leds[3]~5_combout\ = (\u_fsm|state.S_NEWCHK~q\) # ((\u_fsm|state.S_NEW1~q\) # ((\u_fsm|state.S_NEW2~q\) # (\u_fsm|state.S_UNLOCKED~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEWCHK~q\,
	datab => \u_fsm|state.S_NEW1~q\,
	datac => \u_fsm|state.S_NEW2~q\,
	datad => \u_fsm|state.S_UNLOCKED~q\,
	combout => \u_fsm|leds[3]~5_combout\);

-- Location: LCCOMB_X12_Y18_N26
\u_fsm|leds[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|leds[3]~6_combout\ = (\u_fsm|state.S_LOCKOUT~q\ & (((\u_fsm|lvl\(0) & \u_fsm|lvl\(1))))) # (!\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|leds[3]~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|leds[3]~5_combout\,
	datab => \u_fsm|lvl\(0),
	datac => \u_fsm|lvl\(1),
	datad => \u_fsm|state.S_LOCKOUT~q\,
	combout => \u_fsm|leds[3]~6_combout\);

-- Location: LCCOMB_X10_Y22_N20
\u_fsm|LessThan5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan5~0_combout\ = (\u_fsm|count\(2)) # ((\u_fsm|count\(1) & \u_fsm|count\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|count\(0),
	datad => \u_fsm|count\(2),
	combout => \u_fsm|LessThan5~0_combout\);

-- Location: LCCOMB_X12_Y18_N24
\u_fsm|LessThan2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan2~0_combout\ = (\u_fsm|lvl\(1) & \u_fsm|lvl\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|lvl\(1),
	datad => \u_fsm|lvl\(0),
	combout => \u_fsm|LessThan2~0_combout\);

-- Location: LCCOMB_X12_Y18_N2
\u_fsm|LessThan2~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan2~3_combout\ = (\u_fsm|lvl\(1) & !\u_fsm|lvl\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|lvl\(1),
	datad => \u_fsm|lvl\(0),
	combout => \u_fsm|LessThan2~3_combout\);

-- Location: LCCOMB_X12_Y18_N20
\u_fsm|LessThan2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan2~2_combout\ = (!\u_fsm|lvl\(1) & \u_fsm|lvl\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|lvl\(1),
	datad => \u_fsm|lvl\(0),
	combout => \u_fsm|LessThan2~2_combout\);

-- Location: LCCOMB_X12_Y18_N4
\u_fsm|Add7~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~1_cout\ = CARRY(!\u_fsm|timer\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(0),
	datad => VCC,
	cout => \u_fsm|Add7~1_cout\);

-- Location: LCCOMB_X12_Y18_N6
\u_fsm|Add7~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~2_combout\ = (\u_fsm|LessThan2~1_combout\ & ((\u_fsm|timer\(1) & ((\u_fsm|Add7~1_cout\) # (GND))) # (!\u_fsm|timer\(1) & (!\u_fsm|Add7~1_cout\)))) # (!\u_fsm|LessThan2~1_combout\ & ((\u_fsm|timer\(1) & (!\u_fsm|Add7~1_cout\)) # 
-- (!\u_fsm|timer\(1) & (\u_fsm|Add7~1_cout\ & VCC))))
-- \u_fsm|Add7~3\ = CARRY((\u_fsm|LessThan2~1_combout\ & ((\u_fsm|timer\(1)) # (!\u_fsm|Add7~1_cout\))) # (!\u_fsm|LessThan2~1_combout\ & (\u_fsm|timer\(1) & !\u_fsm|Add7~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|LessThan2~1_combout\,
	datab => \u_fsm|timer\(1),
	datad => VCC,
	cin => \u_fsm|Add7~1_cout\,
	combout => \u_fsm|Add7~2_combout\,
	cout => \u_fsm|Add7~3\);

-- Location: LCCOMB_X12_Y18_N8
\u_fsm|Add7~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~4_combout\ = ((\u_fsm|timer\(2) $ (\u_fsm|LessThan2~2_combout\ $ (\u_fsm|Add7~3\)))) # (GND)
-- \u_fsm|Add7~5\ = CARRY((\u_fsm|timer\(2) & (\u_fsm|LessThan2~2_combout\ & !\u_fsm|Add7~3\)) # (!\u_fsm|timer\(2) & ((\u_fsm|LessThan2~2_combout\) # (!\u_fsm|Add7~3\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(2),
	datab => \u_fsm|LessThan2~2_combout\,
	datad => VCC,
	cin => \u_fsm|Add7~3\,
	combout => \u_fsm|Add7~4_combout\,
	cout => \u_fsm|Add7~5\);

-- Location: LCCOMB_X12_Y18_N10
\u_fsm|Add7~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~6_combout\ = (\u_fsm|lvl\(0) & ((\u_fsm|timer\(3) & ((\u_fsm|Add7~5\) # (GND))) # (!\u_fsm|timer\(3) & (!\u_fsm|Add7~5\)))) # (!\u_fsm|lvl\(0) & ((\u_fsm|timer\(3) & (!\u_fsm|Add7~5\)) # (!\u_fsm|timer\(3) & (\u_fsm|Add7~5\ & VCC))))
-- \u_fsm|Add7~7\ = CARRY((\u_fsm|lvl\(0) & ((\u_fsm|timer\(3)) # (!\u_fsm|Add7~5\))) # (!\u_fsm|lvl\(0) & (\u_fsm|timer\(3) & !\u_fsm|Add7~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|lvl\(0),
	datab => \u_fsm|timer\(3),
	datad => VCC,
	cin => \u_fsm|Add7~5\,
	combout => \u_fsm|Add7~6_combout\,
	cout => \u_fsm|Add7~7\);

-- Location: LCCOMB_X12_Y18_N12
\u_fsm|Add7~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~8_combout\ = ((\u_fsm|timer\(4) $ (\u_fsm|lvl\(0) $ (\u_fsm|Add7~7\)))) # (GND)
-- \u_fsm|Add7~9\ = CARRY((\u_fsm|timer\(4) & (\u_fsm|lvl\(0) & !\u_fsm|Add7~7\)) # (!\u_fsm|timer\(4) & ((\u_fsm|lvl\(0)) # (!\u_fsm|Add7~7\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(4),
	datab => \u_fsm|lvl\(0),
	datad => VCC,
	cin => \u_fsm|Add7~7\,
	combout => \u_fsm|Add7~8_combout\,
	cout => \u_fsm|Add7~9\);

-- Location: LCCOMB_X12_Y18_N14
\u_fsm|Add7~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~10_combout\ = (\u_fsm|timer\(5) & ((\u_fsm|LessThan2~3_combout\ & (!\u_fsm|Add7~9\)) # (!\u_fsm|LessThan2~3_combout\ & ((\u_fsm|Add7~9\) # (GND))))) # (!\u_fsm|timer\(5) & ((\u_fsm|LessThan2~3_combout\ & (\u_fsm|Add7~9\ & VCC)) # 
-- (!\u_fsm|LessThan2~3_combout\ & (!\u_fsm|Add7~9\))))
-- \u_fsm|Add7~11\ = CARRY((\u_fsm|timer\(5) & ((!\u_fsm|Add7~9\) # (!\u_fsm|LessThan2~3_combout\))) # (!\u_fsm|timer\(5) & (!\u_fsm|LessThan2~3_combout\ & !\u_fsm|Add7~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(5),
	datab => \u_fsm|LessThan2~3_combout\,
	datad => VCC,
	cin => \u_fsm|Add7~9\,
	combout => \u_fsm|Add7~10_combout\,
	cout => \u_fsm|Add7~11\);

-- Location: LCCOMB_X12_Y18_N16
\u_fsm|Add7~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~12_combout\ = ((\u_fsm|timer\(6) $ (\u_fsm|LessThan2~0_combout\ $ (\u_fsm|Add7~11\)))) # (GND)
-- \u_fsm|Add7~13\ = CARRY((\u_fsm|timer\(6) & (\u_fsm|LessThan2~0_combout\ & !\u_fsm|Add7~11\)) # (!\u_fsm|timer\(6) & ((\u_fsm|LessThan2~0_combout\) # (!\u_fsm|Add7~11\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|timer\(6),
	datab => \u_fsm|LessThan2~0_combout\,
	datad => VCC,
	cin => \u_fsm|Add7~11\,
	combout => \u_fsm|Add7~12_combout\,
	cout => \u_fsm|Add7~13\);

-- Location: LCCOMB_X12_Y18_N18
\u_fsm|Add7~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Add7~14_combout\ = \u_fsm|Add7~13\ $ (!\u_fsm|timer\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \u_fsm|timer\(7),
	cin => \u_fsm|Add7~13\,
	combout => \u_fsm|Add7~14_combout\);

-- Location: LCCOMB_X13_Y18_N0
\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \u_fsm|Add7~10_combout\ $ (VCC)
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\u_fsm|Add7~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~10_combout\,
	datad => VCC,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X13_Y18_N2
\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\u_fsm|Add7~12_combout\ & (\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\u_fsm|Add7~12_combout\ & 
-- (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\u_fsm|Add7~12_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~12_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X13_Y18_N4
\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\u_fsm|Add7~14_combout\ & (\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ $ (GND))) # (!\u_fsm|Add7~14_combout\ & 
-- (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & VCC))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\u_fsm|Add7~14_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~14_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X13_Y18_N6
\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X7_Y21_N20
\u_fsm|Selector48~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector48~2_combout\ = (\u_fsm|state.S_CHGERR~q\) # ((\u_fsm|state.S_ERROR~q\) # ((\u_fsm|state.S_LOCKOUT~q\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \u_fsm|state.S_CHGERR~q\,
	datad => \u_fsm|state.S_ERROR~q\,
	combout => \u_fsm|Selector48~2_combout\);

-- Location: LCCOMB_X7_Y21_N16
\u_fsm|Selector48~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector48~3_combout\ = (\u_fsm|Selector48~2_combout\) # ((!\u_fsm|LessThan5~0_combout\ & ((\u_fsm|state.S_NEW1~q\) # (\u_fsm|state.S_NEW2~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|LessThan5~0_combout\,
	datab => \u_fsm|Selector48~2_combout\,
	datac => \u_fsm|state.S_NEW1~q\,
	datad => \u_fsm|state.S_NEW2~q\,
	combout => \u_fsm|Selector48~3_combout\);

-- Location: LCCOMB_X8_Y18_N24
\u_seg|idx[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|idx[0]~0_combout\ = \u_seg|idx\(0) $ (\u_clk|t_ms~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_seg|idx\(0),
	datad => \u_clk|t_ms~q\,
	combout => \u_seg|idx[0]~0_combout\);

-- Location: FF_X8_Y18_N25
\u_seg|idx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|idx[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|idx\(0));

-- Location: LCCOMB_X8_Y18_N2
\u_seg|idx[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|idx[1]~1_combout\ = \u_seg|idx\(1) $ (((\u_seg|idx\(0) & \u_clk|t_ms~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_seg|idx\(0),
	datac => \u_seg|idx\(1),
	datad => \u_clk|t_ms~q\,
	combout => \u_seg|idx[1]~1_combout\);

-- Location: FF_X8_Y18_N3
\u_seg|idx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|idx[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|idx\(1));

-- Location: LCCOMB_X9_Y22_N22
\u_fsm|LessThan4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan4~0_combout\ = (\u_fsm|count\(2)) # (\u_fsm|count\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|count\(2),
	datac => \u_fsm|count\(1),
	combout => \u_fsm|LessThan4~0_combout\);

-- Location: LCCOMB_X9_Y22_N2
\u_fsm|Selector43~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector43~0_combout\ = (\u_fsm|state.S_ERROR~q\) # ((\u_fsm|state.S_CHGERR~q\) # ((!\u_fsm|LessThan4~0_combout\ & !\u_fsm|WideOr16~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|LessThan4~0_combout\,
	datab => \u_fsm|state.S_ERROR~q\,
	datac => \u_fsm|state.S_CHGERR~q\,
	datad => \u_fsm|WideOr16~0_combout\,
	combout => \u_fsm|Selector43~0_combout\);

-- Location: LCCOMB_X10_Y22_N30
\u_fsm|LessThan3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|LessThan3~0_combout\ = (\u_fsm|count\(1)) # ((\u_fsm|count\(0)) # (\u_fsm|count\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datac => \u_fsm|count\(0),
	datad => \u_fsm|count\(2),
	combout => \u_fsm|LessThan3~0_combout\);

-- Location: LCCOMB_X8_Y22_N12
\u_fsm|process_1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|process_1~2_combout\ = (\u_fsm|intrusion~q\) # ((\u_fsm|state.S_NEW2~q\) # ((\u_fsm|state.S_NEWCHK~q\) # (\u_fsm|state.S_NEW1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|intrusion~q\,
	datab => \u_fsm|state.S_NEW2~q\,
	datac => \u_fsm|state.S_NEWCHK~q\,
	datad => \u_fsm|state.S_NEW1~q\,
	combout => \u_fsm|process_1~2_combout\);

-- Location: LCCOMB_X8_Y22_N24
\u_fsm|process_1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|process_1~1_combout\ = (!\u_fsm|state.S_SAVED~q\ & !\u_fsm|state.S_UNLOCKED~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|state.S_SAVED~q\,
	datad => \u_fsm|state.S_UNLOCKED~q\,
	combout => \u_fsm|process_1~1_combout\);

-- Location: LCCOMB_X8_Y22_N18
\u_fsm|process_1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|process_1~3_combout\ = (\u_fsm|process_1~2_combout\) # ((\u_fsm|state.S_CHGERR~q\) # ((!\u_fsm|process_1~1_combout\) # (!\u_door|stable~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|process_1~2_combout\,
	datab => \u_fsm|state.S_CHGERR~q\,
	datac => \u_door|stable~q\,
	datad => \u_fsm|process_1~1_combout\,
	combout => \u_fsm|process_1~3_combout\);

-- Location: LCCOMB_X7_Y20_N4
\u_fsm|intrusion~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|intrusion~0_combout\ = (!\u_fsm|Selector34~2_combout\ & (\rst~q\ & ((\u_fsm|intrusion~q\) # (!\u_fsm|process_1~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|process_1~3_combout\,
	datab => \u_fsm|Selector34~2_combout\,
	datac => \u_fsm|intrusion~q\,
	datad => \rst~q\,
	combout => \u_fsm|intrusion~0_combout\);

-- Location: FF_X7_Y20_N5
\u_fsm|intrusion\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|intrusion~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|intrusion~q\);

-- Location: LCCOMB_X10_Y22_N4
\u_fsm|Selector38~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector38~2_combout\ = (\u_fsm|state.S_SAVED~q\) # ((\u_fsm|state.S_LOCKOUT~q\) # ((\u_fsm|intrusion~q\ & !\u_fsm|state.S_LOCKED~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|intrusion~q\,
	datab => \u_fsm|state.S_LOCKED~q\,
	datac => \u_fsm|state.S_SAVED~q\,
	datad => \u_fsm|state.S_LOCKOUT~q\,
	combout => \u_fsm|Selector38~2_combout\);

-- Location: LCCOMB_X10_Y22_N6
\u_fsm|Selector38~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector38~3_combout\ = (\u_fsm|Selector38~2_combout\) # ((!\u_fsm|LessThan3~0_combout\ & ((\u_fsm|state.S_NEW1~q\) # (\u_fsm|state.S_NEW2~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|LessThan3~0_combout\,
	datab => \u_fsm|state.S_NEW1~q\,
	datac => \u_fsm|Selector38~2_combout\,
	datad => \u_fsm|state.S_NEW2~q\,
	combout => \u_fsm|Selector38~3_combout\);

-- Location: LCCOMB_X9_Y22_N4
\u_seg|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux0~0_combout\ = (\u_seg|idx\(0) & ((\u_fsm|Selector43~0_combout\) # ((\u_seg|idx\(1))))) # (!\u_seg|idx\(0) & (((!\u_seg|idx\(1) & \u_fsm|Selector38~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|idx\(0),
	datab => \u_fsm|Selector43~0_combout\,
	datac => \u_seg|idx\(1),
	datad => \u_fsm|Selector38~3_combout\,
	combout => \u_seg|Mux0~0_combout\);

-- Location: LCCOMB_X10_Y20_N12
\u_fsm|Selector54~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector54~0_combout\ = (\u_fsm|state.S_LOCKED~q\) # (!\u_fsm|intrusion~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|intrusion~q\,
	combout => \u_fsm|Selector54~0_combout\);

-- Location: LCCOMB_X9_Y22_N28
\u_fsm|Selector54~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector54~1_combout\ = (\u_fsm|Selector54~0_combout\ & ((\u_fsm|count\(2)) # ((!\u_fsm|state.S_NEW1~q\ & !\u_fsm|state.S_NEW2~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEW1~q\,
	datab => \u_fsm|state.S_NEW2~q\,
	datac => \u_fsm|count\(2),
	datad => \u_fsm|Selector54~0_combout\,
	combout => \u_fsm|Selector54~1_combout\);

-- Location: LCCOMB_X12_Y20_N18
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \u_fsm|Add7~10_combout\ $ (VCC)
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\u_fsm|Add7~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~10_combout\,
	datad => VCC,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X12_Y20_N20
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\u_fsm|Add7~12_combout\ & (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\u_fsm|Add7~12_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\u_fsm|Add7~12_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~12_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X12_Y20_N22
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\u_fsm|Add7~14_combout\ & (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ $ (GND))) # (!\u_fsm|Add7~14_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & VCC))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\u_fsm|Add7~14_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~14_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X12_Y20_N24
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X12_Y20_N30
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55_combout\);

-- Location: LCCOMB_X12_Y20_N28
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54_combout\ = (\u_fsm|Add7~14_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~14_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54_combout\);

-- Location: LCCOMB_X13_Y20_N4
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56_combout\ = (\u_fsm|Add7~12_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~12_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56_combout\);

-- Location: LCCOMB_X12_Y20_N0
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57_combout\);

-- Location: LCCOMB_X12_Y20_N26
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58_combout\ = (\u_fsm|Add7~10_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~10_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58_combout\);

-- Location: LCCOMB_X12_Y20_N2
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59_combout\);

-- Location: LCCOMB_X12_Y20_N6
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~61\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~61_combout\ = (\u_fsm|Add7~8_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~8_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~61_combout\);

-- Location: LCCOMB_X12_Y20_N4
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~60_combout\ = (\u_fsm|Add7~8_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~8_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~60_combout\);

-- Location: LCCOMB_X12_Y20_N8
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~61_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~60_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~61_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~60_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~61_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[24]~60_combout\,
	datad => VCC,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X12_Y20_N10
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~58_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[25]~59_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X12_Y20_N12
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57_combout\)))))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~56_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[26]~57_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X12_Y20_N14
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~55_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[27]~54_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\);

-- Location: LCCOMB_X12_Y20_N16
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X10_Y20_N14
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65_combout\ = (\u_fsm|Add7~8_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~8_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65_combout\);

-- Location: LCCOMB_X10_Y20_N24
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66_combout\);

-- Location: LCCOMB_X10_Y20_N16
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~68\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~68_combout\ = (\u_fsm|Add7~6_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~6_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~68_combout\);

-- Location: LCCOMB_X10_Y20_N6
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~67\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\ = (\u_fsm|Add7~6_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~6_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\);

-- Location: LCCOMB_X11_Y20_N6
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~68_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~68_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~68_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\,
	datad => VCC,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X11_Y20_N8
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~65_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[33]~66_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X11_Y20_N30
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- (\u_fsm|Add7~14_combout\)) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~14_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\);

-- Location: LCCOMB_X11_Y20_N4
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62_combout\);

-- Location: LCCOMB_X11_Y20_N22
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63_combout\);

-- Location: LCCOMB_X11_Y20_N24
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- ((\u_fsm|Add7~12_combout\))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \u_fsm|Add7~12_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\);

-- Location: LCCOMB_X11_Y20_N26
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- (\u_fsm|Add7~10_combout\)) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~10_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\);

-- Location: LCCOMB_X11_Y20_N20
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64_combout\);

-- Location: LCCOMB_X11_Y20_N10
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64_combout\)))))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~64_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X11_Y20_N12
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~63_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\);

-- Location: LCCOMB_X11_Y20_N14
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ & ((((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62_combout\))))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\) # 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62_combout\) # (GND))))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\) # ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62_combout\) # 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~62_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\);

-- Location: LCCOMB_X11_Y20_N16
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ = !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\);

-- Location: LCCOMB_X11_Y21_N4
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72_combout\);

-- Location: LCCOMB_X10_Y20_N26
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (\u_fsm|Add7~8_combout\)) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~8_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\);

-- Location: LCCOMB_X11_Y21_N30
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73_combout\ = (\u_fsm|Add7~6_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~6_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73_combout\);

-- Location: LCCOMB_X11_Y21_N24
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74_combout\);

-- Location: LCCOMB_X10_Y20_N22
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~75\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~75_combout\ = (\u_fsm|Add7~4_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~4_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~75_combout\);

-- Location: LCCOMB_X10_Y20_N0
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~76\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~76_combout\ = (\u_fsm|Add7~4_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~4_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~76_combout\);

-- Location: LCCOMB_X10_Y21_N12
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~75_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~76_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~75_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~76_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~75_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[40]~76_combout\,
	datad => VCC,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X10_Y21_N14
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~73_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[41]~74_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X10_Y21_N16
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\)))))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~72_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X10_Y21_N0
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69_combout\);

-- Location: LCCOMB_X11_Y20_N18
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\) # 
-- ((!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[36]~93_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\);

-- Location: LCCOMB_X11_Y20_N2
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70_combout\ = (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70_combout\);

-- Location: LCCOMB_X10_Y21_N28
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\) # 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[35]~94_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\);

-- Location: LCCOMB_X11_Y20_N0
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71_combout\ = (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71_combout\);

-- Location: LCCOMB_X11_Y20_N28
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\) # 
-- ((!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[34]~95_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\);

-- Location: LCCOMB_X10_Y21_N18
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~71_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\);

-- Location: LCCOMB_X10_Y21_N20
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ & ((((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\))))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70_combout\) # 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\) # (GND))))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70_combout\) # ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\) # 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~70_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\);

-- Location: LCCOMB_X10_Y21_N22
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~69_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\);

-- Location: LCCOMB_X10_Y21_N24
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ = \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\);

-- Location: LCCOMB_X10_Y21_N6
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\);

-- Location: LCCOMB_X10_Y20_N8
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\) # 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[42]~96_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\);

-- Location: LCCOMB_X10_Y21_N2
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & 
-- (\u_fsm|Add7~6_combout\)) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~6_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\);

-- Location: LCCOMB_X10_Y21_N26
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\);

-- Location: LCCOMB_X11_Y21_N16
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84_combout\ = (\u_fsm|Add7~4_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~4_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84_combout\);

-- Location: LCCOMB_X8_Y21_N30
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85_combout\);

-- Location: LCCOMB_X10_Y21_N30
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~78\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~78_combout\ = (\u_fsm|Add7~2_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~2_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~78_combout\);

-- Location: LCCOMB_X11_Y21_N6
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~77\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~77_combout\ = (\u_fsm|Add7~2_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~2_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~77_combout\);

-- Location: LCCOMB_X9_Y21_N0
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~0_combout\ = (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~78_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~77_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~78_combout\) # (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~77_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~78_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[48]~77_combout\,
	datad => VCC,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~0_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\);

-- Location: LCCOMB_X9_Y21_N2
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~2_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~84_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[49]~85_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~2_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\);

-- Location: LCCOMB_X9_Y21_N4
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~4_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ & ((((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\)))))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~4_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\);

-- Location: LCCOMB_X9_Y21_N6
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~6_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ & (((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\ & 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\)))
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~6_combout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\);

-- Location: LCCOMB_X10_Y21_N4
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~79\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~79_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~79_combout\);

-- Location: LCCOMB_X9_Y21_N28
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~89\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~89_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\) # 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[45]~86_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~89_combout\);

-- Location: LCCOMB_X9_Y21_N26
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~90\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~90_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\) # 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[44]~87_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~90_combout\);

-- Location: LCCOMB_X10_Y21_N10
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~80\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~80_combout\ = (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~80_combout\);

-- Location: LCCOMB_X10_Y21_N8
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~81\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~81_combout\ = (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~81_combout\);

-- Location: LCCOMB_X10_Y20_N10
\u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~91\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~91_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\) # 
-- ((!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[43]~88_combout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~91_combout\);

-- Location: LCCOMB_X9_Y21_N8
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~9_cout\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~81_combout\) # ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~91_combout\) # 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~81_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[52]~91_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~9_cout\);

-- Location: LCCOMB_X9_Y21_N10
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~11_cout\ = CARRY((!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~90_combout\ & (!\u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~80_combout\ & 
-- !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~90_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[53]~80_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~9_cout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~11_cout\);

-- Location: LCCOMB_X9_Y21_N12
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~13_cout\ = CARRY((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~79_combout\) # ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~89_combout\) # 
-- (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~79_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[54]~89_combout\,
	datad => VCC,
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~11_cout\,
	cout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~13_cout\);

-- Location: LCCOMB_X9_Y21_N14
\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ = !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~13_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~13_cout\,
	combout => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\);

-- Location: LCCOMB_X8_Y21_N4
\u_fsm|Selector53~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector53~0_combout\ = (\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\) # 
-- (\u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~82_combout\,
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[51]~92_combout\,
	combout => \u_fsm|Selector53~0_combout\);

-- Location: LCCOMB_X8_Y21_N16
\u_fsm|Selector55~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector55~3_combout\ = (\u_fsm|state.S_LOCKOUT~q\ & !\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\,
	combout => \u_fsm|Selector55~3_combout\);

-- Location: LCCOMB_X8_Y21_N18
\u_fsm|Selector53~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector53~1_combout\ = ((\u_fsm|Selector53~0_combout\) # ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~6_combout\ & \u_fsm|Selector55~3_combout\))) # (!\u_fsm|Selector54~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector54~1_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~6_combout\,
	datac => \u_fsm|Selector53~0_combout\,
	datad => \u_fsm|Selector55~3_combout\,
	combout => \u_fsm|Selector53~1_combout\);

-- Location: LCCOMB_X8_Y21_N24
\u_seg|Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux0~1_combout\ = (\u_seg|idx\(1) & ((\u_seg|Mux0~0_combout\ & ((\u_fsm|Selector53~1_combout\))) # (!\u_seg|Mux0~0_combout\ & (\u_fsm|Selector48~3_combout\)))) # (!\u_seg|idx\(1) & (((\u_seg|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector48~3_combout\,
	datab => \u_seg|idx\(1),
	datac => \u_seg|Mux0~0_combout\,
	datad => \u_fsm|Selector53~1_combout\,
	combout => \u_seg|Mux0~1_combout\);

-- Location: LCCOMB_X9_Y20_N24
\u_fsm|Selector47~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector47~3_combout\ = (!\u_fsm|state.S_UNLOCKED~q\ & ((\u_fsm|state.S_LOCKED~q\) # (\u_fsm|intrusion~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_UNLOCKED~q\,
	datab => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|intrusion~q\,
	combout => \u_fsm|Selector47~3_combout\);

-- Location: LCCOMB_X8_Y22_N10
\u_fsm|WideOr12~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|WideOr12~0_combout\ = (!\u_fsm|state.S_NEWCHK~q\ & (!\u_fsm|state.S_ENTERING~q\ & !\u_fsm|state.S_CHECK~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEWCHK~q\,
	datac => \u_fsm|state.S_ENTERING~q\,
	datad => \u_fsm|state.S_CHECK~q\,
	combout => \u_fsm|WideOr12~0_combout\);

-- Location: LCCOMB_X10_Y22_N0
\u_fsm|Selector57~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector57~0_combout\ = (\u_fsm|state.S_NEW2~q\ & (((\u_fsm|state.S_LOCKOUT~q\ & \u_fsm|timer\(0))) # (!\u_fsm|count\(2)))) # (!\u_fsm|state.S_NEW2~q\ & (\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|timer\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEW2~q\,
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|timer\(0),
	datad => \u_fsm|count\(2),
	combout => \u_fsm|Selector57~0_combout\);

-- Location: LCCOMB_X10_Y22_N22
\u_fsm|Selector57~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector57~1_combout\ = ((\u_fsm|Selector57~0_combout\) # ((!\u_fsm|count\(2) & !\u_fsm|WideOr12~0_combout\))) # (!\u_fsm|Selector47~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(2),
	datab => \u_fsm|Selector47~3_combout\,
	datac => \u_fsm|WideOr12~0_combout\,
	datad => \u_fsm|Selector57~0_combout\,
	combout => \u_fsm|Selector57~1_combout\);

-- Location: LCCOMB_X10_Y19_N12
\u_fsm|Selector47~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector47~2_combout\ = (\u_fsm|state.S_ENTERING~q\) # ((\u_fsm|state.S_NEWCHK~q\) # ((\u_fsm|state.S_NEW2~q\) # (\u_fsm|state.S_CHECK~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_ENTERING~q\,
	datab => \u_fsm|state.S_NEWCHK~q\,
	datac => \u_fsm|state.S_NEW2~q\,
	datad => \u_fsm|state.S_CHECK~q\,
	combout => \u_fsm|Selector47~2_combout\);

-- Location: LCCOMB_X10_Y22_N16
\u_fsm|Selector47~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector47~4_combout\ = ((!\u_fsm|count\(1) & (\u_fsm|Selector47~2_combout\ & !\u_fsm|count\(2)))) # (!\u_fsm|Selector47~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|count\(1),
	datab => \u_fsm|Selector47~3_combout\,
	datac => \u_fsm|Selector47~2_combout\,
	datad => \u_fsm|count\(2),
	combout => \u_fsm|Selector47~4_combout\);

-- Location: LCCOMB_X10_Y22_N28
\u_fsm|Selector39~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector39~0_combout\ = (\u_fsm|intrusion~q\) # (\u_fsm|state.S_LOCKED~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|intrusion~q\,
	datad => \u_fsm|state.S_LOCKED~q\,
	combout => \u_fsm|Selector39~0_combout\);

-- Location: LCCOMB_X10_Y22_N14
\u_fsm|Selector42~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector42~0_combout\ = (\u_fsm|state.S_LOCKOUT~q\) # (((\u_fsm|Selector47~2_combout\ & !\u_fsm|LessThan3~0_combout\)) # (!\u_fsm|Selector39~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datab => \u_fsm|Selector47~2_combout\,
	datac => \u_fsm|LessThan3~0_combout\,
	datad => \u_fsm|Selector39~0_combout\,
	combout => \u_fsm|Selector42~0_combout\);

-- Location: LCCOMB_X13_Y18_N30
\u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~37_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~37_combout\);

-- Location: LCCOMB_X13_Y18_N28
\u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~36_combout\ = (\u_fsm|Add7~14_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~14_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~36_combout\);

-- Location: LCCOMB_X13_Y18_N10
\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39_combout\);

-- Location: LCCOMB_X13_Y18_N16
\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38_combout\ = (\u_fsm|Add7~12_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~12_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38_combout\);

-- Location: LCCOMB_X13_Y18_N12
\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40_combout\ = (\u_fsm|Add7~10_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~10_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40_combout\);

-- Location: LCCOMB_X13_Y18_N8
\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41_combout\);

-- Location: LCCOMB_X12_Y18_N0
\u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~42_combout\ = (\u_fsm|Add7~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Add7~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~42_combout\);

-- Location: LCCOMB_X13_Y18_N14
\u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~43_combout\ = (\u_fsm|Add7~8_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~43_combout\);

-- Location: LCCOMB_X13_Y18_N18
\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~42_combout\) # (\u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~43_combout\)))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~42_combout\) # (\u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~43_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~42_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[15]~43_combout\,
	datad => VCC,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X13_Y18_N20
\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41_combout\)))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40_combout\ & 
-- (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41_combout\)))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~40_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[16]~41_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X13_Y18_N22
\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38_combout\)))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38_combout\)))))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~39_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[17]~38_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X13_Y18_N24
\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~37_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~36_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~37_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[18]~36_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X13_Y18_N26
\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X13_Y22_N24
\u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~44_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~44_combout\);

-- Location: LCCOMB_X13_Y22_N28
\u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~64\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~64_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- ((\u_fsm|Add7~12_combout\))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~12_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~64_combout\);

-- Location: LCCOMB_X13_Y22_N22
\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45_combout\);

-- Location: LCCOMB_X13_Y22_N2
\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- (\u_fsm|Add7~10_combout\)) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~10_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\);

-- Location: LCCOMB_X13_Y22_N16
\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Add7~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46_combout\);

-- Location: LCCOMB_X13_Y22_N0
\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47_combout\);

-- Location: LCCOMB_X13_Y22_N26
\u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~48_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Add7~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~48_combout\);

-- Location: LCCOMB_X13_Y22_N4
\u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~49_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \u_fsm|Add7~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~6_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~49_combout\);

-- Location: LCCOMB_X13_Y22_N6
\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~48_combout\) # (\u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~49_combout\)))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~48_combout\) # (\u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~48_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[20]~49_combout\,
	datad => VCC,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X13_Y22_N8
\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47_combout\)))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46_combout\ & 
-- (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47_combout\)))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~46_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[21]~47_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X13_Y22_N10
\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\)))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\)))))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~45_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X13_Y22_N12
\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~44_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~64_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~44_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[23]~64_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X13_Y22_N14
\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X13_Y22_N20
\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\u_fsm|Add7~8_combout\))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\);

-- Location: LCCOMB_X12_Y22_N26
\u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~62_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\) # 
-- ((\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|StageOut[22]~65_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~62_combout\);

-- Location: LCCOMB_X13_Y22_N18
\u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~50_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~50_combout\);

-- Location: LCCOMB_X12_Y22_N24
\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51_combout\);

-- Location: LCCOMB_X12_Y22_N30
\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52_combout\ = (\u_fsm|Add7~6_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~6_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52_combout\);

-- Location: LCCOMB_X12_Y22_N8
\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53_combout\);

-- Location: LCCOMB_X12_Y22_N6
\u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~54_combout\ = (\u_fsm|Add7~4_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~4_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~54_combout\);

-- Location: LCCOMB_X12_Y22_N28
\u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~55_combout\ = (\u_fsm|Add7~4_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Add7~4_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~55_combout\);

-- Location: LCCOMB_X12_Y22_N12
\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~54_combout\) # (\u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~55_combout\)))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~54_combout\) # (\u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~55_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~54_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[25]~55_combout\,
	datad => VCC,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X12_Y22_N14
\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53_combout\)))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52_combout\ & 
-- (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53_combout\)))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~52_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[26]~53_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X12_Y22_N16
\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51_combout\)))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51_combout\)))))
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~51_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X12_Y22_N18
\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~62_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~50_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~62_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[28]~50_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X12_Y22_N20
\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\);

-- Location: LCCOMB_X12_Y22_N4
\u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~63\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~63_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\) # 
-- ((!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[27]~66_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~63_combout\);

-- Location: LCCOMB_X12_Y22_N22
\u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~56_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~56_combout\);

-- Location: LCCOMB_X11_Y22_N6
\u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~57_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~57_combout\);

-- Location: LCCOMB_X12_Y22_N10
\u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~67\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~67_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- ((\u_fsm|Add7~6_combout\))) # (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datab => \u_fsm|Add7~6_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~67_combout\);

-- Location: LCCOMB_X12_Y22_N2
\u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~59\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~59_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~59_combout\);

-- Location: LCCOMB_X11_Y22_N8
\u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~58_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \u_fsm|Add7~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~4_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~58_combout\);

-- Location: LCCOMB_X11_Y22_N10
\u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~60_combout\ = (\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \u_fsm|Add7~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~2_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~60_combout\);

-- Location: LCCOMB_X11_Y22_N0
\u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~61\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~61_combout\ = (!\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \u_fsm|Add7~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \u_fsm|Add7~2_combout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~61_combout\);

-- Location: LCCOMB_X11_Y22_N20
\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ = CARRY((\u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~60_combout\) # (\u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~61_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~60_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[30]~61_combout\,
	datad => VCC,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\);

-- Location: LCCOMB_X11_Y22_N22
\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~59_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~58_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~59_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[31]~58_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\);

-- Location: LCCOMB_X11_Y22_N24
\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ & ((\u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~57_combout\) # 
-- (\u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~67_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~57_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[32]~67_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\);

-- Location: LCCOMB_X11_Y22_N26
\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ = CARRY((!\u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~63_combout\ & (!\u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~56_combout\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~63_combout\,
	datab => \u_fsm|Div0|auto_generated|divider|divider|StageOut[33]~56_combout\,
	datad => VCC,
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\,
	cout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\);

-- Location: LCCOMB_X11_Y22_N28
\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ = \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\,
	combout => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\);

-- Location: LCCOMB_X11_Y22_N2
\u_fsm|Selector52~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector52~0_combout\ = (\u_fsm|intrusion~q\ & (\u_fsm|state.S_LOCKOUT~q\ & ((!\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\)))) # (!\u_fsm|intrusion~q\ & (((\u_fsm|state.S_LOCKOUT~q\ & 
-- !\u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\)) # (!\u_fsm|state.S_LOCKED~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|intrusion~q\,
	datab => \u_fsm|state.S_LOCKOUT~q\,
	datac => \u_fsm|state.S_LOCKED~q\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	combout => \u_fsm|Selector52~0_combout\);

-- Location: LCCOMB_X11_Y22_N16
\u_fsm|Selector52~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector52~1_combout\ = (\u_fsm|state.S_SAVED~q\) # ((\u_fsm|Selector52~0_combout\) # ((\u_fsm|Selector47~2_combout\ & !\u_fsm|LessThan5~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector47~2_combout\,
	datab => \u_fsm|LessThan5~0_combout\,
	datac => \u_fsm|state.S_SAVED~q\,
	datad => \u_fsm|Selector52~0_combout\,
	combout => \u_fsm|Selector52~1_combout\);

-- Location: LCCOMB_X11_Y22_N18
\u_seg|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux4~0_combout\ = (\u_seg|idx\(0) & (((\u_seg|idx\(1))))) # (!\u_seg|idx\(0) & ((\u_seg|idx\(1) & ((\u_fsm|Selector52~1_combout\))) # (!\u_seg|idx\(1) & (\u_fsm|Selector42~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector42~0_combout\,
	datab => \u_seg|idx\(0),
	datac => \u_seg|idx\(1),
	datad => \u_fsm|Selector52~1_combout\,
	combout => \u_seg|Mux4~0_combout\);

-- Location: LCCOMB_X11_Y22_N30
\u_seg|Mux4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux4~1_combout\ = (\u_seg|idx\(0) & ((\u_seg|Mux4~0_combout\ & (\u_fsm|Selector57~1_combout\)) # (!\u_seg|Mux4~0_combout\ & ((\u_fsm|Selector47~4_combout\))))) # (!\u_seg|idx\(0) & (((\u_seg|Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector57~1_combout\,
	datab => \u_seg|idx\(0),
	datac => \u_fsm|Selector47~4_combout\,
	datad => \u_seg|Mux4~0_combout\,
	combout => \u_seg|Mux4~1_combout\);

-- Location: LCCOMB_X8_Y22_N16
\u_fsm|Selector51~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector51~2_combout\ = (\u_fsm|state.S_NEWCHK~q\) # ((\u_fsm|state.S_ENTERING~q\) # ((\u_fsm|state.S_CHECK~q\) # (!\u_fsm|WideOr16~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEWCHK~q\,
	datab => \u_fsm|state.S_ENTERING~q\,
	datac => \u_fsm|WideOr16~0_combout\,
	datad => \u_fsm|state.S_CHECK~q\,
	combout => \u_fsm|Selector51~2_combout\);

-- Location: LCCOMB_X9_Y22_N0
\u_fsm|Selector46~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector46~0_combout\ = ((\u_fsm|state.S_LOCKOUT~q\) # ((!\u_fsm|LessThan4~0_combout\ & \u_fsm|Selector51~2_combout\))) # (!\u_fsm|Selector39~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|LessThan4~0_combout\,
	datab => \u_fsm|Selector39~0_combout\,
	datac => \u_fsm|Selector51~2_combout\,
	datad => \u_fsm|state.S_LOCKOUT~q\,
	combout => \u_fsm|Selector46~0_combout\);

-- Location: LCCOMB_X9_Y22_N6
\u_fsm|Selector39~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector39~1_combout\ = (!\u_fsm|state.S_ERROR~q\ & (!\u_fsm|state.S_CHGERR~q\ & ((\u_fsm|intrusion~q\) # (\u_fsm|state.S_LOCKED~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|intrusion~q\,
	datab => \u_fsm|state.S_ERROR~q\,
	datac => \u_fsm|state.S_CHGERR~q\,
	datad => \u_fsm|state.S_LOCKED~q\,
	combout => \u_fsm|Selector39~1_combout\);

-- Location: LCCOMB_X8_Y22_N14
\u_fsm|Selector41~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector41~0_combout\ = ((!\u_fsm|LessThan3~0_combout\ & ((!\u_fsm|WideOr16~0_combout\) # (!\u_fsm|WideOr12~0_combout\)))) # (!\u_fsm|Selector39~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|WideOr12~0_combout\,
	datab => \u_fsm|LessThan3~0_combout\,
	datac => \u_fsm|WideOr16~0_combout\,
	datad => \u_fsm|Selector39~1_combout\,
	combout => \u_fsm|Selector41~0_combout\);

-- Location: LCCOMB_X9_Y22_N8
\u_seg|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux3~0_combout\ = (\u_seg|idx\(0) & ((\u_fsm|Selector46~0_combout\) # ((\u_seg|idx\(1))))) # (!\u_seg|idx\(0) & (((!\u_seg|idx\(1) & \u_fsm|Selector41~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|idx\(0),
	datab => \u_fsm|Selector46~0_combout\,
	datac => \u_seg|idx\(1),
	datad => \u_fsm|Selector41~0_combout\,
	combout => \u_seg|Mux3~0_combout\);

-- Location: LCCOMB_X9_Y22_N30
\u_fsm|Selector55~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector55~0_combout\ = ((!\u_fsm|state.S_NEW2~q\ & (!\u_fsm|state.S_NEW1~q\ & \u_fsm|WideOr12~0_combout\))) # (!\u_fsm|count\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEW2~q\,
	datab => \u_fsm|count\(2),
	datac => \u_fsm|state.S_NEW1~q\,
	datad => \u_fsm|WideOr12~0_combout\,
	combout => \u_fsm|Selector55~0_combout\);

-- Location: LCCOMB_X9_Y21_N16
\u_fsm|Selector56~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector56~0_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ & (\u_fsm|Add7~2_combout\)) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ & 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~2_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~0_combout\,
	combout => \u_fsm|Selector56~0_combout\);

-- Location: LCCOMB_X9_Y21_N22
\u_fsm|Selector56~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector56~1_combout\ = (\u_fsm|Selector54~0_combout\ & (\u_fsm|Selector55~0_combout\ & ((\u_fsm|Selector56~0_combout\) # (!\u_fsm|state.S_LOCKOUT~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datab => \u_fsm|Selector54~0_combout\,
	datac => \u_fsm|Selector55~0_combout\,
	datad => \u_fsm|Selector56~0_combout\,
	combout => \u_fsm|Selector56~1_combout\);

-- Location: LCCOMB_X8_Y22_N4
\u_fsm|Selector49~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector49~0_combout\ = (!\u_fsm|state.S_UNLOCKED~q\ & (!\u_fsm|state.S_SAVED~q\ & ((\u_fsm|state.S_LOCKED~q\) # (\u_fsm|intrusion~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKED~q\,
	datab => \u_fsm|state.S_UNLOCKED~q\,
	datac => \u_fsm|state.S_SAVED~q\,
	datad => \u_fsm|intrusion~q\,
	combout => \u_fsm|Selector49~0_combout\);

-- Location: LCCOMB_X8_Y22_N26
\u_fsm|Selector51~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector51~0_combout\ = ((!\u_fsm|LessThan5~0_combout\ & ((!\u_fsm|WideOr16~0_combout\) # (!\u_fsm|WideOr12~0_combout\)))) # (!\u_fsm|Selector49~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|WideOr12~0_combout\,
	datab => \u_fsm|Selector49~0_combout\,
	datac => \u_fsm|WideOr16~0_combout\,
	datad => \u_fsm|LessThan5~0_combout\,
	combout => \u_fsm|Selector51~0_combout\);

-- Location: LCCOMB_X12_Y22_N0
\u_fsm|Selector51~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector51~1_combout\ = (\u_fsm|Selector51~0_combout\) # ((\u_fsm|state.S_LOCKOUT~q\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datab => \u_fsm|Selector51~0_combout\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \u_fsm|Selector51~1_combout\);

-- Location: LCCOMB_X9_Y21_N24
\u_seg|Mux3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux3~1_combout\ = (\u_seg|idx\(1) & ((\u_seg|Mux3~0_combout\ & (\u_fsm|Selector56~1_combout\)) # (!\u_seg|Mux3~0_combout\ & ((\u_fsm|Selector51~1_combout\))))) # (!\u_seg|idx\(1) & (\u_seg|Mux3~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|idx\(1),
	datab => \u_seg|Mux3~0_combout\,
	datac => \u_fsm|Selector56~1_combout\,
	datad => \u_fsm|Selector51~1_combout\,
	combout => \u_seg|Mux3~1_combout\);

-- Location: LCCOMB_X8_Y22_N8
\u_fsm|Selector49~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector49~1_combout\ = (((!\u_fsm|WideOr16~0_combout\ & \u_fsm|LessThan5~0_combout\)) # (!\u_fsm|Selector49~0_combout\)) # (!\u_fsm|WideOr12~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|WideOr12~0_combout\,
	datab => \u_fsm|Selector49~0_combout\,
	datac => \u_fsm|WideOr16~0_combout\,
	datad => \u_fsm|LessThan5~0_combout\,
	combout => \u_fsm|Selector49~1_combout\);

-- Location: LCCOMB_X12_Y21_N16
\u_fsm|Selector49~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector49~2_combout\ = (\u_fsm|Selector49~1_combout\) # ((\u_fsm|state.S_LOCKOUT~q\ & !\u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector49~1_combout\,
	datac => \u_fsm|state.S_LOCKOUT~q\,
	datad => \u_fsm|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \u_fsm|Selector49~2_combout\);

-- Location: LCCOMB_X8_Y22_N6
\u_fsm|Selector39~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector39~2_combout\ = (((\u_fsm|LessThan3~0_combout\ & !\u_fsm|WideOr16~0_combout\)) # (!\u_fsm|Selector39~1_combout\)) # (!\u_fsm|WideOr12~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|WideOr12~0_combout\,
	datab => \u_fsm|LessThan3~0_combout\,
	datac => \u_fsm|WideOr16~0_combout\,
	datad => \u_fsm|Selector39~1_combout\,
	combout => \u_fsm|Selector39~2_combout\);

-- Location: LCCOMB_X9_Y22_N26
\u_fsm|WideOr16~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|WideOr16~1_combout\ = (\u_fsm|WideOr16~0_combout\ & (\u_fsm|state.S_LOCKED~q\ & (!\u_fsm|state.S_CHGERR~q\ & !\u_fsm|state.S_ERROR~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|WideOr16~0_combout\,
	datab => \u_fsm|state.S_LOCKED~q\,
	datac => \u_fsm|state.S_CHGERR~q\,
	datad => \u_fsm|state.S_ERROR~q\,
	combout => \u_fsm|WideOr16~1_combout\);

-- Location: LCCOMB_X9_Y22_N20
\u_fsm|Selector44~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector44~0_combout\ = (\u_fsm|WideOr16~1_combout\) # (((\u_fsm|LessThan4~0_combout\ & !\u_fsm|WideOr16~0_combout\)) # (!\u_fsm|Selector39~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|LessThan4~0_combout\,
	datab => \u_fsm|WideOr16~0_combout\,
	datac => \u_fsm|WideOr16~1_combout\,
	datad => \u_fsm|Selector39~0_combout\,
	combout => \u_fsm|Selector44~0_combout\);

-- Location: LCCOMB_X9_Y22_N14
\u_seg|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux1~0_combout\ = (\u_seg|idx\(0) & (((\u_seg|idx\(1)) # (\u_fsm|Selector44~0_combout\)))) # (!\u_seg|idx\(0) & (\u_fsm|Selector39~2_combout\ & (!\u_seg|idx\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|idx\(0),
	datab => \u_fsm|Selector39~2_combout\,
	datac => \u_seg|idx\(1),
	datad => \u_fsm|Selector44~0_combout\,
	combout => \u_seg|Mux1~0_combout\);

-- Location: LCCOMB_X9_Y21_N18
\u_fsm|Selector54~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector54~2_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ & ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\) # 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\)))) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ & (((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~97_combout\,
	datab => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~4_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|StageOut[50]~83_combout\,
	combout => \u_fsm|Selector54~2_combout\);

-- Location: LCCOMB_X9_Y21_N20
\u_fsm|Selector54~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector54~3_combout\ = (\u_fsm|Selector54~1_combout\ & ((\u_fsm|Selector54~2_combout\) # (!\u_fsm|state.S_LOCKOUT~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datab => \u_fsm|Selector54~1_combout\,
	datad => \u_fsm|Selector54~2_combout\,
	combout => \u_fsm|Selector54~3_combout\);

-- Location: LCCOMB_X9_Y21_N30
\u_seg|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux1~1_combout\ = (\u_seg|idx\(1) & ((\u_seg|Mux1~0_combout\ & ((\u_fsm|Selector54~3_combout\))) # (!\u_seg|Mux1~0_combout\ & (\u_fsm|Selector49~2_combout\)))) # (!\u_seg|idx\(1) & (((\u_seg|Mux1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|idx\(1),
	datab => \u_fsm|Selector49~2_combout\,
	datac => \u_seg|Mux1~0_combout\,
	datad => \u_fsm|Selector54~3_combout\,
	combout => \u_seg|Mux1~1_combout\);

-- Location: LCCOMB_X8_Y22_N30
\u_fsm|Selector45~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector45~0_combout\ = ((\u_fsm|LessThan4~0_combout\ & ((!\u_fsm|WideOr16~0_combout\) # (!\u_fsm|WideOr12~0_combout\)))) # (!\u_fsm|process_1~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|WideOr12~0_combout\,
	datab => \u_fsm|process_1~1_combout\,
	datac => \u_fsm|WideOr16~0_combout\,
	datad => \u_fsm|LessThan4~0_combout\,
	combout => \u_fsm|Selector45~0_combout\);

-- Location: LCCOMB_X9_Y22_N18
\u_fsm|Selector40~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector40~1_combout\ = (((\u_fsm|LessThan3~0_combout\ & \u_fsm|Selector51~2_combout\)) # (!\u_fsm|Selector54~0_combout\)) # (!\u_fsm|Selector40~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector40~0_combout\,
	datab => \u_fsm|LessThan3~0_combout\,
	datac => \u_fsm|Selector51~2_combout\,
	datad => \u_fsm|Selector54~0_combout\,
	combout => \u_fsm|Selector40~1_combout\);

-- Location: LCCOMB_X9_Y22_N10
\u_fsm|Selector50~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector50~3_combout\ = (\u_fsm|LessThan5~0_combout\ & ((\u_fsm|state.S_NEW2~q\) # ((\u_fsm|state.S_NEW1~q\) # (!\u_fsm|WideOr12~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEW2~q\,
	datab => \u_fsm|LessThan5~0_combout\,
	datac => \u_fsm|state.S_NEW1~q\,
	datad => \u_fsm|WideOr12~0_combout\,
	combout => \u_fsm|Selector50~3_combout\);

-- Location: LCCOMB_X9_Y22_N24
\u_fsm|Selector50~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector50~2_combout\ = (\u_fsm|Selector50~3_combout\) # (((!\u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \u_fsm|state.S_LOCKOUT~q\)) # (!\u_fsm|process_1~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector50~3_combout\,
	datab => \u_fsm|process_1~1_combout\,
	datac => \u_fsm|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \u_fsm|state.S_LOCKOUT~q\,
	combout => \u_fsm|Selector50~2_combout\);

-- Location: LCCOMB_X9_Y22_N16
\u_seg|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux2~0_combout\ = (\u_seg|idx\(0) & (((\u_seg|idx\(1))))) # (!\u_seg|idx\(0) & ((\u_seg|idx\(1) & ((\u_fsm|Selector50~2_combout\))) # (!\u_seg|idx\(1) & (\u_fsm|Selector40~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|idx\(0),
	datab => \u_fsm|Selector40~1_combout\,
	datac => \u_seg|idx\(1),
	datad => \u_fsm|Selector50~2_combout\,
	combout => \u_seg|Mux2~0_combout\);

-- Location: LCCOMB_X8_Y21_N12
\u_fsm|Selector55~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector55~1_combout\ = (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & (\u_fsm|Add7~4_combout\)) # (!\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & 
-- ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Add7~4_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datad => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \u_fsm|Selector55~1_combout\);

-- Location: LCCOMB_X8_Y21_N14
\u_fsm|Selector55~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector55~2_combout\ = ((\u_fsm|state.S_LOCKOUT~q\ & (\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\ & \u_fsm|Selector55~1_combout\))) # (!\u_fsm|Selector55~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_LOCKOUT~q\,
	datab => \u_fsm|Selector55~0_combout\,
	datac => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~14_combout\,
	datad => \u_fsm|Selector55~1_combout\,
	combout => \u_fsm|Selector55~2_combout\);

-- Location: LCCOMB_X8_Y21_N2
\u_fsm|Selector55~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector55~4_combout\ = ((\u_fsm|Selector55~2_combout\) # ((\u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~2_combout\ & \u_fsm|Selector55~3_combout\))) # (!\u_fsm|process_1~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~2_combout\,
	datab => \u_fsm|process_1~1_combout\,
	datac => \u_fsm|Selector55~2_combout\,
	datad => \u_fsm|Selector55~3_combout\,
	combout => \u_fsm|Selector55~4_combout\);

-- Location: LCCOMB_X8_Y21_N28
\u_seg|Mux2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux2~1_combout\ = (\u_seg|idx\(0) & ((\u_seg|Mux2~0_combout\ & ((\u_fsm|Selector55~4_combout\))) # (!\u_seg|Mux2~0_combout\ & (\u_fsm|Selector45~0_combout\)))) # (!\u_seg|idx\(0) & (((\u_seg|Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector45~0_combout\,
	datab => \u_seg|idx\(0),
	datac => \u_seg|Mux2~0_combout\,
	datad => \u_fsm|Selector55~4_combout\,
	combout => \u_seg|Mux2~1_combout\);

-- Location: LCCOMB_X8_Y21_N10
\u_seg|Mux11~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux11~0_combout\ = (\u_seg|Mux1~1_combout\ & (\u_seg|Mux3~1_combout\ $ (((!\u_seg|Mux4~1_combout\ & \u_seg|Mux2~1_combout\))))) # (!\u_seg|Mux1~1_combout\ & (!\u_seg|Mux3~1_combout\ & (\u_seg|Mux4~1_combout\ $ (\u_seg|Mux2~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000111000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux4~1_combout\,
	datab => \u_seg|Mux3~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux11~0_combout\);

-- Location: LCCOMB_X8_Y21_N8
\u_seg|Mux11~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux11~1_combout\ = (!\u_seg|Mux0~1_combout\ & !\u_seg|Mux11~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_seg|Mux0~1_combout\,
	datad => \u_seg|Mux11~0_combout\,
	combout => \u_seg|Mux11~1_combout\);

-- Location: FF_X8_Y21_N9
\u_seg|seg_i[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Mux11~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|seg_i\(0));

-- Location: LCCOMB_X7_Y21_N26
\u_seg|Mux10~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux10~0_combout\ = (!\u_seg|Mux3~1_combout\ & (\u_seg|Mux2~1_combout\ & (!\u_seg|Mux1~1_combout\ & \u_seg|Mux0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux3~1_combout\,
	datab => \u_seg|Mux2~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux0~1_combout\,
	combout => \u_seg|Mux10~0_combout\);

-- Location: LCCOMB_X7_Y21_N24
\u_seg|Mux10~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux10~1_combout\ = (\u_seg|Mux3~1_combout\ & ((\u_seg|Mux1~1_combout\) # ((!\u_seg|Mux4~1_combout\ & \u_seg|Mux2~1_combout\)))) # (!\u_seg|Mux3~1_combout\ & (\u_seg|Mux2~1_combout\ & (\u_seg|Mux4~1_combout\ $ (\u_seg|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux3~1_combout\,
	datab => \u_seg|Mux4~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux10~1_combout\);

-- Location: LCCOMB_X7_Y21_N12
\u_seg|Mux10~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux10~2_combout\ = (\u_seg|Mux4~1_combout\ & (!\u_seg|Mux0~1_combout\ & ((!\u_seg|Mux10~1_combout\)))) # (!\u_seg|Mux4~1_combout\ & ((\u_seg|Mux10~0_combout\) # ((!\u_seg|Mux0~1_combout\ & !\u_seg|Mux10~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux4~1_combout\,
	datab => \u_seg|Mux0~1_combout\,
	datac => \u_seg|Mux10~0_combout\,
	datad => \u_seg|Mux10~1_combout\,
	combout => \u_seg|Mux10~2_combout\);

-- Location: FF_X7_Y21_N13
\u_seg|seg_i[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Mux10~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|seg_i\(1));

-- Location: LCCOMB_X7_Y21_N18
\u_seg|Mux9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux9~0_combout\ = (\u_seg|Mux4~1_combout\ & (\u_seg|Mux1~1_combout\ & (\u_seg|Mux3~1_combout\ $ (\u_seg|Mux2~1_combout\)))) # (!\u_seg|Mux4~1_combout\ & (\u_seg|Mux3~1_combout\ & ((\u_seg|Mux1~1_combout\) # (!\u_seg|Mux2~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux3~1_combout\,
	datab => \u_seg|Mux4~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux9~0_combout\);

-- Location: LCCOMB_X7_Y21_N10
\u_seg|Mux9~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux9~1_combout\ = (\u_seg|Mux4~1_combout\ & (!\u_seg|Mux0~1_combout\ & ((!\u_seg|Mux9~0_combout\)))) # (!\u_seg|Mux4~1_combout\ & ((\u_seg|Mux10~0_combout\) # ((!\u_seg|Mux0~1_combout\ & !\u_seg|Mux9~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux4~1_combout\,
	datab => \u_seg|Mux0~1_combout\,
	datac => \u_seg|Mux10~0_combout\,
	datad => \u_seg|Mux9~0_combout\,
	combout => \u_seg|Mux9~1_combout\);

-- Location: FF_X7_Y21_N11
\u_seg|seg_i[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Mux9~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|seg_i\(2));

-- Location: LCCOMB_X7_Y21_N30
\u_seg|Mux8~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux8~1_combout\ = (\u_seg|Mux2~1_combout\ & (\u_seg|Mux4~1_combout\ $ (((!\u_seg|Mux3~1_combout\ & !\u_seg|Mux1~1_combout\))))) # (!\u_seg|Mux2~1_combout\ & ((\u_seg|Mux3~1_combout\ & ((\u_seg|Mux1~1_combout\))) # (!\u_seg|Mux3~1_combout\ & 
-- (\u_seg|Mux4~1_combout\ & !\u_seg|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux3~1_combout\,
	datab => \u_seg|Mux4~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux8~1_combout\);

-- Location: LCCOMB_X7_Y21_N0
\u_seg|Mux8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux8~0_combout\ = (!\u_seg|Mux1~1_combout\ & (\u_seg|Mux2~1_combout\ $ (((\u_seg|Mux3~1_combout\) # (\u_seg|Mux4~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux3~1_combout\,
	datab => \u_seg|Mux4~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux8~0_combout\);

-- Location: LCCOMB_X7_Y21_N28
\u_seg|Mux8~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux8~2_combout\ = (\u_seg|Mux0~1_combout\ & ((\u_seg|Mux8~0_combout\))) # (!\u_seg|Mux0~1_combout\ & (!\u_seg|Mux8~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_seg|Mux0~1_combout\,
	datac => \u_seg|Mux8~1_combout\,
	datad => \u_seg|Mux8~0_combout\,
	combout => \u_seg|Mux8~2_combout\);

-- Location: FF_X7_Y21_N29
\u_seg|seg_i[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Mux8~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|seg_i\(3));

-- Location: LCCOMB_X7_Y21_N4
\u_seg|Mux7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux7~0_combout\ = (\u_seg|Mux3~1_combout\) # ((\u_seg|Mux1~1_combout\) # ((\u_seg|Mux4~1_combout\ & \u_seg|Mux2~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux3~1_combout\,
	datab => \u_seg|Mux4~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux7~0_combout\);

-- Location: LCCOMB_X7_Y21_N6
\u_seg|Mux7~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux7~1_combout\ = (\u_seg|Mux3~1_combout\ & ((\u_seg|Mux1~1_combout\ & ((!\u_seg|Mux2~1_combout\))) # (!\u_seg|Mux1~1_combout\ & (\u_seg|Mux4~1_combout\)))) # (!\u_seg|Mux3~1_combout\ & ((\u_seg|Mux2~1_combout\ & ((!\u_seg|Mux1~1_combout\))) # 
-- (!\u_seg|Mux2~1_combout\ & (\u_seg|Mux4~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux3~1_combout\,
	datab => \u_seg|Mux4~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux7~1_combout\);

-- Location: LCCOMB_X7_Y21_N22
\u_seg|Mux7~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux7~2_combout\ = (\u_seg|Mux0~1_combout\ & (!\u_seg|Mux7~0_combout\)) # (!\u_seg|Mux0~1_combout\ & ((!\u_seg|Mux7~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_seg|Mux0~1_combout\,
	datac => \u_seg|Mux7~0_combout\,
	datad => \u_seg|Mux7~1_combout\,
	combout => \u_seg|Mux7~2_combout\);

-- Location: FF_X7_Y21_N23
\u_seg|seg_i[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Mux7~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|seg_i\(4));

-- Location: LCCOMB_X8_Y21_N6
\u_seg|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux6~0_combout\ = (\u_seg|Mux4~1_combout\ & (!\u_seg|Mux3~1_combout\ & ((\u_seg|Mux1~1_combout\) # (\u_seg|Mux2~1_combout\)))) # (!\u_seg|Mux4~1_combout\ & ((\u_seg|Mux3~1_combout\ & ((\u_seg|Mux2~1_combout\))) # (!\u_seg|Mux3~1_combout\ & 
-- ((!\u_seg|Mux2~1_combout\) # (!\u_seg|Mux1~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011100110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux4~1_combout\,
	datab => \u_seg|Mux3~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux6~0_combout\);

-- Location: LCCOMB_X8_Y21_N26
\u_seg|Mux6~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux6~1_combout\ = (\u_seg|Mux0~1_combout\ & (!\u_seg|Mux1~1_combout\ & (!\u_seg|Mux3~1_combout\ & !\u_seg|Mux6~0_combout\))) # (!\u_seg|Mux0~1_combout\ & (((\u_seg|Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux1~1_combout\,
	datab => \u_seg|Mux0~1_combout\,
	datac => \u_seg|Mux3~1_combout\,
	datad => \u_seg|Mux6~0_combout\,
	combout => \u_seg|Mux6~1_combout\);

-- Location: FF_X8_Y21_N27
\u_seg|seg_i[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Mux6~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|seg_i\(5));

-- Location: LCCOMB_X8_Y21_N22
\u_seg|Mux5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux5~1_combout\ = (\u_seg|Mux1~1_combout\) # ((\u_seg|Mux4~1_combout\ & ((\u_seg|Mux2~1_combout\) # (!\u_seg|Mux3~1_combout\))) # (!\u_seg|Mux4~1_combout\ & ((\u_seg|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux4~1_combout\,
	datab => \u_seg|Mux2~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux3~1_combout\,
	combout => \u_seg|Mux5~1_combout\);

-- Location: LCCOMB_X8_Y21_N20
\u_seg|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux5~0_combout\ = (\u_seg|Mux4~1_combout\ & ((\u_seg|Mux1~1_combout\) # (\u_seg|Mux3~1_combout\ $ (\u_seg|Mux2~1_combout\)))) # (!\u_seg|Mux4~1_combout\ & ((\u_seg|Mux2~1_combout\) # (\u_seg|Mux3~1_combout\ $ (\u_seg|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_seg|Mux4~1_combout\,
	datab => \u_seg|Mux3~1_combout\,
	datac => \u_seg|Mux1~1_combout\,
	datad => \u_seg|Mux2~1_combout\,
	combout => \u_seg|Mux5~0_combout\);

-- Location: LCCOMB_X8_Y21_N0
\u_seg|Mux5~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Mux5~2_combout\ = (\u_seg|Mux0~1_combout\ & (!\u_seg|Mux5~1_combout\)) # (!\u_seg|Mux0~1_combout\ & ((\u_seg|Mux5~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_seg|Mux0~1_combout\,
	datac => \u_seg|Mux5~1_combout\,
	datad => \u_seg|Mux5~0_combout\,
	combout => \u_seg|Mux5~2_combout\);

-- Location: FF_X8_Y21_N1
\u_seg|seg_i[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Mux5~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|seg_i\(6));

-- Location: LCCOMB_X8_Y18_N18
\u_seg|Decoder0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Decoder0~0_combout\ = (!\u_seg|idx\(1) & !\u_seg|idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_seg|idx\(1),
	datad => \u_seg|idx\(0),
	combout => \u_seg|Decoder0~0_combout\);

-- Location: FF_X8_Y18_N19
\u_seg|dig_i[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Decoder0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|dig_i\(0));

-- Location: LCCOMB_X11_Y22_N12
\u_seg|Decoder0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Decoder0~1_combout\ = (!\u_seg|idx\(1) & \u_seg|idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_seg|idx\(1),
	datad => \u_seg|idx\(0),
	combout => \u_seg|Decoder0~1_combout\);

-- Location: FF_X11_Y22_N13
\u_seg|dig_i[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|dig_i\(1));

-- Location: LCCOMB_X11_Y22_N14
\u_seg|Decoder0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Decoder0~2_combout\ = (\u_seg|idx\(1) & !\u_seg|idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_seg|idx\(1),
	datad => \u_seg|idx\(0),
	combout => \u_seg|Decoder0~2_combout\);

-- Location: FF_X11_Y22_N15
\u_seg|dig_i[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Decoder0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|dig_i\(2));

-- Location: LCCOMB_X11_Y22_N4
\u_seg|Decoder0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_seg|Decoder0~3_combout\ = (\u_seg|idx\(1) & \u_seg|idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_seg|idx\(1),
	datad => \u_seg|idx\(0),
	combout => \u_seg|Decoder0~3_combout\);

-- Location: FF_X11_Y22_N5
\u_seg|dig_i[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_seg|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_seg|dig_i\(3));

-- Location: LCCOMB_X1_Y22_N4
\u_buz|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~0_combout\ = \u_buz|tcnt\(0) $ (VCC)
-- \u_buz|Add0~1\ = CARRY(\u_buz|tcnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tcnt\(0),
	datad => VCC,
	combout => \u_buz|Add0~0_combout\,
	cout => \u_buz|Add0~1\);

-- Location: FF_X1_Y22_N5
\u_buz|tcnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(0));

-- Location: LCCOMB_X1_Y22_N6
\u_buz|Add0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~2_combout\ = (\u_buz|tcnt\(1) & (!\u_buz|Add0~1\)) # (!\u_buz|tcnt\(1) & ((\u_buz|Add0~1\) # (GND)))
-- \u_buz|Add0~3\ = CARRY((!\u_buz|Add0~1\) # (!\u_buz|tcnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(1),
	datad => VCC,
	cin => \u_buz|Add0~1\,
	combout => \u_buz|Add0~2_combout\,
	cout => \u_buz|Add0~3\);

-- Location: FF_X1_Y22_N7
\u_buz|tcnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(1));

-- Location: LCCOMB_X1_Y22_N8
\u_buz|Add0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~4_combout\ = (\u_buz|tcnt\(2) & (\u_buz|Add0~3\ $ (GND))) # (!\u_buz|tcnt\(2) & (!\u_buz|Add0~3\ & VCC))
-- \u_buz|Add0~5\ = CARRY((\u_buz|tcnt\(2) & !\u_buz|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tcnt\(2),
	datad => VCC,
	cin => \u_buz|Add0~3\,
	combout => \u_buz|Add0~4_combout\,
	cout => \u_buz|Add0~5\);

-- Location: LCCOMB_X1_Y22_N0
\u_buz|tcnt~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|tcnt~0_combout\ = (\u_buz|Add0~4_combout\ & !\u_buz|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_buz|Add0~4_combout\,
	datad => \u_buz|Equal0~4_combout\,
	combout => \u_buz|tcnt~0_combout\);

-- Location: FF_X1_Y22_N1
\u_buz|tcnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|tcnt~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(2));

-- Location: LCCOMB_X1_Y22_N10
\u_buz|Add0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~6_combout\ = (\u_buz|tcnt\(3) & (!\u_buz|Add0~5\)) # (!\u_buz|tcnt\(3) & ((\u_buz|Add0~5\) # (GND)))
-- \u_buz|Add0~7\ = CARRY((!\u_buz|Add0~5\) # (!\u_buz|tcnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(3),
	datad => VCC,
	cin => \u_buz|Add0~5\,
	combout => \u_buz|Add0~6_combout\,
	cout => \u_buz|Add0~7\);

-- Location: FF_X1_Y22_N11
\u_buz|tcnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(3));

-- Location: LCCOMB_X1_Y22_N12
\u_buz|Add0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~8_combout\ = (\u_buz|tcnt\(4) & (\u_buz|Add0~7\ $ (GND))) # (!\u_buz|tcnt\(4) & (!\u_buz|Add0~7\ & VCC))
-- \u_buz|Add0~9\ = CARRY((\u_buz|tcnt\(4) & !\u_buz|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(4),
	datad => VCC,
	cin => \u_buz|Add0~7\,
	combout => \u_buz|Add0~8_combout\,
	cout => \u_buz|Add0~9\);

-- Location: LCCOMB_X2_Y22_N30
\u_buz|tcnt~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|tcnt~1_combout\ = (!\u_buz|Equal0~4_combout\ & \u_buz|Add0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|Equal0~4_combout\,
	datad => \u_buz|Add0~8_combout\,
	combout => \u_buz|tcnt~1_combout\);

-- Location: FF_X2_Y22_N31
\u_buz|tcnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|tcnt~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(4));

-- Location: LCCOMB_X1_Y22_N14
\u_buz|Add0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~10_combout\ = (\u_buz|tcnt\(5) & (!\u_buz|Add0~9\)) # (!\u_buz|tcnt\(5) & ((\u_buz|Add0~9\) # (GND)))
-- \u_buz|Add0~11\ = CARRY((!\u_buz|Add0~9\) # (!\u_buz|tcnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tcnt\(5),
	datad => VCC,
	cin => \u_buz|Add0~9\,
	combout => \u_buz|Add0~10_combout\,
	cout => \u_buz|Add0~11\);

-- Location: FF_X1_Y22_N15
\u_buz|tcnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(5));

-- Location: LCCOMB_X1_Y22_N16
\u_buz|Add0~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~12_combout\ = (\u_buz|tcnt\(6) & (\u_buz|Add0~11\ $ (GND))) # (!\u_buz|tcnt\(6) & (!\u_buz|Add0~11\ & VCC))
-- \u_buz|Add0~13\ = CARRY((\u_buz|tcnt\(6) & !\u_buz|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(6),
	datad => VCC,
	cin => \u_buz|Add0~11\,
	combout => \u_buz|Add0~12_combout\,
	cout => \u_buz|Add0~13\);

-- Location: LCCOMB_X2_Y22_N20
\u_buz|tcnt~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|tcnt~2_combout\ = (\u_buz|Add0~12_combout\ & !\u_buz|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_buz|Add0~12_combout\,
	datad => \u_buz|Equal0~4_combout\,
	combout => \u_buz|tcnt~2_combout\);

-- Location: FF_X2_Y22_N21
\u_buz|tcnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|tcnt~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(6));

-- Location: LCCOMB_X1_Y22_N18
\u_buz|Add0~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~14_combout\ = (\u_buz|tcnt\(7) & (!\u_buz|Add0~13\)) # (!\u_buz|tcnt\(7) & ((\u_buz|Add0~13\) # (GND)))
-- \u_buz|Add0~15\ = CARRY((!\u_buz|Add0~13\) # (!\u_buz|tcnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tcnt\(7),
	datad => VCC,
	cin => \u_buz|Add0~13\,
	combout => \u_buz|Add0~14_combout\,
	cout => \u_buz|Add0~15\);

-- Location: LCCOMB_X1_Y22_N2
\u_buz|tcnt~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|tcnt~3_combout\ = (!\u_buz|Equal0~4_combout\ & \u_buz|Add0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|Equal0~4_combout\,
	datad => \u_buz|Add0~14_combout\,
	combout => \u_buz|tcnt~3_combout\);

-- Location: FF_X1_Y22_N3
\u_buz|tcnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|tcnt~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(7));

-- Location: LCCOMB_X1_Y22_N20
\u_buz|Add0~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~16_combout\ = (\u_buz|tcnt\(8) & (\u_buz|Add0~15\ $ (GND))) # (!\u_buz|tcnt\(8) & (!\u_buz|Add0~15\ & VCC))
-- \u_buz|Add0~17\ = CARRY((\u_buz|tcnt\(8) & !\u_buz|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tcnt\(8),
	datad => VCC,
	cin => \u_buz|Add0~15\,
	combout => \u_buz|Add0~16_combout\,
	cout => \u_buz|Add0~17\);

-- Location: FF_X1_Y22_N21
\u_buz|tcnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(8));

-- Location: LCCOMB_X1_Y22_N22
\u_buz|Add0~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~18_combout\ = (\u_buz|tcnt\(9) & (!\u_buz|Add0~17\)) # (!\u_buz|tcnt\(9) & ((\u_buz|Add0~17\) # (GND)))
-- \u_buz|Add0~19\ = CARRY((!\u_buz|Add0~17\) # (!\u_buz|tcnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(9),
	datad => VCC,
	cin => \u_buz|Add0~17\,
	combout => \u_buz|Add0~18_combout\,
	cout => \u_buz|Add0~19\);

-- Location: FF_X1_Y22_N23
\u_buz|tcnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(9));

-- Location: LCCOMB_X1_Y22_N24
\u_buz|Add0~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~20_combout\ = (\u_buz|tcnt\(10) & (\u_buz|Add0~19\ $ (GND))) # (!\u_buz|tcnt\(10) & (!\u_buz|Add0~19\ & VCC))
-- \u_buz|Add0~21\ = CARRY((\u_buz|tcnt\(10) & !\u_buz|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tcnt\(10),
	datad => VCC,
	cin => \u_buz|Add0~19\,
	combout => \u_buz|Add0~20_combout\,
	cout => \u_buz|Add0~21\);

-- Location: FF_X1_Y22_N25
\u_buz|tcnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(10));

-- Location: LCCOMB_X1_Y22_N26
\u_buz|Add0~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~22_combout\ = (\u_buz|tcnt\(11) & (!\u_buz|Add0~21\)) # (!\u_buz|tcnt\(11) & ((\u_buz|Add0~21\) # (GND)))
-- \u_buz|Add0~23\ = CARRY((!\u_buz|Add0~21\) # (!\u_buz|tcnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(11),
	datad => VCC,
	cin => \u_buz|Add0~21\,
	combout => \u_buz|Add0~22_combout\,
	cout => \u_buz|Add0~23\);

-- Location: FF_X1_Y22_N27
\u_buz|tcnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|Add0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(11));

-- Location: LCCOMB_X1_Y22_N28
\u_buz|Add0~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~24_combout\ = (\u_buz|tcnt\(12) & (\u_buz|Add0~23\ $ (GND))) # (!\u_buz|tcnt\(12) & (!\u_buz|Add0~23\ & VCC))
-- \u_buz|Add0~25\ = CARRY((\u_buz|tcnt\(12) & !\u_buz|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(12),
	datad => VCC,
	cin => \u_buz|Add0~23\,
	combout => \u_buz|Add0~24_combout\,
	cout => \u_buz|Add0~25\);

-- Location: LCCOMB_X2_Y22_N6
\u_buz|tcnt~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|tcnt~4_combout\ = (!\u_buz|Equal0~4_combout\ & \u_buz|Add0~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|Equal0~4_combout\,
	datad => \u_buz|Add0~24_combout\,
	combout => \u_buz|tcnt~4_combout\);

-- Location: FF_X2_Y22_N7
\u_buz|tcnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|tcnt~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(12));

-- Location: LCCOMB_X1_Y22_N30
\u_buz|Add0~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Add0~26_combout\ = \u_buz|tcnt\(13) $ (\u_buz|Add0~25\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tcnt\(13),
	cin => \u_buz|Add0~25\,
	combout => \u_buz|Add0~26_combout\);

-- Location: LCCOMB_X2_Y22_N12
\u_buz|tcnt~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|tcnt~5_combout\ = (!\u_buz|Equal0~4_combout\ & \u_buz|Add0~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|Equal0~4_combout\,
	datad => \u_buz|Add0~26_combout\,
	combout => \u_buz|tcnt~5_combout\);

-- Location: FF_X2_Y22_N13
\u_buz|tcnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|tcnt~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tcnt\(13));

-- Location: LCCOMB_X2_Y22_N22
\u_buz|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Equal0~3_combout\ = (\u_buz|tcnt\(12) & \u_buz|tcnt\(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(12),
	datad => \u_buz|tcnt\(13),
	combout => \u_buz|Equal0~3_combout\);

-- Location: LCCOMB_X2_Y22_N16
\u_buz|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Equal0~0_combout\ = (!\u_buz|tcnt\(2) & (\u_buz|tcnt\(1) & (\u_buz|tcnt\(0) & !\u_buz|tcnt\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(2),
	datab => \u_buz|tcnt\(1),
	datac => \u_buz|tcnt\(0),
	datad => \u_buz|tcnt\(3),
	combout => \u_buz|Equal0~0_combout\);

-- Location: LCCOMB_X2_Y22_N14
\u_buz|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Equal0~1_combout\ = (!\u_buz|tcnt\(5) & (\u_buz|tcnt\(6) & (\u_buz|tcnt\(4) & \u_buz|tcnt\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(5),
	datab => \u_buz|tcnt\(6),
	datac => \u_buz|tcnt\(4),
	datad => \u_buz|tcnt\(7),
	combout => \u_buz|Equal0~1_combout\);

-- Location: LCCOMB_X2_Y22_N0
\u_buz|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Equal0~2_combout\ = (!\u_buz|tcnt\(11) & (!\u_buz|tcnt\(10) & (!\u_buz|tcnt\(8) & !\u_buz|tcnt\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|tcnt\(11),
	datab => \u_buz|tcnt\(10),
	datac => \u_buz|tcnt\(8),
	datad => \u_buz|tcnt\(9),
	combout => \u_buz|Equal0~2_combout\);

-- Location: LCCOMB_X2_Y22_N28
\u_buz|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Equal0~4_combout\ = (\u_buz|Equal0~3_combout\ & (\u_buz|Equal0~0_combout\ & (\u_buz|Equal0~1_combout\ & \u_buz|Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|Equal0~3_combout\,
	datab => \u_buz|Equal0~0_combout\,
	datac => \u_buz|Equal0~1_combout\,
	datad => \u_buz|Equal0~2_combout\,
	combout => \u_buz|Equal0~4_combout\);

-- Location: LCCOMB_X2_Y22_N24
\u_buz|tone~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|tone~0_combout\ = \u_buz|tone~q\ $ (\u_buz|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_buz|tone~q\,
	datad => \u_buz|Equal0~4_combout\,
	combout => \u_buz|tone~0_combout\);

-- Location: FF_X2_Y22_N25
\u_buz|tone\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|tone~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|tone~q\);

-- Location: LCCOMB_X7_Y20_N12
\u_fsm|siren_t[0]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[0]~9_combout\ = \u_fsm|siren_t\(0) $ (VCC)
-- \u_fsm|siren_t[0]~10\ = CARRY(\u_fsm|siren_t\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|siren_t\(0),
	datad => VCC,
	combout => \u_fsm|siren_t[0]~9_combout\,
	cout => \u_fsm|siren_t[0]~10\);

-- Location: LCCOMB_X7_Y20_N0
\u_fsm|siren_t[6]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[6]~23_combout\ = (!\rst~q\) # (!\u_fsm|process_1~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|process_1~3_combout\,
	datad => \rst~q\,
	combout => \u_fsm|siren_t[6]~23_combout\);

-- Location: LCCOMB_X7_Y20_N18
\u_fsm|siren_t[3]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[3]~15_combout\ = (\u_fsm|siren_t\(3) & (!\u_fsm|siren_t[2]~14\)) # (!\u_fsm|siren_t\(3) & ((\u_fsm|siren_t[2]~14\) # (GND)))
-- \u_fsm|siren_t[3]~16\ = CARRY((!\u_fsm|siren_t[2]~14\) # (!\u_fsm|siren_t\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|siren_t\(3),
	datad => VCC,
	cin => \u_fsm|siren_t[2]~14\,
	combout => \u_fsm|siren_t[3]~15_combout\,
	cout => \u_fsm|siren_t[3]~16\);

-- Location: LCCOMB_X7_Y20_N20
\u_fsm|siren_t[4]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[4]~17_combout\ = (\u_fsm|siren_t\(4) & (\u_fsm|siren_t[3]~16\ $ (GND))) # (!\u_fsm|siren_t\(4) & (!\u_fsm|siren_t[3]~16\ & VCC))
-- \u_fsm|siren_t[4]~18\ = CARRY((\u_fsm|siren_t\(4) & !\u_fsm|siren_t[3]~16\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|siren_t\(4),
	datad => VCC,
	cin => \u_fsm|siren_t[3]~16\,
	combout => \u_fsm|siren_t[4]~17_combout\,
	cout => \u_fsm|siren_t[4]~18\);

-- Location: FF_X7_Y20_N21
\u_fsm|siren_t[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[4]~17_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(4));

-- Location: LCCOMB_X7_Y20_N22
\u_fsm|siren_t[5]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[5]~19_combout\ = (\u_fsm|siren_t\(5) & (!\u_fsm|siren_t[4]~18\)) # (!\u_fsm|siren_t\(5) & ((\u_fsm|siren_t[4]~18\) # (GND)))
-- \u_fsm|siren_t[5]~20\ = CARRY((!\u_fsm|siren_t[4]~18\) # (!\u_fsm|siren_t\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|siren_t\(5),
	datad => VCC,
	cin => \u_fsm|siren_t[4]~18\,
	combout => \u_fsm|siren_t[5]~19_combout\,
	cout => \u_fsm|siren_t[5]~20\);

-- Location: FF_X7_Y20_N23
\u_fsm|siren_t[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[5]~19_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(5));

-- Location: LCCOMB_X7_Y20_N24
\u_fsm|siren_t[6]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[6]~21_combout\ = (\u_fsm|siren_t\(6) & (\u_fsm|siren_t[5]~20\ $ (GND))) # (!\u_fsm|siren_t\(6) & (!\u_fsm|siren_t[5]~20\ & VCC))
-- \u_fsm|siren_t[6]~22\ = CARRY((\u_fsm|siren_t\(6) & !\u_fsm|siren_t[5]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|siren_t\(6),
	datad => VCC,
	cin => \u_fsm|siren_t[5]~20\,
	combout => \u_fsm|siren_t[6]~21_combout\,
	cout => \u_fsm|siren_t[6]~22\);

-- Location: FF_X7_Y20_N25
\u_fsm|siren_t[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[6]~21_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(6));

-- Location: LCCOMB_X7_Y20_N26
\u_fsm|siren_t[7]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[7]~27_combout\ = \u_fsm|siren_t\(7) $ (\u_fsm|siren_t[6]~22\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|siren_t\(7),
	cin => \u_fsm|siren_t[6]~22\,
	combout => \u_fsm|siren_t[7]~27_combout\);

-- Location: FF_X7_Y20_N27
\u_fsm|siren_t[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[7]~27_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(7));

-- Location: LCCOMB_X7_Y20_N10
\u_fsm|siren_t[6]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[6]~24_combout\ = (\u_fsm|siren_t\(7) & (\u_fsm|siren_t\(6) & (\u_fsm|siren_t\(1) & \u_fsm|siren_t\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|siren_t\(7),
	datab => \u_fsm|siren_t\(6),
	datac => \u_fsm|siren_t\(1),
	datad => \u_fsm|siren_t\(0),
	combout => \u_fsm|siren_t[6]~24_combout\);

-- Location: LCCOMB_X7_Y20_N8
\u_fsm|siren_t[6]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[6]~25_combout\ = (((\u_fsm|siren_t[6]~24_combout\ & \u_fsm|siren_t[6]~8_combout\)) # (!\u_clk|t_s~q\)) # (!\u_fsm|intrusion~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|siren_t[6]~24_combout\,
	datab => \u_fsm|siren_t[6]~8_combout\,
	datac => \u_fsm|intrusion~q\,
	datad => \u_clk|t_s~q\,
	combout => \u_fsm|siren_t[6]~25_combout\);

-- Location: LCCOMB_X7_Y20_N6
\u_fsm|siren_t[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[6]~26_combout\ = ((!\rst~q\) # (!\u_fsm|siren_t[6]~25_combout\)) # (!\u_fsm|process_1~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|process_1~3_combout\,
	datac => \u_fsm|siren_t[6]~25_combout\,
	datad => \rst~q\,
	combout => \u_fsm|siren_t[6]~26_combout\);

-- Location: FF_X7_Y20_N13
\u_fsm|siren_t[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[0]~9_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(0));

-- Location: LCCOMB_X7_Y20_N14
\u_fsm|siren_t[1]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[1]~11_combout\ = (\u_fsm|siren_t\(1) & (!\u_fsm|siren_t[0]~10\)) # (!\u_fsm|siren_t\(1) & ((\u_fsm|siren_t[0]~10\) # (GND)))
-- \u_fsm|siren_t[1]~12\ = CARRY((!\u_fsm|siren_t[0]~10\) # (!\u_fsm|siren_t\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|siren_t\(1),
	datad => VCC,
	cin => \u_fsm|siren_t[0]~10\,
	combout => \u_fsm|siren_t[1]~11_combout\,
	cout => \u_fsm|siren_t[1]~12\);

-- Location: FF_X7_Y20_N15
\u_fsm|siren_t[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[1]~11_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(1));

-- Location: LCCOMB_X7_Y20_N16
\u_fsm|siren_t[2]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[2]~13_combout\ = (\u_fsm|siren_t\(2) & (\u_fsm|siren_t[1]~12\ $ (GND))) # (!\u_fsm|siren_t\(2) & (!\u_fsm|siren_t[1]~12\ & VCC))
-- \u_fsm|siren_t[2]~14\ = CARRY((\u_fsm|siren_t\(2) & !\u_fsm|siren_t[1]~12\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|siren_t\(2),
	datad => VCC,
	cin => \u_fsm|siren_t[1]~12\,
	combout => \u_fsm|siren_t[2]~13_combout\,
	cout => \u_fsm|siren_t[2]~14\);

-- Location: FF_X7_Y20_N17
\u_fsm|siren_t[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[2]~13_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(2));

-- Location: FF_X7_Y20_N19
\u_fsm|siren_t[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|siren_t[3]~15_combout\,
	sclr => \u_fsm|siren_t[6]~23_combout\,
	ena => \u_fsm|siren_t[6]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|siren_t\(3));

-- Location: LCCOMB_X7_Y20_N28
\u_fsm|siren_t[6]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|siren_t[6]~8_combout\ = (\u_fsm|siren_t\(3) & (\u_fsm|siren_t\(2) & (\u_fsm|siren_t\(5) & \u_fsm|siren_t\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|siren_t\(3),
	datab => \u_fsm|siren_t\(2),
	datac => \u_fsm|siren_t\(5),
	datad => \u_fsm|siren_t\(4),
	combout => \u_fsm|siren_t[6]~8_combout\);

-- Location: LCCOMB_X7_Y20_N30
\u_fsm|alarm~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|alarm~1_combout\ = (!\u_fsm|siren_t\(7) & (!\u_fsm|siren_t\(6) & \u_fsm|intrusion~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|siren_t\(7),
	datab => \u_fsm|siren_t\(6),
	datac => \u_fsm|intrusion~q\,
	combout => \u_fsm|alarm~1_combout\);

-- Location: LCCOMB_X7_Y20_N2
\u_fsm|alarm\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|alarm~combout\ = (\u_fsm|state.S_LOCKOUT~q\) # ((!\u_fsm|siren_t[6]~8_combout\ & \u_fsm|alarm~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|siren_t[6]~8_combout\,
	datac => \u_fsm|alarm~1_combout\,
	datad => \u_fsm|state.S_LOCKOUT~q\,
	combout => \u_fsm|alarm~combout\);

-- Location: LCCOMB_X6_Y20_N2
\u_buz|scnt[0]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[0]~6_combout\ = \u_buz|scnt\(0) $ (VCC)
-- \u_buz|scnt[0]~7\ = CARRY(\u_buz|scnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|scnt\(0),
	datad => VCC,
	combout => \u_buz|scnt[0]~6_combout\,
	cout => \u_buz|scnt[0]~7\);

-- Location: LCCOMB_X6_Y20_N10
\u_buz|scnt[4]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[4]~16_combout\ = (\u_buz|scnt\(4) & (\u_buz|scnt[3]~15\ $ (GND))) # (!\u_buz|scnt\(4) & (!\u_buz|scnt[3]~15\ & VCC))
-- \u_buz|scnt[4]~17\ = CARRY((\u_buz|scnt\(4) & !\u_buz|scnt[3]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|scnt\(4),
	datad => VCC,
	cin => \u_buz|scnt[3]~15\,
	combout => \u_buz|scnt[4]~16_combout\,
	cout => \u_buz|scnt[4]~17\);

-- Location: LCCOMB_X6_Y20_N12
\u_buz|scnt[5]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[5]~18_combout\ = \u_buz|scnt[4]~17\ $ (\u_buz|scnt\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \u_buz|scnt\(5),
	cin => \u_buz|scnt[4]~17\,
	combout => \u_buz|scnt[5]~18_combout\);

-- Location: FF_X6_Y20_N13
\u_buz|scnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|scnt[5]~18_combout\,
	sclr => \u_buz|scnt[5]~10_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|scnt\(5));

-- Location: LCCOMB_X6_Y20_N22
\u_buz|Equal1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|Equal1~0_combout\ = (\u_buz|scnt\(2)) # ((\u_buz|scnt\(3)) # ((\u_buz|scnt\(1)) # (!\u_buz|scnt\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|scnt\(2),
	datab => \u_buz|scnt\(3),
	datac => \u_buz|scnt\(1),
	datad => \u_buz|scnt\(0),
	combout => \u_buz|Equal1~0_combout\);

-- Location: LCCOMB_X6_Y20_N14
\u_buz|scnt[5]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[5]~10_combout\ = ((\u_buz|scnt\(5) & (\u_buz|scnt\(4) & !\u_buz|Equal1~0_combout\))) # (!\rst~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|scnt\(5),
	datab => \u_buz|scnt\(4),
	datac => \u_buz|Equal1~0_combout\,
	datad => \rst~q\,
	combout => \u_buz|scnt[5]~10_combout\);

-- Location: FF_X6_Y20_N3
\u_buz|scnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|scnt[0]~6_combout\,
	sclr => \u_buz|scnt[5]~10_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|scnt\(0));

-- Location: LCCOMB_X6_Y20_N4
\u_buz|scnt[1]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[1]~8_combout\ = (\u_buz|scnt\(1) & (!\u_buz|scnt[0]~7\)) # (!\u_buz|scnt\(1) & ((\u_buz|scnt[0]~7\) # (GND)))
-- \u_buz|scnt[1]~9\ = CARRY((!\u_buz|scnt[0]~7\) # (!\u_buz|scnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|scnt\(1),
	datad => VCC,
	cin => \u_buz|scnt[0]~7\,
	combout => \u_buz|scnt[1]~8_combout\,
	cout => \u_buz|scnt[1]~9\);

-- Location: FF_X6_Y20_N5
\u_buz|scnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|scnt[1]~8_combout\,
	sclr => \u_buz|scnt[5]~10_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|scnt\(1));

-- Location: LCCOMB_X6_Y20_N6
\u_buz|scnt[2]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[2]~12_combout\ = (\u_buz|scnt\(2) & (\u_buz|scnt[1]~9\ $ (GND))) # (!\u_buz|scnt\(2) & (!\u_buz|scnt[1]~9\ & VCC))
-- \u_buz|scnt[2]~13\ = CARRY((\u_buz|scnt\(2) & !\u_buz|scnt[1]~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|scnt\(2),
	datad => VCC,
	cin => \u_buz|scnt[1]~9\,
	combout => \u_buz|scnt[2]~12_combout\,
	cout => \u_buz|scnt[2]~13\);

-- Location: FF_X6_Y20_N7
\u_buz|scnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|scnt[2]~12_combout\,
	sclr => \u_buz|scnt[5]~10_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|scnt\(2));

-- Location: LCCOMB_X6_Y20_N8
\u_buz|scnt[3]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|scnt[3]~14_combout\ = (\u_buz|scnt\(3) & (!\u_buz|scnt[2]~13\)) # (!\u_buz|scnt\(3) & ((\u_buz|scnt[2]~13\) # (GND)))
-- \u_buz|scnt[3]~15\ = CARRY((!\u_buz|scnt[2]~13\) # (!\u_buz|scnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|scnt\(3),
	datad => VCC,
	cin => \u_buz|scnt[2]~13\,
	combout => \u_buz|scnt[3]~14_combout\,
	cout => \u_buz|scnt[3]~15\);

-- Location: FF_X6_Y20_N9
\u_buz|scnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|scnt[3]~14_combout\,
	sclr => \u_buz|scnt[5]~10_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|scnt\(3));

-- Location: FF_X6_Y20_N11
\u_buz|scnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|scnt[4]~16_combout\,
	sclr => \u_buz|scnt[5]~10_combout\,
	ena => \u_buz|scnt[5]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|scnt\(4));

-- Location: LCCOMB_X6_Y20_N28
\u_buz|pat[12]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~8_combout\ = (((\u_buz|Equal1~0_combout\) # (!\u_buz|scnt\(5))) # (!\u_clk|t_ms~q\)) # (!\u_buz|scnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|scnt\(4),
	datab => \u_clk|t_ms~q\,
	datac => \u_buz|Equal1~0_combout\,
	datad => \u_buz|scnt\(5),
	combout => \u_buz|pat[12]~8_combout\);

-- Location: LCCOMB_X6_Y20_N16
\u_buz|pat~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~26_combout\ = (\u_buz|pat[12]~8_combout\ & (((\u_buz|pat\(15))))) # (!\u_buz|pat[12]~8_combout\ & (\u_fsm|alarm~combout\ & ((\u_buz|pat\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|alarm~combout\,
	datab => \u_buz|pat[12]~8_combout\,
	datac => \u_buz|pat\(15),
	datad => \u_buz|pat\(0),
	combout => \u_buz|pat~26_combout\);

-- Location: LCCOMB_X9_Y20_N6
\u_fsm|Selector36~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector36~0_combout\ = (\u_fsm|Equal3~3_combout\ & (\u_fsm|process_1~0_combout\ & (\u_fsm|state.S_UNLOCKED~q\ & \u_clk|t_ms~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Equal3~3_combout\,
	datab => \u_fsm|process_1~0_combout\,
	datac => \u_fsm|state.S_UNLOCKED~q\,
	datad => \u_clk|t_ms~q\,
	combout => \u_fsm|Selector36~0_combout\);

-- Location: LCCOMB_X8_Y20_N18
\u_fsm|Selector36~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector36~1_combout\ = (\u_fsm|Selector36~0_combout\) # ((\u_fsm|Selector34~2_combout\) # ((\u_fsm|Equal8~4_combout\ & \u_fsm|state.S_NEWCHK~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|Selector36~0_combout\,
	datab => \u_fsm|Equal8~4_combout\,
	datac => \u_fsm|Selector34~2_combout\,
	datad => \u_fsm|state.S_NEWCHK~q\,
	combout => \u_fsm|Selector36~1_combout\);

-- Location: FF_X8_Y20_N19
\u_fsm|ok_s\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector36~1_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|ok_s~q\);

-- Location: LCCOMB_X8_Y20_N8
\u_fsm|Selector19~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector19~4_combout\ = (\u_fsm|Selector19~5_combout\) # ((\u_fsm|any_key~combout\ & ((!\u_fsm|count[1]~0_combout\) # (!\u_fsm|state.S_LOCKED~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|any_key~combout\,
	datab => \u_fsm|state.S_LOCKED~q\,
	datac => \u_fsm|count[1]~0_combout\,
	datad => \u_fsm|Selector19~5_combout\,
	combout => \u_fsm|Selector19~4_combout\);

-- Location: FF_X8_Y20_N9
\u_fsm|ck\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector19~4_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|ck~q\);

-- Location: LCCOMB_X8_Y20_N24
\u_fsm|Selector37~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_fsm|Selector37~0_combout\ = (\u_fsm|state.S_NEWCHK~q\ & (((\u_fsm|state.S_CHECK~q\ & !\u_fsm|Equal2~4_combout\)) # (!\u_fsm|Equal8~4_combout\))) # (!\u_fsm|state.S_NEWCHK~q\ & (((\u_fsm|state.S_CHECK~q\ & !\u_fsm|Equal2~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_fsm|state.S_NEWCHK~q\,
	datab => \u_fsm|Equal8~4_combout\,
	datac => \u_fsm|state.S_CHECK~q\,
	datad => \u_fsm|Equal2~4_combout\,
	combout => \u_fsm|Selector37~0_combout\);

-- Location: FF_X8_Y20_N25
\u_fsm|er\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_fsm|Selector37~0_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_fsm|er~q\);

-- Location: LCCOMB_X8_Y20_N26
\u_buz|pat~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~27_combout\ = (\u_buz|pat~26_combout\ & (!\u_fsm|ok_s~q\ & (!\u_fsm|ck~q\ & !\u_fsm|er~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat~26_combout\,
	datab => \u_fsm|ok_s~q\,
	datac => \u_fsm|ck~q\,
	datad => \u_fsm|er~q\,
	combout => \u_buz|pat~27_combout\);

-- Location: FF_X8_Y20_N27
\u_buz|pat[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~27_combout\,
	sclr => \ALT_INV_rst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(15));

-- Location: LCCOMB_X5_Y20_N10
\u_buz|pat~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~25_combout\ = (\u_buz|pat[12]~6_combout\ & \u_buz|pat\(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_buz|pat[12]~6_combout\,
	datad => \u_buz|pat\(15),
	combout => \u_buz|pat~25_combout\);

-- Location: LCCOMB_X8_Y20_N22
\u_buz|pat[12]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~0_combout\ = (\rst~q\ & (!\u_fsm|ok_s~q\ & (!\u_fsm|ck~q\ & !\u_fsm|er~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~q\,
	datab => \u_fsm|ok_s~q\,
	datac => \u_fsm|ck~q\,
	datad => \u_fsm|er~q\,
	combout => \u_buz|pat[12]~0_combout\);

-- Location: LCCOMB_X6_Y20_N18
\u_buz|pat[12]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~9_combout\ = (!\u_buz|pat[12]~0_combout\) # (!\u_buz|pat[12]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|pat[12]~8_combout\,
	datad => \u_buz|pat[12]~0_combout\,
	combout => \u_buz|pat[12]~9_combout\);

-- Location: FF_X5_Y20_N11
\u_buz|pat[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~25_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(14));

-- Location: LCCOMB_X5_Y20_N4
\u_buz|pat~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~24_combout\ = (\u_buz|pat\(14) & \u_buz|pat[12]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat\(14),
	datac => \u_buz|pat[12]~6_combout\,
	combout => \u_buz|pat~24_combout\);

-- Location: FF_X5_Y20_N5
\u_buz|pat[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~24_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(13));

-- Location: LCCOMB_X5_Y20_N18
\u_buz|pat~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~23_combout\ = (\u_buz|pat[12]~6_combout\ & \u_buz|pat\(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~6_combout\,
	datac => \u_buz|pat\(13),
	combout => \u_buz|pat~23_combout\);

-- Location: FF_X5_Y20_N19
\u_buz|pat[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~23_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(12));

-- Location: LCCOMB_X5_Y20_N12
\u_buz|pat[12]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~4_combout\ = (\u_buz|pat\(14)) # ((\u_buz|pat\(12)) # ((\u_buz|pat\(13)) # (\u_buz|pat\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat\(14),
	datab => \u_buz|pat\(12),
	datac => \u_buz|pat\(13),
	datad => \u_buz|pat\(15),
	combout => \u_buz|pat[12]~4_combout\);

-- Location: LCCOMB_X8_Y20_N16
\u_buz|pat~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~10_combout\ = (\u_fsm|er~q\) # ((!\u_fsm|ok_s~q\ & !\u_fsm|ck~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|ok_s~q\,
	datac => \u_fsm|ck~q\,
	datad => \u_fsm|er~q\,
	combout => \u_buz|pat~10_combout\);

-- Location: LCCOMB_X5_Y20_N6
\u_buz|pat~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~22_combout\ = (\u_buz|pat\(12) & \u_buz|pat[12]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|pat\(12),
	datac => \u_buz|pat[12]~6_combout\,
	combout => \u_buz|pat~22_combout\);

-- Location: FF_X5_Y20_N7
\u_buz|pat[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~22_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(11));

-- Location: LCCOMB_X5_Y20_N16
\u_buz|pat~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~21_combout\ = (\u_buz|pat\(11) & \u_buz|pat[12]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat\(11),
	datac => \u_buz|pat[12]~6_combout\,
	combout => \u_buz|pat~21_combout\);

-- Location: FF_X5_Y20_N17
\u_buz|pat[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~21_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(10));

-- Location: LCCOMB_X5_Y20_N22
\u_buz|pat~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~20_combout\ = (\u_buz|pat\(10) & \u_buz|pat[12]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|pat\(10),
	datac => \u_buz|pat[12]~6_combout\,
	combout => \u_buz|pat~20_combout\);

-- Location: FF_X5_Y20_N23
\u_buz|pat[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~20_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(9));

-- Location: LCCOMB_X5_Y20_N28
\u_buz|pat~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~19_combout\ = (\u_buz|pat[12]~6_combout\ & \u_buz|pat\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~6_combout\,
	datac => \u_buz|pat\(9),
	combout => \u_buz|pat~19_combout\);

-- Location: FF_X5_Y20_N29
\u_buz|pat[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~19_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(8));

-- Location: LCCOMB_X5_Y20_N8
\u_buz|pat~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~18_combout\ = (\u_buz|pat[12]~6_combout\ & (((\u_buz|pat\(8))))) # (!\u_buz|pat[12]~6_combout\ & (\u_buz|pat~10_combout\ & ((\rst~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat~10_combout\,
	datab => \u_buz|pat\(8),
	datac => \u_buz|pat[12]~6_combout\,
	datad => \rst~q\,
	combout => \u_buz|pat~18_combout\);

-- Location: FF_X5_Y20_N9
\u_buz|pat[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~18_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(7));

-- Location: LCCOMB_X5_Y20_N30
\u_buz|pat~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~17_combout\ = (\u_buz|pat[12]~6_combout\ & (\u_buz|pat\(7))) # (!\u_buz|pat[12]~6_combout\ & (((\u_buz|pat~10_combout\ & \rst~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~6_combout\,
	datab => \u_buz|pat\(7),
	datac => \u_buz|pat~10_combout\,
	datad => \rst~q\,
	combout => \u_buz|pat~17_combout\);

-- Location: FF_X5_Y20_N31
\u_buz|pat[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~17_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(6));

-- Location: LCCOMB_X5_Y20_N0
\u_buz|pat~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~16_combout\ = (\u_buz|pat[12]~6_combout\ & (((\u_buz|pat\(6))))) # (!\u_buz|pat[12]~6_combout\ & (\u_buz|pat~10_combout\ & ((\rst~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~6_combout\,
	datab => \u_buz|pat~10_combout\,
	datac => \u_buz|pat\(6),
	datad => \rst~q\,
	combout => \u_buz|pat~16_combout\);

-- Location: FF_X5_Y20_N1
\u_buz|pat[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~16_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(5));

-- Location: LCCOMB_X5_Y20_N2
\u_buz|pat~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~15_combout\ = (\u_buz|pat[12]~6_combout\ & (((\u_buz|pat\(5))))) # (!\u_buz|pat[12]~6_combout\ & (\u_buz|pat~10_combout\ & ((\rst~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat~10_combout\,
	datab => \u_buz|pat\(5),
	datac => \u_buz|pat[12]~6_combout\,
	datad => \rst~q\,
	combout => \u_buz|pat~15_combout\);

-- Location: FF_X5_Y20_N3
\u_buz|pat[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~15_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(4));

-- Location: LCCOMB_X5_Y20_N26
\u_buz|pat[12]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~2_combout\ = (\u_buz|pat\(6)) # ((\u_buz|pat\(4)) # ((\u_buz|pat\(7)) # (\u_buz|pat\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat\(6),
	datab => \u_buz|pat\(4),
	datac => \u_buz|pat\(7),
	datad => \u_buz|pat\(5),
	combout => \u_buz|pat[12]~2_combout\);

-- Location: LCCOMB_X5_Y20_N20
\u_buz|pat[12]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~3_combout\ = (\u_buz|pat\(11)) # ((\u_buz|pat\(8)) # ((\u_buz|pat\(9)) # (\u_buz|pat\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat\(11),
	datab => \u_buz|pat\(8),
	datac => \u_buz|pat\(9),
	datad => \u_buz|pat\(10),
	combout => \u_buz|pat[12]~3_combout\);

-- Location: LCCOMB_X5_Y20_N14
\u_buz|pat[12]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~5_combout\ = (\u_buz|pat[12]~4_combout\) # ((\u_buz|pat[12]~2_combout\) # (\u_buz|pat[12]~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~4_combout\,
	datac => \u_buz|pat[12]~2_combout\,
	datad => \u_buz|pat[12]~3_combout\,
	combout => \u_buz|pat[12]~5_combout\);

-- Location: LCCOMB_X5_Y20_N24
\u_buz|pat~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~14_combout\ = (\u_buz|pat[12]~6_combout\ & (((\u_buz|pat\(4))))) # (!\u_buz|pat[12]~6_combout\ & (\u_buz|pat~10_combout\ & ((\rst~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat~10_combout\,
	datab => \u_buz|pat\(4),
	datac => \u_buz|pat[12]~6_combout\,
	datad => \rst~q\,
	combout => \u_buz|pat~14_combout\);

-- Location: FF_X5_Y20_N25
\u_buz|pat[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~14_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(3));

-- Location: LCCOMB_X8_Y20_N30
\u_buz|pat~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~12_combout\ = (\u_fsm|ok_s~q\) # ((\u_fsm|er~q\) # (!\u_fsm|ck~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_fsm|ok_s~q\,
	datac => \u_fsm|ck~q\,
	datad => \u_fsm|er~q\,
	combout => \u_buz|pat~12_combout\);

-- Location: LCCOMB_X6_Y20_N0
\u_buz|pat~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~13_combout\ = (\u_buz|pat[12]~6_combout\ & (\u_buz|pat\(3))) # (!\u_buz|pat[12]~6_combout\ & (((\u_buz|pat~12_combout\ & \rst~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~6_combout\,
	datab => \u_buz|pat\(3),
	datac => \u_buz|pat~12_combout\,
	datad => \rst~q\,
	combout => \u_buz|pat~13_combout\);

-- Location: FF_X6_Y20_N1
\u_buz|pat[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~13_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(2));

-- Location: LCCOMB_X6_Y20_N30
\u_buz|pat~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~11_combout\ = (\u_buz|pat[12]~6_combout\ & (((\u_buz|pat\(2))))) # (!\u_buz|pat[12]~6_combout\ & (\rst~q\ & (\u_buz|pat~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~q\,
	datab => \u_buz|pat~10_combout\,
	datac => \u_buz|pat[12]~6_combout\,
	datad => \u_buz|pat\(2),
	combout => \u_buz|pat~11_combout\);

-- Location: FF_X6_Y20_N31
\u_buz|pat[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~11_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(1));

-- Location: LCCOMB_X6_Y20_N26
\u_buz|pat[12]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~1_combout\ = (\u_buz|pat\(3)) # ((\u_buz|pat\(2)) # ((\u_buz|pat\(1)) # (\u_buz|pat\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat\(3),
	datab => \u_buz|pat\(2),
	datac => \u_buz|pat\(1),
	datad => \u_buz|pat\(0),
	combout => \u_buz|pat[12]~1_combout\);

-- Location: LCCOMB_X6_Y20_N20
\u_buz|pat[12]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat[12]~6_combout\ = (\u_buz|pat[12]~0_combout\ & ((\u_buz|pat[12]~5_combout\) # ((\u_buz|pat[12]~1_combout\) # (!\u_fsm|alarm~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~5_combout\,
	datab => \u_buz|pat[12]~0_combout\,
	datac => \u_buz|pat[12]~1_combout\,
	datad => \u_fsm|alarm~combout\,
	combout => \u_buz|pat[12]~6_combout\);

-- Location: LCCOMB_X6_Y20_N24
\u_buz|pat~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|pat~7_combout\ = (\u_buz|pat[12]~6_combout\ & (\u_buz|pat\(1))) # (!\u_buz|pat[12]~6_combout\ & ((\rst~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_buz|pat[12]~6_combout\,
	datac => \u_buz|pat\(1),
	datad => \rst~q\,
	combout => \u_buz|pat~7_combout\);

-- Location: FF_X6_Y20_N25
\u_buz|pat[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_buz|pat~7_combout\,
	ena => \u_buz|pat[12]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_buz|pat\(0));

-- Location: LCCOMB_X2_Y22_N2
\u_buz|buzzer\ : cycloneive_lcell_comb
-- Equation(s):
-- \u_buz|buzzer~combout\ = (\u_buz|tone~q\ & \u_buz|pat\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_buz|tone~q\,
	datad => \u_buz|pat\(0),
	combout => \u_buz|buzzer~combout\);

ww_led(0) <= \led[0]~output_o\;

ww_led(1) <= \led[1]~output_o\;

ww_led(2) <= \led[2]~output_o\;

ww_led(3) <= \led[3]~output_o\;

ww_seg(0) <= \seg[0]~output_o\;

ww_seg(1) <= \seg[1]~output_o\;

ww_seg(2) <= \seg[2]~output_o\;

ww_seg(3) <= \seg[3]~output_o\;

ww_seg(4) <= \seg[4]~output_o\;

ww_seg(5) <= \seg[5]~output_o\;

ww_seg(6) <= \seg[6]~output_o\;

ww_seg(7) <= \seg[7]~output_o\;

ww_dig(0) <= \dig[0]~output_o\;

ww_dig(1) <= \dig[1]~output_o\;

ww_dig(2) <= \dig[2]~output_o\;

ww_dig(3) <= \dig[3]~output_o\;

ww_buzzer <= \buzzer~output_o\;
END structure;



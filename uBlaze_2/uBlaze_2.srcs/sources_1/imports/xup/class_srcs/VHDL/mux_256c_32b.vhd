-- Luis Jacobo Álvarez Ruiz de Ojeda 7/11/2024.
-- Dpto. Tecnología Electrónica.
-- Universidad de Vigo

-- 256-channel 32-bit multiplexer

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY mux_256c_32b IS
  PORT(
    sel: IN std_logic_vector(7 downto 0);
    channel_0_input: IN std_logic_vector(31 DOWNTO 0);
    channel_1_input: IN std_logic_vector(31 DOWNTO 0);
    channel_2_input: IN std_logic_vector(31 DOWNTO 0);
    channel_3_input: IN std_logic_vector(31 DOWNTO 0);
    channel_4_input: IN std_logic_vector(31 DOWNTO 0);
    channel_5_input: IN std_logic_vector(31 DOWNTO 0);
    channel_6_input: IN std_logic_vector(31 DOWNTO 0);
    channel_7_input: IN std_logic_vector(31 DOWNTO 0);
    channel_8_input: IN std_logic_vector(31 DOWNTO 0);
    channel_9_input: IN std_logic_vector(31 DOWNTO 0);
    channel_10_input: IN std_logic_vector(31 DOWNTO 0);
    channel_11_input: IN std_logic_vector(31 DOWNTO 0);
    channel_12_input: IN std_logic_vector(31 DOWNTO 0);
    channel_13_input: IN std_logic_vector(31 DOWNTO 0);
    channel_14_input: IN std_logic_vector(31 DOWNTO 0);
    channel_15_input: IN std_logic_vector(31 DOWNTO 0);

    mux_out: OUT std_logic_vector(31 DOWNTO 0)
	);
END mux_256c_32b;

ARCHITECTURE behavioral OF mux_256c_32b IS
BEGIN
mux_out <= 	
		channel_0_input when (sel=x"00") else
		channel_1_input when (sel=x"01") else
		channel_2_input when (sel=x"02") else
		channel_3_input when (sel=x"03") else
		channel_4_input when (sel=x"04") else
		channel_5_input when (sel=x"05") else
		channel_6_input when (sel=x"06") else
		channel_7_input when (sel=x"07") else

		channel_8_input when (sel=x"08") else
		channel_9_input when (sel=x"09") else
		channel_10_input when (sel=x"0A") else
		channel_11_input when (sel=x"0B") else
		channel_12_input when (sel=x"0C") else
		channel_13_input when (sel=x"0D") else
		channel_14_input when (sel=x"0E") else
		channel_15_input when (sel=x"0F") else

		x"00000000";
END behavioral;


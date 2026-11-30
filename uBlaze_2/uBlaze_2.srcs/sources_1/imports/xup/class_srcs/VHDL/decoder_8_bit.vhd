----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    07/11/2024 
-- Design Name: 
-- Module Name:    decoder_8_bit - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity decoder_8_bit is
    Port ( sel : in  STD_LOGIC_VECTOR (7 downto 0);
           Q0 : out std_logic;
           Q1 : out std_logic;
           Q2 : out std_logic;
           Q3 : out std_logic;
           Q4 : out std_logic;
           Q5 : out std_logic;
           Q6 : out std_logic;
           Q7 : out std_logic;
           Q8 : out std_logic;
           Q9 : out std_logic;
           Q10 : out std_logic;
           Q11 : out std_logic;
           Q12 : out std_logic;
           Q13 : out std_logic;
           Q14 : out std_logic;
           Q15 : out std_logic
	);
end decoder_8_bit;

architecture Behavioral of decoder_8_bit is

begin


Q0  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and not sel(2) and not sel(1) and not sel(0);
Q1  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and not sel(2) and not sel(1) and     sel(0);
Q2  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and not sel(2) and     sel(1) and not sel(0);
Q3  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and not sel(2) and     sel(1) and     sel(0);
Q4  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and     sel(2) and not sel(1) and not sel(0);
Q5  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and     sel(2) and not sel(1) and     sel(0);
Q6  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and     sel(2) and     sel(1) and not sel(0);
Q7  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and not sel(3) and     sel(2) and     sel(1) and     sel(0);

Q8  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and not sel(2) and not sel(1) and not sel(0);
Q9  <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and not sel(2) and not sel(1) and     sel(0);
Q10 <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and not sel(2) and     sel(1) and not sel(0);
Q11 <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and not sel(2) and     sel(1) and     sel(0);
Q12 <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and     sel(2) and not sel(1) and not sel(0);
Q13 <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and     sel(2) and not sel(1) and     sel(0);
Q14 <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and     sel(2) and     sel(1) and not sel(0);
Q15 <= not sel(7) and not sel(6) and not sel(5) and not sel(4) and     sel(3) and     sel(2) and     sel(1) and     sel(0);


end Behavioral;


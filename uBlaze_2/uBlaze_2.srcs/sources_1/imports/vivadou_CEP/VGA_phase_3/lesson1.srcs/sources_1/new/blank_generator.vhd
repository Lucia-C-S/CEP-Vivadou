----------------------------------------------------------------------------------
-- Engineer: Jorge Lopez Cuns
-- Create Date: 09/16/2026 04:52:53 PM
-- Description: Blank generator signal for a VGA interface of 25MHz pixel rate
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity blank_generator is
    Port ( hctr,vctr : in STD_LOGIC_VECTOR (9 downto 0);
            blank: out STD_LOGIC);
end blank_generator;

architecture Behavioral of blank_generator is
begin
    -- the display area is 640x480, so we need to stop the colouring when outside that range
    blank <= '0' WHEN (hctr >= 640 OR vctr >=480) ELSE '1';
end Behavioral;

----------------------------------------------------------------------------------
-- Engineer: Jorge Lopez Cuns
-- Create Date: 09/16/2026 04:47:21 PM
-- Description: Generator of the vertical synchronisation signal for a
-- VGA interface of 25MHz pixel rate
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity vsync_generator is
    Port ( ce_25MHz,clk,reset : in STD_LOGIC;
           vctr : in STD_LOGIC_VECTOR (9 downto 0);
           vsync : out STD_LOGIC);
end vsync_generator;

architecture Behavioral of vsync_generator is
signal vsync_aux : STD_LOGIC := '1';
begin

    vsync_aux <= '0' WHEN (vctr >= 494 AND vctr <= 496) ELSE '1';
    process (clk,reset)
    begin
        if reset = '1' then vsync <= '1';
        -- synchronise the combinational vsyn_aux signal with the clock
        elsif clk='1' and clk'event then 
            if ce_25MHz='1' then vsync <= vsync_aux;
            end if;
        end if;
    end process;

end Behavioral;

----------------------------------------------------------------------------------
-- Engineer: Jorge Lopez Cuns
-- Create Date: 09/16/2026 04:36:53 PM
-- Description: Generator of the horizontal synchronisation signal for a
-- VGA interface of 25MHz pixel rate
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity hsync_generator is
    Port ( ce_25MHz,clk,reset : in STD_LOGIC;
           hctr : in STD_LOGIC_VECTOR (9 downto 0);
           hsync : out STD_LOGIC);
end hsync_generator;

architecture Behavioral of hsync_generator is
signal hsync_aux : STD_LOGIC := '1';
begin
    -- hsync should be down from states 664 to 759
    -- however, since the circuits are synchronized, they are delayed 1 clock cycle,
    -- so we must activate them in the previous states
    hsync_aux <= '0' WHEN (hctr >= 663 AND hctr <= 758) ELSE '1';
    process (clk,reset)
    begin
        if reset = '1' then hsync <= '1';
        -- synchronise the combinational hsyn_aux signal with the clock
        elsif clk='1' and clk'event then 
            if  ce_25MHz='1' then hsync <= hsync_aux;
            end if;
        end if;
    end process;

end Behavioral;

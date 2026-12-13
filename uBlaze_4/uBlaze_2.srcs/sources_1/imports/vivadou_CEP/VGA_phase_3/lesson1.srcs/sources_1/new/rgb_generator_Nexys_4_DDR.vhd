----------------------------------------------------------------------------------
-- Engineer: Jorge Lopez Cuns
-- Create Date: 09/16/2026 05:00:24 PM
-- Description: RGB generator for a VGA interface implemented on a Nexys 4 DDR board
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rgb_generator_Nexys_4_DDR is
    Port ( blank,ce_25MHz,clk,reset : in STD_LOGIC;
           pixel_colour : in STD_LOGIC_VECTOR (11 downto 0);
           R,G,B : out STD_LOGIC_VECTOR (3 downto 0));
end rgb_generator_Nexys_4_DDR;

architecture Behavioral of rgb_generator_Nexys_4_DDR is
signal R_aux,G_aux,B_aux : STD_LOGIC_VECTOR (3 downto 0) := "0000";
begin
    R_aux <= pixel_colour(11 downto 8) WHEN blank = '1' ELSE "0000";
    G_aux <= pixel_colour(7 downto 4) WHEN blank = '1' ELSE "0000";
    B_aux <= pixel_colour(3 downto 0) WHEN blank = '1' ELSE "0000";
    -- synchronisation of the combinational variables for the RGB values
    process (clk,reset,ce_25MHz)
        begin
            if reset = '1' then R <="0000";G<="0000";B<="0000";
            elsif clk='1' and clk'event and ce_25MHz = '1' then R <= R_aux;G<= G_aux;B<=B_aux;
            end if;
        end process;
end Behavioral;

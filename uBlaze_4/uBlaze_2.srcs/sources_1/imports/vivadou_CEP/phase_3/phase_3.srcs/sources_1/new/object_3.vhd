library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity object_3 is
Port ( clk,reset : in STD_LOGIC;
           object_3_hposition,object_3_vposition : in STD_LOGIC_VECTOR(9 downto 0);
           hctr,vctr: in STD_LOGIC_VECTOR(9 downto 0);
           object_3_colour : out STD_LOGIC_VECTOR (11 downto 0);
           object_3_on : out STD_LOGIC);
end object_3;

architecture Behavioral of object_3 is

begin
    -- object 3 is not defined for the phase 3 of the vga interface (lesson 1)
    object_3_colour <= "001100110011"; --(others => '0')
    object_3_on <= '0';

end Behavioral;
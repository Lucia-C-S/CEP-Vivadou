library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

entity object_2_movement is
    Port ( SW15 : in STD_LOGIC;
            clk : in std_logic;
            
            object_2_hposition : out std_logic_vector(9 downto 0);
            object_2_vposition : out std_logic_vector(9 downto 0));
end object_2_movement;

architecture Behavioral of object_2_movement is

    constant BALL_X : integer := 400;
    constant BALL_Y : integer := 300;
    
    signal aux_hpos : std_logic_vector(9 downto 0);
    signal aux_vpos : std_logic_vector ( 9 downto 0);


begin

process(clk)
begin
    if (rising_edge(clk)) then
        if(SW15 ='1') then
            --Simple x and y movement
            aux_hpos <= std_logic_vector(unsigned(aux_hpos) + 1);
            aux_vpos <= std_logic_vector(unsigned(aux_vpos) + 1);
        end if;
    end if;
end process;

object_2_hposition <= aux_hpos;
object_2_vposition <= aux_vpos;

end Behavioral;

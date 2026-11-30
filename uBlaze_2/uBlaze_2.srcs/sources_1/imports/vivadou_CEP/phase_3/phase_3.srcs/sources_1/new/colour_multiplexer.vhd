library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity colour_multiplexer is
    Port (
        clk             : in  STD_LOGIC;
        reset           : in  STD_LOGIC;

        blank           : in  STD_LOGIC;

        object_1_colour : in  STD_LOGIC_VECTOR(11 downto 0);
        object_1_on     : in  STD_LOGIC;

        object_2_colour : in  STD_LOGIC_VECTOR(11 downto 0);
        object_2_on     : in  STD_LOGIC;

        object_3_colour : in  STD_LOGIC_VECTOR(11 downto 0);
        object_3_on     : in  STD_LOGIC;

        pixel_colour    : out STD_LOGIC_VECTOR(11 downto 0)
    );
end colour_multiplexer;

architecture Behavioral of colour_multiplexer is

-- set the default background colour
constant background_colour : std_logic_vector(11 downto 0):= (others => '1');

begin
    process (clk,reset)
    begin
        if (reset = '1') then pixel_colour <= (others => '0');
        elsif (clk'event and clk ='1') then
            if object_1_on = '1' then pixel_colour <= object_1_colour;
            elsif object_2_on = '1' then pixel_colour <= object_2_colour;
            elsif object_3_on = '1' then pixel_colour <= object_3_colour;
            else pixel_colour <= background_colour;
            end if;
        end if;
    end process;

end Behavioral;
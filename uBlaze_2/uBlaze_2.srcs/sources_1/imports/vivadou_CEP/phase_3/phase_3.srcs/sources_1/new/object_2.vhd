library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity object_2 is
    Port (
        hctr               : in  STD_LOGIC_VECTOR(9 downto 0);
        vctr               : in  STD_LOGIC_VECTOR(9 downto 0);
        object_2_hposition : in  STD_LOGIC_VECTOR(9 downto 0);
        object_2_vposition : in  STD_LOGIC_VECTOR(9 downto 0);
        object_2_on        : out STD_LOGIC;
        object_2_colour    : out STD_LOGIC_VECTOR(11 downto 0)
    );
end object_2;

architecture Behavioral of object_2 is
begin
    process(hctr, vctr, object_2_hposition, object_2_vposition)
        variable x      : integer;
        variable y      : integer;
        variable ball_x : integer;
        variable ball_y : integer;
    begin
        x      := to_integer(unsigned(hctr));
        y      := to_integer(unsigned(vctr));
        ball_x := to_integer(unsigned(object_2_hposition));
        ball_y := to_integer(unsigned(object_2_vposition));

        object_2_on     <= '0';
        object_2_colour <=  "001100001111";


        if (x >= ball_x) and (x < ball_x + 8) and
           (y >= ball_y) and (y < ball_y + 8) then
            object_2_on <= '1';
        end if;
    end process;
end Behavioral;
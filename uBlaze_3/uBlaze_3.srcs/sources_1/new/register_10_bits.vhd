library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity register_10_bits is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        ce    : in  STD_LOGIC;
        d     : in  STD_LOGIC_VECTOR (9 downto 0);
        q     : out STD_LOGIC_VECTOR (9 downto 0)
    );
end register_10_bits;

architecture Behavioral of register_10_bits is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                q <= (others => '0');
            elsif ce = '1' then
                q <= d;
            end if;
        end if;
    end process;
end Behavioral;
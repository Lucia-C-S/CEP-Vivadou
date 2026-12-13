----------------------------------------------------------------------------------
-- Engineer: Jorge Lopez Cuns
-- Create Date: 10/03/2026 01:25:38 PM
-- Description: Modification to the 8 bits register available on Moovi to make it store
-- 10 bits
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity register_10_bits is
    Port ( clk : in std_logic;
           reset : in std_logic;
           d : in std_logic_vector (9 downto 0);
           ce : in std_logic;
           q : out std_logic_vector (9 downto 0)
			  );
end register_10_bits;

architecture Behavioral of register_10_bits is

begin

process (clk, ce, reset)
begin

   if (clk'event and clk='1') then
   	if reset='1' then
         q <= std_logic_vector(to_unsigned(471,10));  	-- Puesta a cero síncrona
	elsif ce = '1' then
         q <= d;		-- Entrada síncrona
    	end if;
   end if;
end process;

end Behavioral;

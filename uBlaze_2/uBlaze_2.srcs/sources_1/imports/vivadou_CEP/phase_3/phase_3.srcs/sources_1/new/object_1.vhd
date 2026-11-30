library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;


entity object_1 is
    Port ( clk,reset : in STD_LOGIC;
           object_1_hposition,object_1_vposition : in STD_LOGIC_VECTOR(9 downto 0);
           hctr,vctr: in STD_LOGIC_VECTOR(9 downto 0);
           object_1_colour : out STD_LOGIC_VECTOR (11 downto 0);
           object_1_on : out STD_LOGIC);
end object_1;

architecture Behavioral of object_1 is
     --size of the wall
     constant WIDTH: integer :=10;
     constant HEIGHT:integer :=25;
     
     -- take the horizontal (x) and vertical (y) positions of the pixel
     signal pix_x,pix_y : integer := 0;
     
     -- take the horizontal (x) and vertical (y) positions of the object
     signal obj_x,obj_y : integer := 0;
     
     -- internal signal to link combiantional logic with synchronous logic
     signal object_1_on_int : std_logic:= '0';
begin
    -- convert the positions to integers
    pix_x <= to_integer(unsigned(hctr));pix_y <= to_integer(unsigned(vctr));
    obj_x <= to_integer(unsigned(object_1_hposition));obj_y <= to_integer(unsigned(object_1_vposition));
    -- set the colour of the wall
    object_1_colour <= "010100110011";
    -- set the object_1_on combinationally
    -- the position of the object will be taken as the top left corner of its boundaries
    object_1_on_int <= '1' 
    -- we substract 1 from the right and bottom boundaries so that the
    -- width and height are respected
    -- we moreover substract 1 from the x positions because the 
    -- vga interface output signals will be delayed 1 25MHz clock cycle
    WHEN(pix_x >= obj_x-1 and pix_x <= obj_x + WIDTH-2 
    and pix_y >= obj_y and pix_y <= obj_y + HEIGHT-1) 
    ELSE '0';
    
    -- synchronise the object_1_on_int with the clock
    process (clk,reset)
    begin
        if (reset = '1') then object_1_on <= '0';
        elsif (clk'event and clk = '1') then object_1_on <= object_1_on_int;
        end if;
    end process;
end Behavioral;
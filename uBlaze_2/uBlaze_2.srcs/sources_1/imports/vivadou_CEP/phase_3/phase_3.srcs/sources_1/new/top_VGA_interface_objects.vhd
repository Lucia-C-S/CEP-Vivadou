library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;


entity top_VGA_interface_objects is
    Port ( clk,CPU_RESETN : in STD_LOGIC;
           SW : in STD_LOGIC_VECTOR (15 downto 0);
           VGA_hsync,VGA_vsync : out STD_LOGIC;
           VGA_R,VGA_B,VGA_G : out STD_LOGIC_VECTOR (3 downto 0));
end top_VGA_interface_objects;

architecture Behavioral of top_VGA_interface_objects is
    component   VGA_interface is
        Port ( ce_25MHz,clk,reset : in STD_LOGIC;
               pixel_colour : in STD_LOGIC_VECTOR (11 downto 0);
               R,G,B : out STD_LOGIC_VECTOR (3 downto 0);
               hsync,vsync : out STD_LOGIC;
               hctr,vctr : out STD_LOGIC_VECTOR (9 downto 0));
    end component;
    
    
    component CE_generator_25MHz is
        Port ( clk_100MHz : in  STD_LOGIC;
               reset : in  STD_LOGIC;
               ce_25MHz : out  STD_LOGIC);
    end component;
    
    component objects_generator is
        Port ( clk,fe_vsync,re_vsync,reset : in STD_LOGIC;
               hctr,vctr,object_1_hposition,object_1_vposition,object_2_hposition,object_2_vposition,object_3_hposition,object_3_vposition : in STD_LOGIC_VECTOR (9 downto 0);
               pixel_colour : out STD_LOGIC_VECTOR (11 downto 0));
    end component;

    component edge_detector_initialized_high is
        Port ( input : in std_logic;
               clk : in std_logic;
               reset : in std_logic;
               input_rising_edge : out std_logic; -- rising edge detection
               input_falling_edge : out std_logic; -- falling edge detection
               input_sync : out std_logic); -- synchronized input
    end component;
    
    component register_10_bits is
        Port ( clk : in std_logic;
               reset : in std_logic;
               d : in std_logic_vector (9 downto 0);
               ce : in std_logic;
               q : out std_logic_vector (9 downto 0));
    end component;
    
    signal reset,ce_25MHz : STD_LOGIC := '0';
    signal hctr,vctr: std_logic_vector(9 downto 0) := (others => '0');
    signal hsync,vsync : STD_LOGIC := '0';
    signal colour_scheme: std_logic_vector(2 downto 0):= "000";
    signal pixel_colour: std_logic_vector(11 downto 0) := (others => '0');
    
    -- signals used to move the ball
    -- object_2_vposition : signal with the current position of the object
    -- object_2_vposition_updated: signal with the vector representation of the new position
-- Ball vertical position
signal object_2_vposition : std_logic_vector(9 downto 0)
    := std_logic_vector(to_unsigned(236, 10));

signal object_2_vposition_updated : std_logic_vector(9 downto 0)
    := std_logic_vector(to_unsigned(236, 10));

signal object_2_vposition_updated_int : integer := 236;

-- '1' = moving down; '0' = moving up
signal ball_direction_down : std_logic := '1';

signal vsync_rise, vsync_fall : std_logic := '0';

constant BALL_HEIGHT : integer := 16;
constant TOP_LIMIT    : integer := 0;
constant BOTTOM_LIMIT : integer := 480 - BALL_HEIGHT;
constant BALL_SPEED   : integer := 2;

begin
    -- assignment of outputs
    reset <= NOT CPU_RESETN;
    VGA_hsync <= hsync;
    VGA_vsync <= vsync;
    --this combinational logic avoids the need of using another register
    
process(clk, reset)
    variable current_y : integer;
begin
    if reset = '1' then
        object_2_vposition_updated_int <= 236;
        object_2_vposition_updated <=
            std_logic_vector(to_unsigned(236, 10));
        ball_direction_down <= '1';

    elsif rising_edge(clk) then
        if vsync_fall = '1' then
            current_y := to_integer(unsigned(object_2_vposition));

            if ball_direction_down = '1' then
                -- Moving down
                if current_y + BALL_SPEED >= BOTTOM_LIMIT then
                    object_2_vposition_updated_int <= BOTTOM_LIMIT;
                    object_2_vposition_updated <=
                        std_logic_vector(to_unsigned(BOTTOM_LIMIT, 10));
                    ball_direction_down <= '0';
                else
                    object_2_vposition_updated_int <=
                        current_y + BALL_SPEED;
                    object_2_vposition_updated <=
                        std_logic_vector(to_unsigned(current_y + BALL_SPEED, 10));
                end if;

            else
                -- Moving up
                if current_y <= TOP_LIMIT + BALL_SPEED then
                    object_2_vposition_updated_int <= TOP_LIMIT;
                    object_2_vposition_updated <=
                        std_logic_vector(to_unsigned(TOP_LIMIT, 10));
                    ball_direction_down <= '1';
                else
                    object_2_vposition_updated_int <=
                        current_y - BALL_SPEED;
                    object_2_vposition_updated <=
                        std_logic_vector(to_unsigned(current_y - BALL_SPEED, 10));
                end if;
            end if;
        end if;
    end if;
end process;
     
    CE_generator_25MHz_inst : CE_generator_25MHz PORT MAP(
    clk_100MHz => clk,reset => reset,ce_25MHz => ce_25MHz);

    vga_interface_inst : VGA_interface PORT MAP(
    reset => reset, clk=>clk,ce_25MHz => ce_25MHz,pixel_colour=> pixel_colour,
    R=>VGA_R,G=>VGA_G,B=>VGA_B,hctr=>hctr,vctr=>vctr,hsync=>hsync,vsync=>vsync);
    
    edge_detector_inst: edge_detector_initialized_high PORT MAP(
    clk=>clk,reset=>reset,input=>vsync,input_rising_edge=>vsync_rise,input_falling_edge=>vsync_fall
    );
        
    position_register: register_10_bits PORT MAP(
    clk=>clk,reset=>reset,d=>object_2_vposition_updated,q=>object_2_vposition,ce=>vsync_fall);
    
    objects_generator_inst: objects_generator PORT MAP(
    reset => reset,clk=>clk,hctr=>hctr,vctr=>vctr,pixel_colour=>pixel_colour,
    fe_vsync => '0',re_vsync => '0', -- not used for the time being
    -- 10 least significant switches of the board
    -- set the first object at y=455, so it would be at the bottom of the screen
    object_1_hposition => SW(9 downto 0),object_1_vposition => std_logic_vector(to_unsigned(455,10)),
    -- set the object 2 (ball) anywhere on the screen
    object_2_hposition => std_logic_vector(to_unsigned(200,10)),object_2_vposition => object_2_vposition,
    -- object 3 is not defined yet, so put it anywhere
    object_3_hposition => std_logic_vector(to_unsigned(0,10)),object_3_vposition => std_logic_vector(to_unsigned(0,10)));
    
end Behavioral;

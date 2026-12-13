library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;


entity top_VGA_interface_objects is
    Port (
        clk                : in  STD_LOGIC;
        reset              : in  STD_LOGIC;
        object_1_hposition : in  STD_LOGIC_VECTOR(9 downto 0);
        object_1_vposition : in  STD_LOGIC_VECTOR(9 downto 0);
        object_2_hposition : in  STD_LOGIC_VECTOR(9 downto 0);
        object_2_vposition : in  STD_LOGIC_VECTOR(9 downto 0);
        object_3_hposition : in  STD_LOGIC_VECTOR(9 downto 0);
        object_3_vposition : in  STD_LOGIC_VECTOR(9 downto 0);
        re_vsync_out       : out STD_LOGIC;
        fe_vsync_out       : out STD_LOGIC;
        VGA_hsync          : out STD_LOGIC;
        VGA_vsync          : out STD_LOGIC;
        VGA_R              : out STD_LOGIC_VECTOR(3 downto 0);
        VGA_G              : out STD_LOGIC_VECTOR(3 downto 0);
        VGA_B              : out STD_LOGIC_VECTOR(3 downto 0)
    );
end top_VGA_interface_objects;

architecture Behavioral of top_VGA_interface_objects is
        component vga_interface is
        port (
            clk          : in  STD_LOGIC;
            reset        : in  STD_LOGIC;
            ce_25MHz     : in  STD_LOGIC;
            pixel_colour : in  STD_LOGIC_VECTOR(11 downto 0);
            hctr         : out STD_LOGIC_VECTOR(9 downto 0);
            vctr         : out STD_LOGIC_VECTOR(9 downto 0);
            hsync        : out STD_LOGIC;
            vsync        : out STD_LOGIC;
            R            : out STD_LOGIC_VECTOR(3 downto 0);
            G            : out STD_LOGIC_VECTOR(3 downto 0);
            B            : out STD_LOGIC_VECTOR(3 downto 0);
            blank        : out STD_LOGIC
        );
    end component;
    
    
    component CE_generator_25MHz is
        Port ( clk_100MHz : in  STD_LOGIC;
               reset : in  STD_LOGIC;
               ce_25MHz : out  STD_LOGIC);
    end component;
    
    component objects_generator is
        port (
            clk                : in  STD_LOGIC;
            reset              : in  STD_LOGIC;
            hctr               : in  STD_LOGIC_VECTOR(9 downto 0);
            vctr               : in  STD_LOGIC_VECTOR(9 downto 0);
            re_vsync           : in  STD_LOGIC;
            fe_vsync           : in  STD_LOGIC;
            blank              : in  STD_LOGIC;
            object_1_hposition : in  STD_LOGIC_VECTOR(9 downto 0);
            object_1_vposition : in  STD_LOGIC_VECTOR(9 downto 0);
            object_2_hposition : in  STD_LOGIC_VECTOR(9 downto 0);
            object_2_vposition : in  STD_LOGIC_VECTOR(9 downto 0);
            object_3_hposition : in  STD_LOGIC_VECTOR(9 downto 0);
            object_3_vposition : in  STD_LOGIC_VECTOR(9 downto 0);
            pixel_colour       : out STD_LOGIC_VECTOR(11 downto 0)
        );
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
    
    component edge_detector is
        port (
            input              : in  STD_LOGIC;
            clk                : in  STD_LOGIC;
            reset              : in  STD_LOGIC;
            input_rising_edge  : out STD_LOGIC;
            input_falling_edge : out STD_LOGIC;
            input_sync         : out STD_LOGIC
        );
    end component;
    
     signal ce_25MHz     : STD_LOGIC;
    signal hctr_int     : STD_LOGIC_VECTOR(9 downto 0);
    signal vctr_int     : STD_LOGIC_VECTOR(9 downto 0);
    signal vsync_int    : STD_LOGIC;
    signal blank_int    : STD_LOGIC;
    signal pixel_colour : STD_LOGIC_VECTOR(11 downto 0);
    signal re_vsync_int : STD_LOGIC;
    signal fe_vsync_int : STD_LOGIC;

    
    begin

    CE_25MHz_inst : CE_generator_25MHz
        port map (
            clk_100MHz => clk,
            reset      => reset,
            ce_25MHz   => ce_25MHz
        );

    VGA_inst : vga_interface
        port map (
            clk          => clk,
            reset        => reset,
            ce_25MHz     => ce_25MHz,
            pixel_colour => pixel_colour,
            hctr         => hctr_int,
            vctr         => vctr_int,
            hsync        => VGA_hsync,
            vsync        => vsync_int,
            R            => VGA_R,
            G            => VGA_G,
            B            => VGA_B,
            blank        => blank_int
        );

    vsync_edge_inst : edge_detector
        port map (
            input              => vsync_int,
            clk                => clk,
            reset              => reset,
            input_rising_edge  => re_vsync_int,
            input_falling_edge => fe_vsync_int,
            input_sync         => open
        );

    objects_gen_inst : objects_generator
        port map (
            clk                => clk,
            reset              => reset,
            hctr               => hctr_int,
            vctr               => vctr_int,
            re_vsync           => re_vsync_int,
            fe_vsync           => fe_vsync_int,
            blank              => blank_int,
            object_1_hposition => object_1_hposition,
            object_1_vposition => object_1_vposition,
            object_2_hposition => object_2_hposition,
            object_2_vposition => object_2_vposition,
            object_3_hposition => object_3_hposition,
            object_3_vposition => object_3_vposition,
            pixel_colour       => pixel_colour
        );

    VGA_vsync    <= vsync_int;
    re_vsync_out <= re_vsync_int;
    fe_vsync_out <= fe_vsync_int;

end Behavioral;

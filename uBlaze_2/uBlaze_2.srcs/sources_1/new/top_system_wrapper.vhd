--  template::write_template 

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;
library UNISIM;
use UNISIM.VComponents.ALL;

entity top_system_wrapper is
    port (
        -- Clock and reset
        sys_clock : in std_logic;
        reset     : in std_logic;

        -- Pushbuttons (5 buttons)
        BTN : in std_logic_vector(4 downto 0);

        -- PMOD inputs (4 bits each)
        PMOD_SWT : in std_logic_vector(3 downto 0);
        PMOD_BTN : in std_logic_vector(3 downto 0);

        -- UART
        usb_uart_rxd : in std_logic;
        usb_uart_txd : out std_logic;

        -- DIP switches and LEDs
        dip_switches_16bits_tri_i : in std_logic_vector(15 downto 0);
        led_16bits_tri_o : out std_logic_vector(15 downto 0);

        -- DDR2 SDRAM
        ddr2_sdram_cas_n : out std_logic;
        ddr2_sdram_ras_n : out std_logic;
        ddr2_sdram_we_n  : out std_logic;

        ddr2_sdram_addr : out std_logic_vector(12 downto 0);
        ddr2_sdram_ba   : out std_logic_vector(2 downto 0);

        ddr2_sdram_ck_n : out std_logic_vector(0 to 0);
        ddr2_sdram_ck_p : out std_logic_vector(0 to 0);
        ddr2_sdram_cke  : out std_logic_vector(0 to 0);
        ddr2_sdram_cs_n : out std_logic_vector(0 to 0);
        ddr2_sdram_dm   : out std_logic_vector(1 downto 0);
        ddr2_sdram_odt  : out std_logic_vector(0 to 0);

        ddr2_sdram_dq    : inout std_logic_vector(15 downto 0);
        ddr2_sdram_dqs_n : inout std_logic_vector(1 downto 0);
        ddr2_sdram_dqs_p : inout std_logic_vector(1 downto 0);

        -- Seven-segment display
        an0 : out std_logic;
        an1 : out std_logic;
        an2 : out std_logic;
        an3 : out std_logic;
        an4 : out std_logic;
        an5 : out std_logic;
        an6 : out std_logic;
        an7 : out std_logic;

        CA : out std_logic;
        CB : out std_logic;
        CC : out std_logic;
        CD : out std_logic;
        CE : out std_logic;
        CF : out std_logic;
        CG : out std_logic;
        DP : out std_logic;
        
        -- PS/2 keyboard
        kbclk  : in std_logic;
        kbdata : in std_logic
        
        --VGA
--       VGA_hsync  :  out  std_logic;
--      VGA_vsync  :  out  std_logic;
--      VGA_B      :  out  std_logic_vector(3 downto 0);
--      VGA_G      :  out  std_logic_vector(3 downto 0);
--      VGA_R      :  out  std_logic_vector(3 downto 0)
    );
end top_system_wrapper;

architecture Behavioral of top_system_wrapper is

component system_wrapper
   port (
      reset                     :  in  std_logic;           
      sys_clock                 :  in  std_logic;           
      usb_uart_rxd              :  in  std_logic;           
      dip_switches_16bits_tri_i :  in  std_logic_vector(15 downto 0);
      microblaze_data_in        :  in  std_logic_vector(31 downto 0);
      ddr2_sdram_cas_n          :  out  std_logic;          
      ddr2_sdram_ras_n          :  out  std_logic;          
      ddr2_sdram_we_n           :  out  std_logic;          
      peripheral_read_enable    :  out  std_logic;          
      peripheral_write_enable   :  out  std_logic;          
      usb_uart_txd              :  out  std_logic;          
      ddr2_sdram_addr           :  out  std_logic_vector(12 downto 0);
      ddr2_sdram_ba             :  out  std_logic_vector(2 downto 0);
      ddr2_sdram_ck_n           :  out  std_logic_vector(0 to 0);
      ddr2_sdram_ck_p           :  out  std_logic_vector(0 to 0);
      ddr2_sdram_cke            :  out  std_logic_vector(0 to 0);
      ddr2_sdram_cs_n           :  out  std_logic_vector(0 to 0);
      ddr2_sdram_dm             :  out  std_logic_vector(1 downto 0);
      ddr2_sdram_odt            :  out  std_logic_vector(0 to 0);
      led_16bits_tri_o          :  out  std_logic_vector(15 downto 0);
      microblaze_data_out       :  out  std_logic_vector(31 downto 0);
      peripheral_address        :  out  std_logic_vector(31 downto 0);
      ddr2_sdram_dq             :  inout  std_logic_vector(15 downto 0);
      ddr2_sdram_dqs_n          :  inout  std_logic_vector(1 downto 0);
      ddr2_sdram_dqs_p          :  inout  std_logic_vector(1 downto 0)
   );
   end component;
   
    --------------------------------------------------------------------
    -- COMPONENT DECLARATIONS
    --------------------------------------------------------------------

    component CE_generator_1kHz is
        Port (
            clk : in  STD_LOGIC;
            reset      : in  STD_LOGIC;
            ce_1kHz    : out STD_LOGIC
        );
    end component;

    component D_flip_flop is
        Generic (
            initial_state : std_logic := '0'
        );
        Port (
            clk         : in  STD_LOGIC;
            sync_reset  : in  STD_LOGIC;
            sync_preset : in  STD_LOGIC;
            ce : in  STD_LOGIC;
            d           : in  STD_LOGIC;
            q           : out STD_LOGIC
        );
    end component;

    component decoder_8_bit is
        Port (
            sel : in STD_LOGIC_VECTOR(7 downto 0);
            Q0  : out STD_LOGIC;
            Q1  : out STD_LOGIC;
            Q2  : out STD_LOGIC;
            Q3  : out STD_LOGIC;
            Q4  : out STD_LOGIC;
            Q5  : out STD_LOGIC;
            Q6  : out STD_LOGIC;
            Q7  : out STD_LOGIC;
            Q8  : out STD_LOGIC;
            Q9  : out STD_LOGIC;
            Q10 : out STD_LOGIC;
            Q11 : out STD_LOGIC;
            Q12 : out STD_LOGIC;
            Q13 : out STD_LOGIC;
            Q14 : out STD_LOGIC;
            Q15 : out STD_LOGIC
        );
    end component;

    component dynamic_7_segment_display_controller_reg is
        Port (
            reset : in STD_LOGIC;
            clk : in STD_LOGIC;
            ce_1kHz : in STD_LOGIC;

            digit0_D : in STD_LOGIC_VECTOR(7 downto 0);
            digit1_D : in STD_LOGIC_VECTOR(7 downto 0);
            digit2_D : in STD_LOGIC_VECTOR(7 downto 0);
            digit3_D : in STD_LOGIC_VECTOR(7 downto 0);
            digit4_D : in STD_LOGIC_VECTOR(7 downto 0);
            digit5_D : in STD_LOGIC_VECTOR(7 downto 0);
            digit6_D : in STD_LOGIC_VECTOR(7 downto 0);
            digit7_D : in STD_LOGIC_VECTOR(7 downto 0);

            en_display : in STD_LOGIC;
            en_digit0 : in STD_LOGIC;
            en_digit1 : in STD_LOGIC;
            en_digit2 : in STD_LOGIC;
            en_digit3 : in STD_LOGIC;
            en_digit4 : in STD_LOGIC;
            en_digit5 : in STD_LOGIC;
            en_digit6 : in STD_LOGIC;
            en_digit7 : in STD_LOGIC;

            an0 : out STD_LOGIC;
            an1 : out STD_LOGIC;
            an2 : out STD_LOGIC;
            an3 : out STD_LOGIC;
            an4 : out STD_LOGIC;
            an5 : out STD_LOGIC;
            an6 : out STD_LOGIC;
            an7 : out STD_LOGIC;

            A : out STD_LOGIC;
            B : out STD_LOGIC;
            C : out STD_LOGIC;
            D : out STD_LOGIC;
            E : out STD_LOGIC;
            F : out STD_LOGIC;
            G : out STD_LOGIC;
            DP : out STD_LOGIC
        );
    end component;

    component mux_256c_32b is
        Port (
            sel : in STD_LOGIC_VECTOR(7 downto 0);

            channel_0_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_1_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_2_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_3_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_4_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_5_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_6_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_7_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_8_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_9_input  : in STD_LOGIC_VECTOR(31 downto 0);
            channel_10_input : in STD_LOGIC_VECTOR(31 downto 0);
            channel_11_input : in STD_LOGIC_VECTOR(31 downto 0);
            channel_12_input : in STD_LOGIC_VECTOR(31 downto 0);
            channel_13_input : in STD_LOGIC_VECTOR(31 downto 0);
            channel_14_input : in STD_LOGIC_VECTOR(31 downto 0);
            channel_15_input : in STD_LOGIC_VECTOR(31 downto 0);

            mux_out : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component register_5_bits is
        Port (
            clk   : in STD_LOGIC;
            reset : in STD_LOGIC;
            d     : in STD_LOGIC_VECTOR(4 downto 0);
            ce    : in STD_LOGIC;
            q     : out STD_LOGIC_VECTOR(4 downto 0)
        );
    end component;
    
    
    -----------------------------------------
    -- PROJECT 4
    -----------------------------------------
    component top_VGA_interface_objects
   port (
      clk        :  in  std_logic;
      CPU_RESETN :  in  std_logic;
      SW         :  in  std_logic_vector(15 downto 0);
      VGA_hsync  :  out  std_logic;
      VGA_vsync  :  out  std_logic;
      VGA_B      :  out  std_logic_vector(3 downto 0);
      VGA_G      :  out  std_logic_vector(3 downto 0);
      VGA_R      :  out  std_logic_vector(3 downto 0)
   );
   end component;
   
   component PS2_basic_interface is
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        kbclk         : in  std_logic;
        kbdata        : in  std_logic;
        data : out std_logic_vector(7 downto 0);
        parity_error  : out std_logic;
        end_data      : out std_logic
    );
end component;

    --------------------------------------------------------------------
    -- INTERNAL SIGNALS
    --------------------------------------------------------------------
    signal resetn: STD_LOGIC;
    -- 1 kHz clock enable
    signal ce_1kHz : STD_LOGIC;

-- MicroBlaze data interface
signal microblaze_data_in  : std_logic_vector(31 downto 0);
signal microblaze_data_out : std_logic_vector(31 downto 0);

-- Peripheral interface
signal peripheral_address : std_logic_vector(31 downto 0);
signal peripheral_read_enable  : std_logic;
signal peripheral_write_enable : std_logic;

    
    --buttons
signal buttons_no_bounce    : std_logic_vector(4 downto 0);
 -- Display enable
    signal en_display : std_logic;
    signal ce_D_flip_flop_en_display : std_logic;

    signal sel_peripheral : STD_LOGIC_VECTOR(15 downto 0);
    signal sel_register   : STD_LOGIC_VECTOR(15 downto 0);

    -- Multiplexer outputs
    signal peripheral_mux_out : STD_LOGIC_VECTOR(31 downto 0);
    signal register_mux_out   : STD_LOGIC_VECTOR(31 downto 0);

    -- Display segment data
    signal digit0_data : STD_LOGIC_VECTOR(7 downto 0);
    signal digit1_data : STD_LOGIC_VECTOR(7 downto 0);
    signal digit2_data : STD_LOGIC_VECTOR(7 downto 0);
    signal digit3_data : STD_LOGIC_VECTOR(7 downto 0);
    signal digit4_data : STD_LOGIC_VECTOR(7 downto 0);
    signal digit5_data : STD_LOGIC_VECTOR(7 downto 0);
    signal digit6_data : STD_LOGIC_VECTOR(7 downto 0);
    signal digit7_data : STD_LOGIC_VECTOR(7 downto 0);
    
    signal en_digit7 :std_logic;
    signal en_digit6 :std_logic;
    signal en_digit5 :std_logic;
    signal en_digit4 :std_logic;
    signal en_digit3 :std_logic;
    signal en_digit2 :std_logic;
    signal en_digit1 :std_logic;
    signal en_digit0 :std_logic;

    signal channel_0_input: std_logic_vector(31 downto 0);
        signal channel_14_input: std_logic_vector(31 downto 0);
    signal channel_15_input: std_logic_vector(31 downto 0);


-- PS/2 keyboard interface
signal ps2_data         : std_logic_vector(7 downto 0);
signal ps2_parity_error : std_logic;
signal ps2_end_data     : std_logic;
signal ps2_peripheral_data : std_logic_vector(31 downto 0);

--------------------------------------------------------------------
-- PS/2 DATA HOLDING REGISTERS
signal ps2_data_reg  : std_logic_vector(7 downto 0);
signal ps2_ready_reg : std_logic;
signal ps2_error_reg : std_logic;

signal ps2_clear : std_logic;


begin
      resetn <= not reset;
system_wrapper_inst: system_wrapper
   port map (
      reset                                  => reset,                                
      sys_clock                              => sys_clock,                            
      usb_uart_rxd                           => usb_uart_rxd,                         
      dip_switches_16bits_tri_i(15 downto 0) => dip_switches_16bits_tri_i(15 downto 0),
      microblaze_data_in(31 downto 0)        => microblaze_data_in(31 downto 0),      
      ddr2_sdram_cas_n                       => ddr2_sdram_cas_n,                     
      ddr2_sdram_ras_n                       => ddr2_sdram_ras_n,                     
      ddr2_sdram_we_n                        => ddr2_sdram_we_n,                      
      peripheral_read_enable                 => peripheral_read_enable,               
      peripheral_write_enable                => peripheral_write_enable,              
      usb_uart_txd                           => usb_uart_txd,                         
      ddr2_sdram_addr(12 downto 0)           => ddr2_sdram_addr(12 downto 0),         
      ddr2_sdram_ba(2 downto 0)              => ddr2_sdram_ba(2 downto 0),            
      ddr2_sdram_ck_n(0 to 0)                => ddr2_sdram_ck_n(0 to 0),              
      ddr2_sdram_ck_p(0 to 0)                => ddr2_sdram_ck_p(0 to 0),              
      ddr2_sdram_cke(0 to 0)                 => ddr2_sdram_cke(0 to 0),               
      ddr2_sdram_cs_n(0 to 0)                => ddr2_sdram_cs_n(0 to 0),              
      ddr2_sdram_dm(1 downto 0)              => ddr2_sdram_dm(1 downto 0),            
      ddr2_sdram_odt(0 to 0)                 => ddr2_sdram_odt(0 to 0),               
      led_16bits_tri_o(15 downto 0)          => led_16bits_tri_o(15 downto 0),        
      microblaze_data_out(31 downto 0)       => microblaze_data_out(31 downto 0),     
      peripheral_address(31 downto 0)        => peripheral_address(31 downto 0),      
      ddr2_sdram_dq(15 downto 0)             => ddr2_sdram_dq(15 downto 0),           
      ddr2_sdram_dqs_n(1 downto 0)           => ddr2_sdram_dqs_n(1 downto 0),         
      ddr2_sdram_dqs_p(1 downto 0)           => ddr2_sdram_dqs_p(1 downto 0)         
   );
   
       CE_generator_inst : CE_generator_1kHz
        port map (
            clk => sys_clock,
            reset      => resetn,
            ce_1kHz    => ce_1kHz
        );
        
       
        
--------------------------------------------------------------------
    -- REGISTER DECODER
    -- Address bits 7 downto 0
    register_decoder_inst : decoder_8_bit
port map (
    sel => peripheral_address(7 downto 0),

    Q0  => sel_register(0),
    Q1  => sel_register(1),
    Q2  => sel_register(2),
    Q3  => sel_register(3),
    Q4  => sel_register(4),
    Q5  => sel_register(5),
    Q6  => sel_register(6),
    Q7  => sel_register(7),
    Q8  => sel_register(8),
    Q9  => sel_register(9),
    Q10 => sel_register(10),
    Q11 => sel_register(11),
    Q12 => sel_register(12),
    Q13 => sel_register(13),
    Q14 => sel_register(14),
    Q15 => sel_register(15)
        );
        
         --------------------------------------------------------------------
    -- PERIPHERAL DECODER
    -- Address bits 15 downto 8
    peripheral_decoder_inst : decoder_8_bit
        port map (
            sel => peripheral_address(15 downto 8),

            Q0 => sel_peripheral(0),
            Q1 => sel_peripheral(1),
            Q2 => sel_peripheral(2),
            Q3 => sel_peripheral(3),
            Q4 => sel_peripheral(4),
            Q5 => sel_peripheral(5),
            Q6 => sel_peripheral(6),
            Q7 => sel_peripheral(7),
            Q8 => sel_peripheral(8),
            Q9 => sel_peripheral(9),
            Q10 => sel_peripheral(10),
            Q11 => sel_peripheral(11),
            Q12 => sel_peripheral(12),
            Q13 => sel_peripheral(13),
            Q14 => sel_peripheral(14),
            Q15 => sel_peripheral(15)
        );
        
        
--------------------------------------------------------------------
    -- INPUT PERIPHERAL 0 REGISTER MULTIPLEXER
        -- Buttons are register 0 of input peripheral 0

        register_mux_inst : mux_256c_32b
port map (
    sel => peripheral_address(7 downto 0),

    channel_0_input => channel_0_input,

            channel_1_input => x"00000000",
            channel_2_input => x"00000000",
            channel_3_input => x"00000000",
            channel_4_input => x"00000000",
            channel_5_input => x"00000000",
            channel_6_input => x"00000000",
            channel_7_input => x"00000000",
            channel_8_input => x"00000000",
            channel_9_input => x"00000000",
            channel_10_input => x"00000000",
            channel_11_input => x"00000000",
            channel_12_input => x"00000000",
            channel_13_input => x"00000000",
            channel_14_input => x"00000000",
            channel_15_input => x"00000000",

            mux_out => register_mux_out
        );

    channel_0_input <= x"000000" & "000" & buttons_no_bounce;
    --p4
    
    process(sys_clock)
begin
    if rising_edge(sys_clock) then
        if resetn = '1' then
            ps2_data_reg  <= (others => '0');
            ps2_ready_reg <= '0';
            ps2_error_reg <= '0';

        else
            -- MicroBlaze clears the ready flag
            if ps2_clear = '1' then
                ps2_ready_reg <= '0';
            end if;

            -- Capture the PS/2 output when a byte arrives
            if ps2_end_data = '1' then
                ps2_data_reg  <= ps2_data;
                ps2_ready_reg <= '1';
                ps2_error_reg <= ps2_parity_error;
            end if;
        end if;
    end if;
end process;


    ps2_peripheral_data <=
    "0000000000000000000000" &
    ps2_error_reg &
    ps2_ready_reg &
    ps2_data_reg;
    --------------------------------------------------------------------
    -- INPUT PERIPHERAL MULTIPLEXER
    --
    -- Peripheral 0: 
    -- Peripheral 14: PMOD switches
    -- Peripheral 15: PMOD buttons
    --------------------------------------------------------------------

    peripheral_mux_inst : mux_256c_32b
    port map (
        sel => peripheral_address(15 downto 8),

        channel_0_input => register_mux_out,
        channel_1_input => ps2_peripheral_data, --P4

        channel_2_input => x"00000000",
        channel_3_input => x"00000000",
        channel_4_input => x"00000000",
        channel_5_input => x"00000000",
        channel_6_input => x"00000000",
        channel_7_input => x"00000000",
        channel_8_input => x"00000000",
        channel_9_input => x"00000000",
        channel_10_input => x"00000000",
        channel_11_input => x"00000000",
        channel_12_input => x"00000000",
        channel_13_input => x"00000000",

        channel_14_input => channel_14_input,
        channel_15_input => channel_15_input,

        mux_out => peripheral_mux_out
    );
        
                    channel_14_input <= x"0000000" & PMOD_SWT;
            channel_15_input <= x"0000000" & PMOD_BTN;

    --------------------------------------------------------------------
    -- MICROBLAZE READ DATA
    --------------------------------------------------------------------

    microblaze_data_in <= peripheral_mux_out
        when peripheral_read_enable = '1'
        else (others => '0');


    --------------------------------------------------------------------
    -- OUTPUT PERIPHERAL 0: DISPLAY WRITE ENABLES
    --------------------------------------------------------------------

    en_digit0 <= sel_peripheral(0) and sel_register(0)
                 and peripheral_write_enable;

    en_digit1 <= sel_peripheral(0) and sel_register(1)
                 and peripheral_write_enable;

    en_digit2 <= sel_peripheral(0) and sel_register(2)
                 and peripheral_write_enable;

    en_digit3 <= sel_peripheral(0) and sel_register(3)
                 and peripheral_write_enable;

    en_digit4 <= sel_peripheral(0) and sel_register(4)
                 and peripheral_write_enable;

    en_digit5 <= sel_peripheral(0) and sel_register(5)
                 and peripheral_write_enable;

    en_digit6 <= sel_peripheral(0) and sel_register(6)
                 and peripheral_write_enable;

    en_digit7 <= sel_peripheral(0) and sel_register(7)
                 and peripheral_write_enable;
                 
            --------------------------------------------------------------------
            -- BUTTON DEBOUNCING
            buttons_debounce_inst : register_5_bits
        port map (
            clk   => sys_clock,
            reset => resetn,
            d     => BTN,
            ce    => ce_1kHz,
            q     => buttons_no_bounce
        );
        
        
    --------------------------------------------------------------------
    -- DISPLAY ENABLE REGISTER: OUTPUT PERIPHERAL 0, REGISTER 8
    --------------------------------------------------------------------

    ce_D_flip_flop_en_display <=
        sel_peripheral(0) and
        sel_register(8) and
        peripheral_write_enable;

 display_enable_ff : D_flip_flop
        generic map (
            initial_state => '0'
        )
        port map (
            clk         => sys_clock,
            sync_reset  => resetn,
            sync_preset => '0',
            ce => ce_D_flip_flop_en_display,
            d           => microblaze_data_out(0),
            q           => en_display
        );
        
            display_controller_inst : dynamic_7_segment_display_controller_reg
        port map (
            reset   => resetn,
            clk     => sys_clock,
            ce_1kHz => ce_1kHz,

            digit0_D => digit0_data,
            digit1_D => digit1_data,
            digit2_D => digit2_data,
            digit3_D => digit3_data,
            digit4_D => digit4_data,
            digit5_D => digit5_data,
            digit6_D => digit6_data,
            digit7_D => digit7_data,

            en_display => en_display,

            en_digit7 => en_digit7,
            en_digit6 => en_digit6,
            en_digit5 => en_digit5,
            en_digit4 => en_digit4,
            en_digit3 => en_digit3,
            en_digit2 => en_digit2,
            en_digit1 => en_digit1,
            en_digit0 => en_digit0,  
            
            
            an0 => an0,
            an1 => an1,
            an2 => an2,
            an3 => an3,
            an4 => an4,
            an5 => an5,
            an6 => an6,
            an7 => an7,

            A  => CA,
            B  => CB,
            C  => CC,
            D  => CD,
            E  => CE,
            F  => CF,
            G  => CG,
            DP => DP
        );
        
        --------------------------------------------------------------------
-- SEVEN-SEGMENT DIGIT REGISTERS
--------------------------------------------------------------------

process(sys_clock)
begin
    if rising_edge(sys_clock) then

        if resetn = '1' then

            digit0_data <= x"FF";
            digit1_data <= x"FF";
            digit2_data <= x"FF";
            digit3_data <= x"FF";
            digit4_data <= x"FF";
            digit5_data <= x"FF";
            digit6_data <= x"FF";
            digit7_data <= x"FF";

        else

            if en_digit0 = '1' then
                digit0_data <= microblaze_data_out(7 downto 0);
            end if;

            if en_digit1 = '1' then
                digit1_data <= microblaze_data_out(7 downto 0);
            end if;

            if en_digit2 = '1' then
                digit2_data <= microblaze_data_out(7 downto 0);
            end if;

            if en_digit3 = '1' then
                digit3_data <= microblaze_data_out(7 downto 0);
            end if;

            if en_digit4 = '1' then
                digit4_data <= microblaze_data_out(7 downto 0);
            end if;

            if en_digit5 = '1' then
                digit5_data <= microblaze_data_out(7 downto 0);
            end if;

            if en_digit6 = '1' then
                digit6_data <= microblaze_data_out(7 downto 0);
            end if;

            if en_digit7 = '1' then
                digit7_data <= microblaze_data_out(7 downto 0);
            end if;

        end if;
    end if;
end process;

-----------------------------------------------------------
    -- PROJECT 4
    ------------------------------------------
--    top_VGA_interface_objects_inst: top_VGA_interface_objects
--   port map (
--      clk               => sys_clock,             
--      CPU_RESETN        => resetn,      
--      SW(15 downto 0)   => SW(15 downto 0), 
--      VGA_hsync         => VGA_hsync,       
--      VGA_vsync         => VGA_vsync,       
--      VGA_B(3 downto 0) => VGA_B(3 downto 0),
--      VGA_G(3 downto 0) => VGA_G(3 downto 0),
--      VGA_R(3 downto 0) => VGA_R(3 downto 0)
--   );

-- PS/2 KEYBOARD INTERFACE
PS2_keyboard_inst : entity work.PS2_basic_interface
    port map (
        clk          => sys_clock,
        reset        => resetn,
        kbclk        => kbclk,
        kbdata       => kbdata,
        data         => ps2_data,
        parity_error => ps2_parity_error,
        end_data     => ps2_end_data
    );

end Behavioral;

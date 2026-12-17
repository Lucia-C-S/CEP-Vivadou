library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_system_wrapper is
  port (
    -- Reloj y Reset
    sys_clock                 : in    STD_LOGIC;
    reset                     : in    STD_LOGIC;

    -- Entradas/Salidas placa Nexys 4 DDR
    BTN                       : in    STD_LOGIC_VECTOR (4 downto 0);
    dip_switches_16bits_tri_i : in    STD_LOGIC_VECTOR (15 downto 0);
    led_16bits_tri_o          : out   STD_LOGIC_VECTOR (15 downto 0);
    PMOD_SWT                  : in    STD_LOGIC_VECTOR (3 downto 0);
    PMOD_BTN                  : in    STD_LOGIC_VECTOR (3 downto 0);

    -- Teclado PS/2
    kbclk                     : in    STD_LOGIC;
    kbdata                    : in    STD_LOGIC;

    -- Interfaz VGA
    VGA_hsync                 : out   STD_LOGIC;
    VGA_vsync                 : out   STD_LOGIC;
    VGA_R                     : out   STD_LOGIC_VECTOR (3 downto 0);
    VGA_G                     : out   STD_LOGIC_VECTOR (3 downto 0);
    VGA_B                     : out   STD_LOGIC_VECTOR (3 downto 0);

    -- Display 7 Segmentos
    CA                        : out   STD_LOGIC;
    CB                        : out   STD_LOGIC;
    CC                        : out   STD_LOGIC;
    CD                        : out   STD_LOGIC;
    CE                        : out   STD_LOGIC;
    CF                        : out   STD_LOGIC;
    CG                        : out   STD_LOGIC;
    CDP                       : out   STD_LOGIC;
    an0                       : out   STD_LOGIC;
    an1                       : out   STD_LOGIC;
    an2                       : out   STD_LOGIC;
    an3                       : out   STD_LOGIC;
    an4                       : out   STD_LOGIC;
    an5                       : out   STD_LOGIC;
    an6                       : out   STD_LOGIC;
    an7                       : out   STD_LOGIC;

    -- UART
    usb_uart_rxd              : in    STD_LOGIC;
    usb_uart_txd              : out   STD_LOGIC;

    -- DDR2 SDRAM
    ddr2_sdram_addr           : out   STD_LOGIC_VECTOR (12 downto 0);
    ddr2_sdram_ba             : out   STD_LOGIC_VECTOR (2 downto 0);
    ddr2_sdram_cas_n          : out   STD_LOGIC;
    ddr2_sdram_ck_n           : out   STD_LOGIC_VECTOR (0 to 0);
    ddr2_sdram_ck_p           : out   STD_LOGIC_VECTOR (0 to 0);
    ddr2_sdram_cke            : out   STD_LOGIC_VECTOR (0 to 0);
    ddr2_sdram_cs_n           : out   STD_LOGIC_VECTOR (0 to 0);
    ddr2_sdram_dm             : out   STD_LOGIC_VECTOR (1 downto 0);
    ddr2_sdram_dq             : inout STD_LOGIC_VECTOR (15 downto 0);
    ddr2_sdram_dqs_n          : inout STD_LOGIC_VECTOR (1 downto 0);
    ddr2_sdram_dqs_p          : inout STD_LOGIC_VECTOR (1 downto 0);
    ddr2_sdram_odt            : out   STD_LOGIC_VECTOR (0 to 0);
    ddr2_sdram_ras_n          : out   STD_LOGIC;
    ddr2_sdram_we_n           : out   STD_LOGIC
  );
end top_system_wrapper;

architecture STRUCTURE of top_system_wrapper is

  component system_wrapper is
    port (
      ddr2_sdram_addr           : out   STD_LOGIC_VECTOR (12 downto 0);
      ddr2_sdram_ba             : out   STD_LOGIC_VECTOR (2 downto 0);
      ddr2_sdram_cas_n          : out   STD_LOGIC;
      ddr2_sdram_ck_n           : out   STD_LOGIC_VECTOR (0 to 0);
      ddr2_sdram_ck_p           : out   STD_LOGIC_VECTOR (0 to 0);
      ddr2_sdram_cke            : out   STD_LOGIC_VECTOR (0 to 0);
      ddr2_sdram_cs_n           : out   STD_LOGIC_VECTOR (0 to 0);
      ddr2_sdram_dm             : out   STD_LOGIC_VECTOR (1 downto 0);
      ddr2_sdram_dq             : inout STD_LOGIC_VECTOR (15 downto 0);
      ddr2_sdram_dqs_n          : inout STD_LOGIC_VECTOR (1 downto 0);
      ddr2_sdram_dqs_p          : inout STD_LOGIC_VECTOR (1 downto 0);
      ddr2_sdram_odt            : out   STD_LOGIC_VECTOR (0 to 0);
      ddr2_sdram_ras_n          : out   STD_LOGIC;
      ddr2_sdram_we_n           : out   STD_LOGIC;
      dip_switches_16bits_tri_i : in    STD_LOGIC_VECTOR (15 downto 0);
      led_16bits_tri_o          : out   STD_LOGIC_VECTOR (15 downto 0);
      microblaze_data_in        : in    STD_LOGIC_VECTOR (31 downto 0);
      microblaze_data_out       : out   STD_LOGIC_VECTOR (31 downto 0);
      peripheral_address        : out   STD_LOGIC_VECTOR (31 downto 0);
      peripheral_read_enable    : out   STD_LOGIC;
      peripheral_write_enable   : out   STD_LOGIC;
      reset                     : in    STD_LOGIC;
      sys_clk_i                 : in    STD_LOGIC;
      sys_clock                 : in    STD_LOGIC;
      usb_uart_rxd              : in    STD_LOGIC;
      usb_uart_txd              : out   STD_LOGIC
    );
  end component;

  component decoder_8_bit is
    port (
      sel : in  STD_LOGIC_VECTOR (7 downto 0);
      Q0  : out STD_LOGIC; Q1  : out STD_LOGIC; Q2  : out STD_LOGIC; Q3  : out STD_LOGIC;
      Q4  : out STD_LOGIC; Q5  : out STD_LOGIC; Q6  : out STD_LOGIC; Q7  : out STD_LOGIC;
      Q8  : out STD_LOGIC; Q9  : out STD_LOGIC; Q10 : out STD_LOGIC; Q11 : out STD_LOGIC;
      Q12 : out STD_LOGIC; Q13 : out STD_LOGIC; Q14 : out STD_LOGIC; Q15 : out STD_LOGIC
    );
  end component;

  component mux_256c_32b is
    port (
      sel              : in  STD_LOGIC_VECTOR (7 downto 0);
      channel_0_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_1_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_2_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_3_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_4_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_5_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_6_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_7_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_8_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_9_input  : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_10_input : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_11_input : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_12_input : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_13_input : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_14_input : in  STD_LOGIC_VECTOR (31 downto 0);
      channel_15_input : in  STD_LOGIC_VECTOR (31 downto 0);
      mux_out          : out STD_LOGIC_VECTOR (31 downto 0)
    );
  end component;

  component register_5_bits is
    port (
      clk   : in  STD_LOGIC;
      reset : in  STD_LOGIC;
      d     : in  STD_LOGIC_VECTOR (4 downto 0);
      ce    : in  STD_LOGIC;
      q     : out STD_LOGIC_VECTOR (4 downto 0)
    );
  end component;

  component register_10_bits is
    port (
      clk   : in  STD_LOGIC;
      reset : in  STD_LOGIC;
      ce    : in  STD_LOGIC;
      d     : in  STD_LOGIC_VECTOR (9 downto 0);
      q     : out STD_LOGIC_VECTOR (9 downto 0)
    );
  end component;

  component D_flip_flop is
    generic ( initial_state : STD_LOGIC := '0' );
    port (
      clk         : in  STD_LOGIC;
      sync_reset  : in  STD_LOGIC;
      sync_preset : in  STD_LOGIC;
      ce          : in  STD_LOGIC;
      d           : in  STD_LOGIC;
      q           : out STD_LOGIC
    );
  end component;

  component CE_generator_1kHz is
    port (
      clk : in  STD_LOGIC;
      reset      : in  STD_LOGIC;
      ce_1kHz    : out STD_LOGIC
    );
  end component;

  component dynamic_7_segment_display_controller_reg is
    port (
      reset      : in  STD_LOGIC;
      clk        : in  STD_LOGIC;
      ce_1kHz    : in  STD_LOGIC;
      digit0_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      digit1_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      digit2_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      digit3_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      digit4_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      digit5_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      digit6_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      digit7_D   : in  STD_LOGIC_VECTOR (7 downto 0);
      en_display : in  STD_LOGIC;
      en_digit0  : in  STD_LOGIC; en_digit1  : in  STD_LOGIC;
      en_digit2  : in  STD_LOGIC; en_digit3  : in  STD_LOGIC;
      en_digit4  : in  STD_LOGIC; en_digit5  : in  STD_LOGIC;
      en_digit6  : in  STD_LOGIC; en_digit7  : in  STD_LOGIC;
      an0 : out STD_LOGIC; an1 : out STD_LOGIC; an2 : out STD_LOGIC; an3 : out STD_LOGIC;
      an4 : out STD_LOGIC; an5 : out STD_LOGIC; an6 : out STD_LOGIC; an7 : out STD_LOGIC;
      A : out STD_LOGIC; B : out STD_LOGIC; C : out STD_LOGIC; D : out STD_LOGIC;
      E : out STD_LOGIC; F : out STD_LOGIC; G : out STD_LOGIC; DP : out STD_LOGIC
    );
  end component;

  component PS2_basic_interface is
    port (
      clk           : in  STD_LOGIC;
      reset         : in  STD_LOGIC;
      kbclk         : in  STD_LOGIC;
      kbdata        : in  STD_LOGIC;
      data_received : out STD_LOGIC_VECTOR (7 downto 0);
      parity_error  : out STD_LOGIC;
      end_data      : out STD_LOGIC
    );
  end component;

  component peripheral_vga_interface_3_objects is
    port (
      clk                : in  STD_LOGIC;
      reset              : in  STD_LOGIC;
      object_1_hposition : in  STD_LOGIC_VECTOR (9 downto 0);
      object_1_vposition : in  STD_LOGIC_VECTOR (9 downto 0);
      object_2_hposition : in  STD_LOGIC_VECTOR (9 downto 0);
      object_2_vposition : in  STD_LOGIC_VECTOR (9 downto 0);
      object_3_hposition : in  STD_LOGIC_VECTOR (9 downto 0);
      object_3_vposition : in  STD_LOGIC_VECTOR (9 downto 0);
      re_vsync_out       : out STD_LOGIC;
      fe_vsync_out       : out STD_LOGIC;
      VGA_hsync          : out STD_LOGIC;
      VGA_vsync          : out STD_LOGIC;
      VGA_R              : out STD_LOGIC_VECTOR (3 downto 0);
      VGA_G              : out STD_LOGIC_VECTOR (3 downto 0);
      VGA_B              : out STD_LOGIC_VECTOR (3 downto 0)
    );
  end component;

  -- Reloj y Reset
  signal reset_internal            : STD_LOGIC;
  signal ce_1kHz                   : STD_LOGIC;

  -- Bus MicroBlaze
  signal microblaze_data_in        : STD_LOGIC_VECTOR (31 downto 0);
  signal microblaze_data_out       : STD_LOGIC_VECTOR (31 downto 0);
  signal peripheral_address        : STD_LOGIC_VECTOR (31 downto 0);
  signal peripheral_read_enable    : STD_LOGIC;
  signal peripheral_write_enable   : STD_LOGIC;

  -- Decodificadores
  signal sel_peripheral_0          : STD_LOGIC;
  signal sel_peripheral_1          : STD_LOGIC;
  signal sel_peripheral_2          : STD_LOGIC;
  signal sel_register_0            : STD_LOGIC;
  signal sel_register_1            : STD_LOGIC;
  signal sel_register_2            : STD_LOGIC;
  signal sel_register_3            : STD_LOGIC;
  signal sel_register_4            : STD_LOGIC;
  signal sel_register_5            : STD_LOGIC;
  signal sel_register_6            : STD_LOGIC;
  signal sel_register_7            : STD_LOGIC;
  signal sel_register_8            : STD_LOGIC;

  -- Periférico 0 (7 segmentos & Botones)
  signal en_digit0, en_digit1, en_digit2, en_digit3 : STD_LOGIC;
  signal en_digit4, en_digit5, en_digit6, en_digit7 : STD_LOGIC;
  signal ce_D_flip_flop_en_display : STD_LOGIC;
  signal en_display                : STD_LOGIC;
  signal buttons_no_bounce         : STD_LOGIC_VECTOR (4 downto 0);
  signal input_peripheral_0_reg_0  : STD_LOGIC_VECTOR (31 downto 0);
  signal input_peripheral_0        : STD_LOGIC_VECTOR (31 downto 0);

  -- Periférico 1 (Teclado PS/2)
  signal ps2_data                  : STD_LOGIC_VECTOR (7 downto 0);
  signal ps2_parity_error          : STD_LOGIC;
  signal ps2_end_data              : STD_LOGIC;
  signal ps2_end_data_reg          : STD_LOGIC;
  signal reset_end_data_flip_flop  : STD_LOGIC;
  signal ps2_ff_sync_reset         : STD_LOGIC;
  signal input_peripheral_1        : STD_LOGIC_VECTOR (31 downto 0);

  -- Periférico 2 (VGA 3 objetos con doble registro)
  signal ce_obj1_hpos_aux, ce_obj1_vpos_aux : STD_LOGIC;
  signal ce_obj2_hpos_aux, ce_obj2_vpos_aux : STD_LOGIC;
  signal ce_obj3_hpos_aux, ce_obj3_vpos_aux : STD_LOGIC;
  signal obj1_hpos_aux, obj1_vpos_aux       : STD_LOGIC_VECTOR (9 downto 0);
  signal obj2_hpos_aux, obj2_vpos_aux       : STD_LOGIC_VECTOR (9 downto 0);
  signal obj3_hpos_aux, obj3_vpos_aux       : STD_LOGIC_VECTOR (9 downto 0);
  signal obj1_hpos, obj1_vpos               : STD_LOGIC_VECTOR (9 downto 0);
  signal obj2_hpos, obj2_vpos               : STD_LOGIC_VECTOR (9 downto 0);
  signal obj3_hpos, obj3_vpos               : STD_LOGIC_VECTOR (9 downto 0);
  signal re_vsync_vga, fe_vsync_vga         : STD_LOGIC;
  signal re_vsync_reg                       : STD_LOGIC;
  signal reset_re_vsync_flip_flop           : STD_LOGIC;
  signal vga_ff_sync_reset                  : STD_LOGIC;
  signal input_peripheral_2                 : STD_LOGIC_VECTOR (31 downto 0);

  -- Periféricos auxiliares 14 y 15
  signal input_peripheral_14       : STD_LOGIC_VECTOR (31 downto 0);
  signal input_peripheral_15       : STD_LOGIC_VECTOR (31 downto 0);

begin

  reset_internal <= not reset;

  -- Habilitaciones de escritura Periférico 0 (Display 7 segmentos)
  en_digit0 <= sel_peripheral_0 and sel_register_0 and peripheral_write_enable;
  en_digit1 <= sel_peripheral_0 and sel_register_1 and peripheral_write_enable;
  en_digit2 <= sel_peripheral_0 and sel_register_2 and peripheral_write_enable;
  en_digit3 <= sel_peripheral_0 and sel_register_3 and peripheral_write_enable;
  en_digit4 <= sel_peripheral_0 and sel_register_4 and peripheral_write_enable;
  en_digit5 <= sel_peripheral_0 and sel_register_5 and peripheral_write_enable;
  en_digit6 <= sel_peripheral_0 and sel_register_6 and peripheral_write_enable;
  en_digit7 <= sel_peripheral_0 and sel_register_7 and peripheral_write_enable;
  ce_D_flip_flop_en_display <= sel_peripheral_0 and sel_register_8 and peripheral_write_enable;

  -- Reset biestable PS/2 (Periférico 1, Reg 0)
  reset_end_data_flip_flop <= sel_peripheral_1 and sel_register_0 and peripheral_write_enable;
  ps2_ff_sync_reset        <= reset_internal or reset_end_data_flip_flop;

  -- Habilitaciones de escritura Periférico 2 (VGA: Regs 0..5 posiciones, Reg 6 reset re_vsync)
  ce_obj1_hpos_aux         <= sel_peripheral_2 and sel_register_0 and peripheral_write_enable;
  ce_obj1_vpos_aux         <= sel_peripheral_2 and sel_register_1 and peripheral_write_enable;
  ce_obj2_hpos_aux         <= sel_peripheral_2 and sel_register_2 and peripheral_write_enable;
  ce_obj2_vpos_aux         <= sel_peripheral_2 and sel_register_3 and peripheral_write_enable;
  ce_obj3_hpos_aux         <= sel_peripheral_2 and sel_register_4 and peripheral_write_enable;
  ce_obj3_vpos_aux         <= sel_peripheral_2 and sel_register_5 and peripheral_write_enable;
  reset_re_vsync_flip_flop <= sel_peripheral_2 and sel_register_6 and peripheral_write_enable;
  vga_ff_sync_reset        <= reset_internal or reset_re_vsync_flip_flop;

  -- Buses de entrada 32 bits hacia MicroBlaze
  input_peripheral_0_reg_0 <= x"000000" & "000" & buttons_no_bounce;
  input_peripheral_1       <= x"00000" & "00" & ps2_end_data_reg & ps2_parity_error & ps2_data;
  input_peripheral_2       <= x"0000000" & "000" & re_vsync_reg;
  input_peripheral_14      <= x"0000000" & PMOD_SWT;
  input_peripheral_15      <= x"0000000" & PMOD_BTN;

  -- MicroBlaze System Wrapper
  system_wrapper_inst : system_wrapper
    port map (
      ddr2_sdram_addr           => ddr2_sdram_addr,
      ddr2_sdram_ba             => ddr2_sdram_ba,
      ddr2_sdram_cas_n          => ddr2_sdram_cas_n,
      ddr2_sdram_ck_n           => ddr2_sdram_ck_n,
      ddr2_sdram_ck_p           => ddr2_sdram_ck_p,
      ddr2_sdram_cke            => ddr2_sdram_cke,
      ddr2_sdram_cs_n           => ddr2_sdram_cs_n,
      ddr2_sdram_dm             => ddr2_sdram_dm,
      ddr2_sdram_dq             => ddr2_sdram_dq,
      ddr2_sdram_dqs_n          => ddr2_sdram_dqs_n,
      ddr2_sdram_dqs_p          => ddr2_sdram_dqs_p,
      ddr2_sdram_odt            => ddr2_sdram_odt,
      ddr2_sdram_ras_n          => ddr2_sdram_ras_n,
      ddr2_sdram_we_n           => ddr2_sdram_we_n,
      dip_switches_16bits_tri_i => dip_switches_16bits_tri_i,
      led_16bits_tri_o          => led_16bits_tri_o,
      microblaze_data_in        => microblaze_data_in,
      microblaze_data_out       => microblaze_data_out,
      peripheral_address        => peripheral_address,
      peripheral_read_enable    => peripheral_read_enable,
      peripheral_write_enable   => peripheral_write_enable,
      reset                     => reset,
      sys_clk_i                 => sys_clock,
      sys_clock                 => sys_clock,
      usb_uart_rxd              => usb_uart_rxd,
      usb_uart_txd              => usb_uart_txd
    );

  -- Decodificadores de dirección
  peripheral_decoder : decoder_8_bit
    port map (
      sel => peripheral_address(15 downto 8),
      Q0  => sel_peripheral_0,
      Q1  => sel_peripheral_1,
      Q2  => sel_peripheral_2,
      Q3  => open, Q4  => open, Q5  => open, Q6  => open, Q7  => open,
      Q8  => open, Q9  => open, Q10 => open, Q11 => open, Q12 => open,
      Q13 => open, Q14 => open, Q15 => open
    );

  register_decoder : decoder_8_bit
    port map (
      sel => peripheral_address(7 downto 0),
      Q0  => sel_register_0,
      Q1  => sel_register_1,
      Q2  => sel_register_2,
      Q3  => sel_register_3,
      Q4  => sel_register_4,
      Q5  => sel_register_5,
      Q6  => sel_register_6,
      Q7  => sel_register_7,
      Q8  => sel_register_8,
      Q9  => open, Q10 => open, Q11 => open, Q12 => open,
      Q13 => open, Q14 => open, Q15 => open
    );

  -- Generador 1 kHz y antirrebote botones
  Inst_CE_generator_1kHz : CE_generator_1kHz
    port map (
      clk => sys_clock,
      reset      => reset_internal,
      ce_1kHz    => ce_1kHz
    );

  register_5_bits_inst : register_5_bits
    port map (
      clk   => sys_clock,
      reset => reset_internal,
      d     => BTN,
      ce    => ce_1kHz,
      q     => buttons_no_bounce
    );

  -- Display 7 segmentos (Periférico 0)
  Inst_D_flip_flop_gvo : D_flip_flop
    generic map ( initial_state => '0' )
    port map (
      clk => sys_clock, sync_reset => reset_internal, sync_preset => '0',
      ce => ce_D_flip_flop_en_display, d => microblaze_data_out(0), q => en_display
    );

  dynamic_7_segment_display_controller_reg_inst : dynamic_7_segment_display_controller_reg
    port map (
      reset => reset_internal, clk => sys_clock, ce_1kHz => ce_1kHz,
      digit0_D => microblaze_data_out(7 downto 0), digit1_D => microblaze_data_out(7 downto 0),
      digit2_D => microblaze_data_out(7 downto 0), digit3_D => microblaze_data_out(7 downto 0),
      digit4_D => microblaze_data_out(7 downto 0), digit5_D => microblaze_data_out(7 downto 0),
      digit6_D => microblaze_data_out(7 downto 0), digit7_D => microblaze_data_out(7 downto 0),
      en_display => en_display,
      en_digit0 => en_digit0, en_digit1 => en_digit1, en_digit2 => en_digit2, en_digit3 => en_digit3,
      en_digit4 => en_digit4, en_digit5 => en_digit5, en_digit6 => en_digit6, en_digit7 => en_digit7,
      an0 => an0, an1 => an1, an2 => an2, an3 => an3,
      an4 => an4, an5 => an5, an6 => an6, an7 => an7,
      A => CA, B => CB, C => CC, D => CD, E => CE, F => CF, G => CG, DP => CDP
    );

  -- Teclado PS/2 (Periférico 1)
  ps2_keyboard_basic_interface_inst : PS2_basic_interface
    port map (
      clk => sys_clock, reset => reset_internal, kbclk => kbclk, kbdata => kbdata,
      data_received => ps2_data, parity_error => ps2_parity_error, end_data => ps2_end_data
    );

  Inst_D_flip_flop_PS2_end_data : D_flip_flop
    generic map ( initial_state => '0' )
    port map (
      clk => sys_clock, sync_reset => ps2_ff_sync_reset, sync_preset => '0',
      ce => ps2_end_data, d => '1', q => ps2_end_data_reg
    );

  -- Doble banco de registros de 10 bits para VGA (Periférico 2)
  -- Etapa 1 (_aux): captura dato escrito por MicroBlaze
  reg_obj1_hpos_aux : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => ce_obj1_hpos_aux, d => microblaze_data_out(9 downto 0), q => obj1_hpos_aux);
  reg_obj1_vpos_aux : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => ce_obj1_vpos_aux, d => microblaze_data_out(9 downto 0), q => obj1_vpos_aux);
  reg_obj2_hpos_aux : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => ce_obj2_hpos_aux, d => microblaze_data_out(9 downto 0), q => obj2_hpos_aux);
  reg_obj2_vpos_aux : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => ce_obj2_vpos_aux, d => microblaze_data_out(9 downto 0), q => obj2_vpos_aux);
  reg_obj3_hpos_aux : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => ce_obj3_hpos_aux, d => microblaze_data_out(9 downto 0), q => obj3_hpos_aux);
  reg_obj3_vpos_aux : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => ce_obj3_vpos_aux, d => microblaze_data_out(9 downto 0), q => obj3_vpos_aux);

  -- Etapa 2: actualiza coordenadas estables en el flanco de bajada de vsync (fe_vsync_vga)
  reg_obj1_hpos : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => fe_vsync_vga, d => obj1_hpos_aux, q => obj1_hpos);
  reg_obj1_vpos : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => fe_vsync_vga, d => obj1_vpos_aux, q => obj1_vpos);
  reg_obj2_hpos : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => fe_vsync_vga, d => obj2_hpos_aux, q => obj2_hpos);
  reg_obj2_vpos : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => fe_vsync_vga, d => obj2_vpos_aux, q => obj2_vpos);
  reg_obj3_hpos : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => fe_vsync_vga, d => obj3_hpos_aux, q => obj3_hpos);
  reg_obj3_vpos : register_10_bits port map (clk => sys_clock, reset => reset_internal, ce => fe_vsync_vga, d => obj3_vpos_aux, q => obj3_vpos);

  -- Biestable D para capturar fin de fotograma (re_vsync_vga)
  Inst_D_flip_flop_VGA_re_vsync : D_flip_flop
    generic map ( initial_state => '0' )
    port map (
      clk => sys_clock, sync_reset => vga_ff_sync_reset, sync_preset => '0',
      ce => re_vsync_vga, d => '1', q => re_vsync_reg
    );

  -- Interfaz VGA de 3 objetos
  peripheral_vga_interface_3_objects_inst : peripheral_vga_interface_3_objects
    port map (
      clk                => sys_clock,
      reset              => reset_internal,
      object_1_hposition => obj1_hpos,
      object_1_vposition => obj1_vpos,
      object_2_hposition => obj2_hpos,
      object_2_vposition => obj2_vpos,
      object_3_hposition => obj3_hpos,
      object_3_vposition => obj3_vpos,
      re_vsync_out       => re_vsync_vga,
      fe_vsync_out       => fe_vsync_vga,
      VGA_hsync          => VGA_hsync,
      VGA_vsync          => VGA_vsync,
      VGA_R              => VGA_R,
      VGA_G              => VGA_G,
      VGA_B              => VGA_B
    );

  -- Multiplexores de lectura
  registers_peripheral_0_mux : mux_256c_32b
    port map (
      sel => peripheral_address(7 downto 0),
      channel_0_input  => input_peripheral_0_reg_0,
      channel_1_input  => x"00000001", channel_2_input  => x"00000002", channel_3_input  => x"00000003",
      channel_4_input  => x"00000004", channel_5_input  => x"00000005", channel_6_input  => x"00000006",
      channel_7_input  => x"00000007", channel_8_input  => x"00000008", channel_9_input  => x"00000009",
      channel_10_input => x"0000000A", channel_11_input => x"0000000B", channel_12_input => x"0000000C",
      channel_13_input => x"0000000D", channel_14_input => x"0000000E", channel_15_input => x"0000000F",
      mux_out          => input_peripheral_0
    );

  peripheral_mux : mux_256c_32b
    port map (
      sel => peripheral_address(15 downto 8),
      channel_0_input  => input_peripheral_0,
      channel_1_input  => input_peripheral_1,
      channel_2_input  => input_peripheral_2,
      channel_3_input  => x"00000003", channel_4_input  => x"00000004", channel_5_input  => x"00000005",
      channel_6_input  => x"00000006", channel_7_input  => x"00000007", channel_8_input  => x"00000008",
      channel_9_input  => x"00000009", channel_10_input => x"0000000A", channel_11_input => x"0000000B",
      channel_12_input => x"0000000C", channel_13_input => x"0000000D",
      channel_14_input => input_peripheral_14,
      channel_15_input => input_peripheral_15,
      mux_out          => microblaze_data_in
    );

end STRUCTURE;
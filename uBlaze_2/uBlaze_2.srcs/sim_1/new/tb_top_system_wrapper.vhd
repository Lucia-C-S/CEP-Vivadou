
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_top_system_wrapper is
end entity tb_top_system_wrapper;

architecture sim of tb_top_system_wrapper is

    constant CLK_PERIOD : time := 10 ns;

    signal sys_clock : std_logic := '0';
    signal reset     : std_logic := '1';

    signal BTN  : std_logic_vector(4 downto 0) := (others => '0');
    signal PMOD_SWT : std_logic_vector(3 downto 0) := (others => '0');
    signal PMOD_BTN : std_logic_vector(3 downto 0) := (others => '0');

    signal usb_uart_rxd : std_logic := '1';
    signal usb_uart_txd : std_logic;

    signal dip_switches_16bits_tri_i :
        std_logic_vector(15 downto 0) := (others => '0');

    signal led_16bits_tri_o : std_logic_vector(15 downto 0);

    signal ddr2_sdram_cas_n : std_logic;
    signal ddr2_sdram_ras_n : std_logic;
    signal ddr2_sdram_we_n  : std_logic;

    signal ddr2_sdram_addr : std_logic_vector(12 downto 0);
    signal ddr2_sdram_ba   : std_logic_vector(2 downto 0);

    signal ddr2_sdram_ck_n : std_logic_vector(0 to 0);
    signal ddr2_sdram_ck_p : std_logic_vector(0 to 0);
    signal ddr2_sdram_cke  : std_logic_vector(0 to 0);
    signal ddr2_sdram_cs_n : std_logic_vector(0 to 0);

    signal ddr2_sdram_dm : std_logic_vector(1 downto 0);
    signal ddr2_sdram_odt : std_logic_vector(0 to 0);

    signal ddr2_sdram_dq : std_logic_vector(15 downto 0);
    signal ddr2_sdram_dqs_n : std_logic_vector(1 downto 0);
    signal ddr2_sdram_dqs_p : std_logic_vector(1 downto 0);

    signal an0, an1, an2, an3 : std_logic;
    signal an4, an5, an6, an7 : std_logic;

    signal CA, CB, CC, CD : std_logic;
    signal CE, CF, CG, DP : std_logic;

begin

    ------------------------------------------------------------
    -- Clock
    ------------------------------------------------------------

    sys_clock <= not sys_clock after CLK_PERIOD / 2;

    ------------------------------------------------------------
    -- DUT
    ------------------------------------------------------------

    DUT : entity work.top_system_wrapper
        port map (
            sys_clock => sys_clock,
            reset => reset,

            BTN => BTN,
            PMOD_SWT => PMOD_SWT,
            PMOD_BTN => PMOD_BTN,

            usb_uart_rxd => usb_uart_rxd,
            usb_uart_txd => usb_uart_txd,

            dip_switches_16bits_tri_i =>
                dip_switches_16bits_tri_i,

            led_16bits_tri_o => led_16bits_tri_o,

            ddr2_sdram_cas_n => ddr2_sdram_cas_n,
            ddr2_sdram_ras_n => ddr2_sdram_ras_n,
            ddr2_sdram_we_n => ddr2_sdram_we_n,

            ddr2_sdram_addr => ddr2_sdram_addr,
            ddr2_sdram_ba => ddr2_sdram_ba,

            ddr2_sdram_ck_n => ddr2_sdram_ck_n,
            ddr2_sdram_ck_p => ddr2_sdram_ck_p,
            ddr2_sdram_cke => ddr2_sdram_cke,
            ddr2_sdram_cs_n => ddr2_sdram_cs_n,

            ddr2_sdram_dm => ddr2_sdram_dm,
            ddr2_sdram_odt => ddr2_sdram_odt,

            ddr2_sdram_dq => ddr2_sdram_dq,
            ddr2_sdram_dqs_n => ddr2_sdram_dqs_n,
            ddr2_sdram_dqs_p => ddr2_sdram_dqs_p,

            an0 => an0,
            an1 => an1,
            an2 => an2,
            an3 => an3,
            an4 => an4,
            an5 => an5,
            an6 => an6,
            an7 => an7,

            CA => CA,
            CB => CB,
            CC => CC,
            CD => CD,
            CE => CE,
            CF => CF,
            CG => CG,
            DP => DP
        );

    ------------------------------------------------------------
    -- Test sequence
    ------------------------------------------------------------

    stimulus : process
    begin

        report "====================================";
        report "STARTING TOP SYSTEM WRAPPER TEST";
        report "====================================";

        --------------------------------------------------------
        -- TEST 1: Reset
        --------------------------------------------------------

        reset <= '1';

        BTN <= (others => '0');
        PMOD_SWT <= (others => '0');
        PMOD_BTN <= (others => '0');

        wait for 100 ns;

        reset <= '0';

        wait for 100 ns;

        report "TEST 1 PASSED: Reset released";

        --------------------------------------------------------
        -- TEST 2: Button inputs
        --------------------------------------------------------

        BTN <= "10101";

        -- Wait for debounce enable pulses.
        wait for 6 ms;

        report "TEST 2: Button input applied";

        --------------------------------------------------------
        -- TEST 3: PMOD inputs
        --------------------------------------------------------

        PMOD_SWT <= "1100";
        PMOD_BTN <= "0011";

        wait for 100 ns;

        report "TEST 3: PMOD inputs applied";

        --------------------------------------------------------
        -- TEST 4: Display controller scanning
        --------------------------------------------------------

        wait for 20 ms;

        report "TEST 4: Display scanning interval completed";

        --------------------------------------------------------
        -- END
        --------------------------------------------------------

        report "====================================";
        report "TESTBENCH FINISHED";
        report "Inspect internal signals in waveform";
        report "====================================";

        wait;

    end process;

end architecture sim;
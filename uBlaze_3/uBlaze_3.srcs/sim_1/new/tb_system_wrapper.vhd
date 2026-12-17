library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_system_wrapper is
-- El testbench no tiene puertos
end tb_system_wrapper;

architecture Behavioral of tb_system_wrapper is

    -- Declaración del componente a testear (DUT)
    component system_wrapper is
      port (
        ddr2_sdram_addr : out STD_LOGIC_VECTOR ( 12 downto 0 );
        ddr2_sdram_ba : out STD_LOGIC_VECTOR ( 2 downto 0 );
        ddr2_sdram_cas_n : out STD_LOGIC;
        ddr2_sdram_ck_n : out STD_LOGIC_VECTOR ( 0 to 0 );
        ddr2_sdram_ck_p : out STD_LOGIC_VECTOR ( 0 to 0 );
        ddr2_sdram_cke : out STD_LOGIC_VECTOR ( 0 to 0 );
        ddr2_sdram_cs_n : out STD_LOGIC_VECTOR ( 0 to 0 );
        ddr2_sdram_dm : out STD_LOGIC_VECTOR ( 1 downto 0 );
        ddr2_sdram_dq : inout STD_LOGIC_VECTOR ( 15 downto 0 );
        ddr2_sdram_dqs_n : inout STD_LOGIC_VECTOR ( 1 downto 0 );
        ddr2_sdram_dqs_p : inout STD_LOGIC_VECTOR ( 1 downto 0 );
        ddr2_sdram_odt : out STD_LOGIC_VECTOR ( 0 to 0 );
        ddr2_sdram_ras_n : out STD_LOGIC;
        ddr2_sdram_we_n : out STD_LOGIC;
        dip_switches_16bits_tri_i : in STD_LOGIC_VECTOR ( 15 downto 0 );
        led_16bits_tri_o : out STD_LOGIC_VECTOR ( 15 downto 0 );
        reset : in STD_LOGIC;
        sys_clk_i : in STD_LOGIC;
        sys_clock : in STD_LOGIC;
        usb_uart_rxd : in STD_LOGIC;
        usb_uart_txd : out STD_LOGIC
      );
    end component;

    -- Señales de reloj y reset
    -- Asumimos 100 MHz para sys_clock y 200 MHz para sys_clk_i (típico para MIG DDR2 en Nexys A7)
    -- Si ambos son de 100 MHz en tu Block Design, cambia SYS_CLK_I_PERIOD a 10 ns.
    constant SYS_CLOCK_PERIOD : time := 10 ns; -- 100 MHz
    constant SYS_CLK_I_PERIOD : time := 5 ns;  -- 200 MHz

    signal sys_clock : std_logic := '0';
    signal sys_clk_i : std_logic := '0';
    signal reset     : std_logic := '0';

    -- Señales de periféricos (GPIO y UART)
    signal dip_switches_16bits_tri_i : std_logic_vector(15 downto 0) := (others => '0');
    signal led_16bits_tri_o          : std_logic_vector(15 downto 0);
    signal usb_uart_rxd              : std_logic := '1'; -- En reposo UART RX está a '1'
    signal usb_uart_txd              : std_logic;

    -- Señales DDR2 (dejadas en alta impedancia / sin conectar para simulación básica)
    signal ddr2_sdram_addr  : std_logic_vector(12 downto 0);
    signal ddr2_sdram_ba    : std_logic_vector(2 downto 0);
    signal ddr2_sdram_cas_n : std_logic;
    signal ddr2_sdram_ck_n  : std_logic_vector(0 to 0);
    signal ddr2_sdram_ck_p  : std_logic_vector(0 to 0);
    signal ddr2_sdram_cke   : std_logic_vector(0 to 0);
    signal ddr2_sdram_cs_n  : std_logic_vector(0 to 0);
    signal ddr2_sdram_dm    : std_logic_vector(1 downto 0);
    signal ddr2_sdram_dq    : std_logic_vector(15 downto 0) := (others => 'Z');
    signal ddr2_sdram_dqs_n : std_logic_vector(1 downto 0)  := (others => 'Z');
    signal ddr2_sdram_dqs_p : std_logic_vector(1 downto 0)  := (others => 'Z');
    signal ddr2_sdram_odt   : std_logic_vector(0 to 0);
    signal ddr2_sdram_ras_n : std_logic;
    signal ddr2_sdram_we_n  : std_logic;

begin

    -- Instancia del sistema completo
    UUT: system_wrapper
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
            reset                     => reset,
            sys_clk_i                 => sys_clk_i,
            sys_clock                 => sys_clock,
            usb_uart_rxd              => usb_uart_rxd,
            usb_uart_txd              => usb_uart_txd
        );

    -- Generación de reloj principal (100 MHz)
    clk_process : process
    begin
        sys_clock <= '0';
        wait for SYS_CLOCK_PERIOD / 2;
        sys_clock <= '1';
        wait for SYS_CLOCK_PERIOD / 2;
    end process;

    -- Generación de reloj secundario / MIG (200 MHz)
    clk_i_process : process
    begin
        sys_clk_i <= '0';
        wait for SYS_CLK_I_PERIOD / 2;
        sys_clk_i <= '1';
        wait for SYS_CLK_I_PERIOD / 2;
    end process;

    -- Proceso de estímulos
    stim_proc: process
    begin
        -- NOTA SOBRE EL RESET:
        -- En placas como Nexys A7, el botón CPU_RESETN es activo a nivel BAJO ('0' = reset, '1' = normal).
        -- Si en tu Block Design el reset es activo a nivel ALTO, invierte los valores '0' y '1' aquí abajo.
        
        reset <= '0'; -- Aplicamos reset
        dip_switches_16bits_tri_i <= x"0000";
        wait for 200 ns;

        reset <= '1'; -- Liberamos reset para que arranque el Clocking Wizard y MicroBlaze
        
        -- Esperamos un tiempo prudencial para que el PLL/MMCM bloquee (locked) y MicroBlaze ejecute main()
        -- Si tu código imprime por UART, cada mensaje tarda ~2-3 ms en transmitirse
        wait for 500 us;

        -- Prueba 1: Activar los 4 bits bajos
        dip_switches_16bits_tri_i <= x"000F";
        wait for 3 ms;

        -- Prueba 2: Patrón alterno (0xAAAA)
        dip_switches_16bits_tri_i <= x"AAAA";
        wait for 3 ms;

        -- Prueba 3: Patrón inverso (0x5555)
        dip_switches_16bits_tri_i <= x"5555";
        wait for 3 ms;

        -- Prueba 4: Todos encendidos
        dip_switches_16bits_tri_i <= x"FFFF";
        wait for 3 ms;

        -- Fin de la simulación
        assert false report "Simulacion finalizada correctamente" severity failure;
        wait;
    end process;

end Behavioral;
----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2026.11.11 10:55:12
-- Design Name: 
-- Module Name:
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

ENTITY testbench_system_wrapper IS
END testbench_system_wrapper;
 
ARCHITECTURE behavior OF testbench_system_wrapper IS 
 
   -- Component Declaration for the Unit Under Test (UUT)
   component system_wrapper
   port (
      reset                     :  in  std_logic;           
      sys_clock                 :  in  std_logic;           
      usb_uart_rxd              :  in  std_logic;           
      dip_switches_16bits_tri_i :  in  std_logic_vector(15 downto 0);
      ddr2_sdram_cas_n          :  out  std_logic;          
      ddr2_sdram_ras_n          :  out  std_logic;          
      ddr2_sdram_we_n           :  out  std_logic;          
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
      ddr2_sdram_dq             :  inout  std_logic_vector(15 downto 0);
      ddr2_sdram_dqs_n          :  inout  std_logic_vector(1 downto 0);
      ddr2_sdram_dqs_p          :  inout  std_logic_vector(1 downto 0)
   );
   end component;    
   
      
   -- Inputs
   signal reset                     :  std_logic := '0';               
   signal sys_clock                 :  std_logic := '0';               
   signal usb_uart_rxd              :  std_logic := '0';               
   signal dip_switches_16bits_tri_i :  std_logic_vector(15 downto 0) := (others => '0');
      
   -- Outputs
   signal ddr2_sdram_cas_n          :  std_logic;                      
   signal ddr2_sdram_ras_n          :  std_logic;                      
   signal ddr2_sdram_we_n           :  std_logic;                      
   signal usb_uart_txd              :  std_logic;                      
   signal ddr2_sdram_addr           :  std_logic_vector(12 downto 0);  
   signal ddr2_sdram_ba             :  std_logic_vector(2 downto 0);   
   signal ddr2_sdram_ck_n           :  std_logic_vector(0 to 0);       
   signal ddr2_sdram_ck_p           :  std_logic_vector(0 to 0);       
   signal ddr2_sdram_cke            :  std_logic_vector(0 to 0);       
   signal ddr2_sdram_cs_n           :  std_logic_vector(0 to 0);       
   signal ddr2_sdram_dm             :  std_logic_vector(1 downto 0);   
   signal ddr2_sdram_odt            :  std_logic_vector(0 to 0);       
   signal led_16bits_tri_o          :  std_logic_vector(15 downto 0);  
      
-- InOut
   signal ddr2_sdram_dq             :  std_logic_vector(15 downto 0);  
   signal ddr2_sdram_dqs_n          :  std_logic_vector(1 downto 0);   
   signal ddr2_sdram_dqs_p          :  std_logic_vector(1 downto 0);   
   
   -- Clock period definitions
   constant clk_period : time := 10 ns;

BEGIN
   
   -- Instantiate the Unit Under Test (UUT)
   system_wrapper_inst: system_wrapper
   port map (
      reset                                  => reset,                                
      sys_clock                              => sys_clock,                            
      usb_uart_rxd                           => usb_uart_rxd,                         
      dip_switches_16bits_tri_i(15 downto 0) => dip_switches_16bits_tri_i(15 downto 0),
      ddr2_sdram_cas_n                       => ddr2_sdram_cas_n,                     
      ddr2_sdram_ras_n                       => ddr2_sdram_ras_n,                     
      ddr2_sdram_we_n                        => ddr2_sdram_we_n,                      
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
      ddr2_sdram_dq(15 downto 0)             => ddr2_sdram_dq(15 downto 0),           
      ddr2_sdram_dqs_n(1 downto 0)           => ddr2_sdram_dqs_n(1 downto 0),         
      ddr2_sdram_dqs_p(1 downto 0)           => ddr2_sdram_dqs_p(1 downto 0)         
   );     
   
   -- Clock process definitions
   clk_process :process
   begin
      sys_clock <= '0';
      wait for clk_period/2;
      sys_clock <= '1';
      wait for clk_period/2;
   end process;
         
   -- Stimulus process
   stim_proc: process
   BEGIN
      -- initial conditions
    reset <= '0'; --active-low reset
    usb_uart_rxd <= '1';
    dip_switches_16bits_tri_i <= (others => '0');

    -- Keep reset active
    wait for 100 ns;

    -- Release reset
    reset <= '1';

    -- Allow the system to initialize
    wait for 200 ns;

    -- Test switch input: value 1
    dip_switches_16bits_tri_i <= "0000000000000001";
    wait for 500 us;

    -- Test switch input: value 3
    dip_switches_16bits_tri_i <= "0000000000000011";
    wait for 100 ns;

    -- Test switch input: value 255
    dip_switches_16bits_tri_i <= "0000000011111111";
    wait for 100 ns;

    -- Test all switches ON
    dip_switches_16bits_tri_i <= (others => '1');
    wait for 100 ns;

    -- Return switches to zero
    dip_switches_16bits_tri_i <= (others => '0');

      -- Wait 200 ns for global reset to finish
      wait;
     
      -- This command stops simulation when "run all" is executed
      assert (false) report "Simulation stop" severity FAILURE;
    
   END PROCESS;
    
END;

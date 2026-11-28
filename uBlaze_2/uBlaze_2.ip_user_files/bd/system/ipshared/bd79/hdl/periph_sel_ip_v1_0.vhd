library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-------------------------------------------------------------------------------------------------
-- This circuit is a custom IP that implements a simplified interface for user peripherals 
-------------------------------------------------------------------------------------------------

-- The ports related to the peripherals work as follows: 

-- "microblaze_data_out" is the data present at the AXI data bus at the moment of writing to the address of IP register 1 (in fact, to any register)  
-- microblaze_data_out <= S_AXI_WDATA(31 downto 0);

-- "peripheral_address" is the content that the Microblaze writes to the address of IP register 0
-- peripheral_address <= peripheral_reg_0(31 downto 0);

-- "peripheral_write_enable" is activated when writing to the address of IP register 1
-- peripheral_write_enable <= ce_peripheral_reg_1; 

-- "peripheral_read_enable" is activated when reading from the address of IP register 0 (in fact, from any register) 
-- peripheral_read_enable <= rdata_reg_rden;

-- "microblaze_data_in" is an external input assigned to the address of IP register 0 so that the Microblaze can read it through the AXI bus when reading from the address of IP register 0 
-- microblaze_data_in <= ;




--------------------------------
-- PERIPHERAL WRITE OPERATIONS
--------------------------------

-- To write data to a peripheral, the Microblaze must:
        -- Write the value of the "peripheral_address" as data to this custom IP's register 0
        -- Write the value of the "microblaze_data_out" as data to this custom IP's register 1        

--------------------------------
-- PERIPHERAL READ OPERATIONS
--------------------------------
-- To read data from a peripheral, the Microblaze must:
        -- Write the value of the "peripheral_address" as data to this custom IP's register 0
        -- Read the value of the "microblaze_data_in" as data from this custom IP's register 0        


entity periph_sel_ip_v1_0 is
	generic (
		-- Users to add parameters here

		-- User parameters ends
		-- Do not modify the parameters beyond this line

---------------------------------------------------------------------------------------------------------------------------
-- These generic parameters make post-implementation timing simulation impossible unless a "top_wrapper" file is defined
---------------------------------------------------------------------------------------------------------------------------

		-- Parameters of Axi Slave Bus Interface S00_AXI
		C_S00_AXI_DATA_WIDTH	: integer	:= 32;
		C_S00_AXI_ADDR_WIDTH	: integer	:= 4
	);
	port (
		-- Users to add ports here

        microblaze_data_in : in std_logic_vector(31 downto 0);
        
        microblaze_data_out : out std_logic_vector(31 downto 0);

        peripheral_address : out std_logic_vector(31 downto 0);

        peripheral_read_enable : out std_logic;
        peripheral_write_enable : out std_logic;


		-- User ports ends
		-- Do not modify the ports beyond this line


		-- Ports of Axi Slave Bus Interface S00_AXI
		s00_axi_aclk	: in std_logic;
		s00_axi_aresetn	: in std_logic;
		s00_axi_awaddr	: in std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
		s00_axi_awprot	: in std_logic_vector(2 downto 0);
		s00_axi_awvalid	: in std_logic;
		s00_axi_awready	: out std_logic;
		s00_axi_wdata	: in std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
		s00_axi_wstrb	: in std_logic_vector((C_S00_AXI_DATA_WIDTH/8)-1 downto 0);
		s00_axi_wvalid	: in std_logic;
		s00_axi_wready	: out std_logic;
		s00_axi_bresp	: out std_logic_vector(1 downto 0);
		s00_axi_bvalid	: out std_logic;
		s00_axi_bready	: in std_logic;
		s00_axi_araddr	: in std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
		s00_axi_arprot	: in std_logic_vector(2 downto 0);
		s00_axi_arvalid	: in std_logic;
		s00_axi_arready	: out std_logic;
		s00_axi_rdata	: out std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
		s00_axi_rresp	: out std_logic_vector(1 downto 0);
		s00_axi_rvalid	: out std_logic;
		s00_axi_rready	: in std_logic
	);
end periph_sel_ip_v1_0;

architecture arch_imp of periph_sel_ip_v1_0 is

	-- component declaration
	component periph_sel_ip_v1_0_S00_AXI is
		generic (
		C_S_AXI_DATA_WIDTH	: integer	:= 32;
		C_S_AXI_ADDR_WIDTH	: integer	:= 4
		);
		port (
		
		-- Users to add ports here
        microblaze_data_in : in std_logic_vector(31 downto 0);
        microblaze_data_out : out std_logic_vector(31 downto 0);
        peripheral_address : out std_logic_vector(31 downto 0);
        peripheral_read_enable : out std_logic;
        peripheral_write_enable : out std_logic;
		-- User ports ends here				
		
		S_AXI_ACLK	: in std_logic;
		S_AXI_ARESETN	: in std_logic;
		S_AXI_AWADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_AWPROT	: in std_logic_vector(2 downto 0);
		S_AXI_AWVALID	: in std_logic;
		S_AXI_AWREADY	: out std_logic;
		S_AXI_WDATA	: in std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_WSTRB	: in std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
		S_AXI_WVALID	: in std_logic;
		S_AXI_WREADY	: out std_logic;
		S_AXI_BRESP	: out std_logic_vector(1 downto 0);
		S_AXI_BVALID	: out std_logic;
		S_AXI_BREADY	: in std_logic;
		S_AXI_ARADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_ARPROT	: in std_logic_vector(2 downto 0);
		S_AXI_ARVALID	: in std_logic;
		S_AXI_ARREADY	: out std_logic;
		S_AXI_RDATA	: out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_RRESP	: out std_logic_vector(1 downto 0);
		S_AXI_RVALID	: out std_logic;
		S_AXI_RREADY	: in std_logic
		);
	end component periph_sel_ip_v1_0_S00_AXI;

begin

-- Instantiation of Axi Bus Interface S00_AXI
periph_sel_ip_v1_0_S00_AXI_inst : periph_sel_ip_v1_0_S00_AXI
	generic map (
		C_S_AXI_DATA_WIDTH	=> C_S00_AXI_DATA_WIDTH,
		C_S_AXI_ADDR_WIDTH	=> C_S00_AXI_ADDR_WIDTH
	)
	port map (

        microblaze_data_in => microblaze_data_in,
        microblaze_data_out => microblaze_data_out,
        peripheral_address => peripheral_address,
        peripheral_read_enable => peripheral_read_enable,
        peripheral_write_enable => peripheral_write_enable,

		S_AXI_ACLK	=> s00_axi_aclk,
		S_AXI_ARESETN	=> s00_axi_aresetn,
		S_AXI_AWADDR	=> s00_axi_awaddr,
		S_AXI_AWPROT	=> s00_axi_awprot,
		S_AXI_AWVALID	=> s00_axi_awvalid,
		S_AXI_AWREADY	=> s00_axi_awready,
		S_AXI_WDATA	=> s00_axi_wdata,
		S_AXI_WSTRB	=> s00_axi_wstrb,
		S_AXI_WVALID	=> s00_axi_wvalid,
		S_AXI_WREADY	=> s00_axi_wready,
		S_AXI_BRESP	=> s00_axi_bresp,
		S_AXI_BVALID	=> s00_axi_bvalid,
		S_AXI_BREADY	=> s00_axi_bready,
		S_AXI_ARADDR	=> s00_axi_araddr,
		S_AXI_ARPROT	=> s00_axi_arprot,
		S_AXI_ARVALID	=> s00_axi_arvalid,
		S_AXI_ARREADY	=> s00_axi_arready,
		S_AXI_RDATA	=> s00_axi_rdata,
		S_AXI_RRESP	=> s00_axi_rresp,
		S_AXI_RVALID	=> s00_axi_rvalid,
		S_AXI_RREADY	=> s00_axi_rready
	);

	-- Add user logic here

	-- User logic ends

end arch_imp;

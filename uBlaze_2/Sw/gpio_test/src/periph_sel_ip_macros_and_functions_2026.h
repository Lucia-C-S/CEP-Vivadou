
/*

-----------------------------------------------------------------------------------------------------------
-- The peripheral selection IP is a custom IP that implements a simplified interface for user peripherals 
-----------------------------------------------------------------------------------------------------------

-- The ports related to the peripherals work as follows: 

-- "microblaze_data_out" is the data present at the AXI data bus at the moment of writing to the address of IP register 1 (in fact, to any register)  
-- microblaze_data_out <= S_AXI_WDATA(31 downto 0);

-- "peripheral_address" is the content that the Microblaze writes to the address of IP register 0
-- peripheral_address <= peripheral_reg_0(31 downto 0);

-- "peripheral_write_enable" is activated when writing to the address of IP register 1
-- peripheral_write_enable <= ce_peripheral_reg_1; 

-- "peripheral_read_enable" is activated when reading from the address of IP register 0 
-- peripheral_read_enable <= rdata_reg_rden;

-- "microblaze_data_in" is an external input assigned to the address of IP register 0 so that the Microblaze can read it through the AXI bus when reading from the address of IP register 0 
-- microblaze_data_in <= ;

--------------------------------
-- PERIPHERAL WRITE OPERATIONS
--------------------------------

-- To write data to a peripheral, the Microblaze must:
        -- Write the value of the "peripheral_address"  as data to this custom IP's register 0
        -- Write the value of the "microblaze_data_out" as data to this custom IP's register 1        

--------------------------------
-- PERIPHERAL READ OPERATIONS
--------------------------------
-- To read data from a peripheral, the Microblaze must:
        -- Write the value of the "peripheral_address" as data to this custom IP's register 0
        -- Read the value of the "microblaze_data_in"  as data from this custom IP's register 0        


-----------------------
-- PERIPHERAL MACROS
-----------------------


-- To write a value to a register of this custom IP, the following macro must be used:

	  PERIPH_SEL_IP_mWriteReg(BaseAddress, RegOffset, Data)
	  
-- To read a value from a register of this custom IP, the following macro must be used:

	  PERIPH_SEL_IP_mReadReg(BaseAddress, RegOffset)        

-- The previous macros as well as the offsets of the registers of this custom IP, are defined in
-- the file "periph_sel_ip.h", that must be added to the Vitis software project as a source file

-- The base address of this custom IP is defined in the "xparameters.h" file with the name:

	XPAR_PERIPH_SEL_IP_0_BASEADDR



---------------
-- EXAMPLES
---------------

-- If we have used the simplified scheme for the connection of user peripherals by using two 8-bit multiplexers for input peripherals and two 8-bit decoders for output peripherals,
-- the "peripheral_address" of our peripherals is formed by the "peripheral_number" and the "register_number" in the following way:

	peripheral_address = (peripheral_number << 8) | register_number;
	
where the variables involved are initially defined as unsigned integers:

		unsigned int peripheral_address = 0;	
		unsigned int peripheral_number = 0;	
		unsigned int peripheral_register_number = 0;	

-- To write the value of the "peripheral_address" to this custom IP's register 0, in order to select the corresponding peripheral the following line must be used:

	PERIPH_SEL_IP_mWriteReg(XPAR_PERIPH_SEL_IP_0_BASEADDR, PERIPH_SEL_IP_S_AXI_SLV_REG0_OFFSET, peripheral_address)

-- To write the value of the "microblaze_data_out" to this custom IP's register 1, and therefore to the previously addressed peripheral, the following line must be used:

	PERIPH_SEL_IP_mWriteReg(XPAR_PERIPH_SEL_IP_0_BASEADDR, PERIPH_SEL_IP_S_AXI_SLV_REG1_OFFSET, microblaze_data_out)

-- To read a value from from this custom IP's register 0, and therefore from the previously addressed peripheral, the following line must be used:

	  microblaze_data_in = PERIPH_SEL_IP_mReadReg(XPAR_PERIPH_SEL_IP_0_BASEADDR, PERIPH_SEL_IP_S_AXI_SLV_REG0_OFFSET)

*/

// --------------------------------------------------------------------------------------------------------
// -- In order to simplify the operations on user peripherals, the following functions have been created --
// --------------------------------------------------------------------------------------------------------

// Write data function declaration
// Function that writes data to the user peripheral and register whose numbers are indicated
// by using the necessary "PERIPH_SEL_IP_mWriteReg" and "PERIPH_SEL_IP_mReadReg" macros

void write_to_user_peripheral (unsigned int peripheral_number, unsigned int register_number, int microblaze_data_out); 

// Read data function declaration
// Function that reads data from the user peripheral and register whose numbers are indicated
// by using the necessary "PERIPH_SEL_IP_mWriteReg" and "PERIPH_SEL_IP_mReadReg" macros

int read_from_user_peripheral (unsigned int peripheral_number, unsigned int register_number);
     	
    	

#include <xil_io.h>
#include <stdio.h>
#include "xparameters.h"
#include "xil_cache.h"
#include "periph_sel_ip.h"

// Write data function declaration
// Function that writes data to the user peripheral and register whose numbers are indicated
// by using the necessary "PERIPH_SEL_IP_mWriteReg" and "PERIPH_SEL_IP_mReadReg" macros

void write_to_user_peripheral (unsigned int peripheral_number, unsigned int register_number, int microblaze_data_out) 
{
	// Address the user peripheral and register
	PERIPH_SEL_IP_mWriteReg(XPAR_PERIPH_SEL_IP_0_BASEADDR, PERIPH_SEL_IP_S_AXI_SLV_REG0_OFFSET, (peripheral_number << 8) | register_number);
	// Write data to that register of the user peripheral
	PERIPH_SEL_IP_mWriteReg(XPAR_PERIPH_SEL_IP_0_BASEADDR, PERIPH_SEL_IP_S_AXI_SLV_REG1_OFFSET, microblaze_data_out);

}


// Read data function declaration
// Function that reads data from the user peripheral and register whose numbers are indicated
// by using the necessary "PERIPH_SEL_IP_mWriteReg" and "PERIPH_SEL_IP_mReadReg" macros

int read_from_user_peripheral (unsigned int peripheral_number, unsigned int register_number)
{
	int data = 0;
	// Address the user peripheral and register
	PERIPH_SEL_IP_mWriteReg(XPAR_PERIPH_SEL_IP_0_BASEADDR, PERIPH_SEL_IP_S_AXI_SLV_REG0_OFFSET, (peripheral_number << 8) | register_number);
	// Read data from that register of the user peripheral
	data = PERIPH_SEL_IP_mReadReg(XPAR_PERIPH_SEL_IP_0_BASEADDR, PERIPH_SEL_IP_S_AXI_SLV_REG0_OFFSET);
	return data;

}



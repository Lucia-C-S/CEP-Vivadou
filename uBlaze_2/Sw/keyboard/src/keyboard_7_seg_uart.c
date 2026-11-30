
#include <stdio.h>
#include "xparameters.h"
#include "xil_cache.h"
#include "xgpio.h"
#include "xil_printf.h"
#include "sleep.h"

#include "periph_sel_ip.h"
#include "periph_sel_ip_macros_and_functions_2026.h"

#define SWITCHES_CHANNEL        1
#define LEDS_CHANNEL            1

#define GPIO_LEDS_BASEADDR      XPAR_XGPIO_1_BASEADDR

// User Peripheral 0 (buttons input & 7-Segment Display output)
#define USER_PERIPH_0           0
#define REG_BUTTONS             0
#define REG_DIGIT_0             0
#define REG_DIGIT_1             1
#define REG_DIGIT_2             2
#define REG_DIGIT_3             3
#define REG_DIGIT_4             4
#define REG_DIGIT_5             5
#define REG_DIGIT_6             6
#define REG_DIGIT_7             7
#define REG_EN_DISPLAY          8

// User Peripheral 1 (PS/2 Keyboard)
#define USER_PERIPH_KEYBOARD    1
#define REG_KEYBOARD_DATA       0

// Keyboard register bit masks
#define KEYBOARD_DATA_MASK      0xFF
#define KEYBOARD_READY_MASK     (1U << 8)
#define KEYBOARD_ERROR_MASK     (1U << 9)

// Value written to clear data_ready
#define KEYBOARD_CLEAR_VALUE    0x01


// Active-high 7-segment lookup table
static const u8 HEX_TO_7SEG[16] = {
    0xFC, // 0
    0x60, // 1
    0xDA, // 2
    0xF2, // 3
    0x66, // 4
    0xB6, // 5
    0xBE, // 6
    0xE0, // 7
    0xFE, // 8
    0xF6, // 9
    0xEE, // A
    0x3E, // b
    0x9C, // C
    0x7A, // d
    0x9E, // E
    0x8E  // F
};


static char ps2_set2_to_ascii(u8 code)
{
    switch (code)
    {
        // Letters
        case 0x1C: return 'a';
        case 0x32: return 'b';
        case 0x21: return 'c';
        case 0x23: return 'd';
        case 0x24: return 'e';
        case 0x2B: return 'f';
        case 0x34: return 'g';
        case 0x33: return 'h';
        case 0x43: return 'i';
        case 0x3B: return 'j';
        case 0x42: return 'k';
        case 0x4B: return 'l';
        case 0x3A: return 'm';
        case 0x31: return 'n';
        case 0x44: return 'o';
        case 0x4D: return 'p';
        case 0x15: return 'q';
        case 0x2D: return 'r';
        case 0x1B: return 's';
        case 0x2C: return 't';
        case 0x3C: return 'u';
        case 0x2A: return 'v';
        case 0x1D: return 'w';
        case 0x22: return 'x';
        case 0x35: return 'y';
        case 0x1A: return 'z';

        // Numbers
        case 0x16: return '1';
        case 0x1E: return '2';
        case 0x26: return '3';
        case 0x25: return '4';
        case 0x2E: return '5';
        case 0x36: return '6';
        case 0x3D: return '7';
        case 0x3E: return '8';
        case 0x46: return '9';
        case 0x45: return '0';

        // Common keys
        case 0x29: return ' ';
        case 0x5A: return '\n';
        case 0x66: return '\b';
        case 0x0D: return '\t';
        case 0x4E: return '-';
        case 0x55: return '=';
        case 0x54: return '[';
        case 0x5B: return ']';
        case 0x5D: return '\\';
        case 0x4C: return ';';
        case 0x52: return '\'';
        case 0x41: return ',';
        case 0x49: return '.';
        case 0x4A: return '/';

        default: return 0;
    }
}


int main()
{
    // Enable MicroBlaze cache memories
    Xil_ICacheEnable();
    Xil_DCacheEnable();

    xil_printf("Entering main...\n\r");

    int Status;
    XGpio GpioOutput_LEDs;

    // Initialize LEDs GPIO
    Status = XGpio_Initialize(
        &GpioOutput_LEDs,
        GPIO_LEDS_BASEADDR
    );

    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // Configure LEDs as outputs
    XGpio_SetDataDirection(
        &GpioOutput_LEDs,
        LEDS_CHANNEL,
        0x00000000
    );

    // Clear display
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_2, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_3, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_4, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_5, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_EN_DISPLAY, 1);

    // PS/2 prefix flags
    u8 break_pending = 0;
    u8 extended_pending = 0;

    // Last scan code printed to UART
    u8 last_scan_code = 0xFF;

    while (1)
    {
        // Read keyboard register
        u32 keyboard = read_from_user_peripheral(
            USER_PERIPH_KEYBOARD,
            REG_KEYBOARD_DATA
        );

        // Check if a new keyboard byte is available
        if (keyboard & KEYBOARD_READY_MASK)
        {
            // Extract scan code
            u8 scan_code = keyboard & KEYBOARD_DATA_MASK;

            // Clear hardware ready flag
            write_to_user_peripheral(
                USER_PERIPH_KEYBOARD,
                REG_KEYBOARD_DATA,
                KEYBOARD_CLEAR_VALUE
            );

            // Check parity error
            if (keyboard & KEYBOARD_ERROR_MASK)
            {
                xil_printf("Keyboard parity error!\n\r");
            }
            else
            {
                // Detect break and extended prefixes
                if (scan_code == 0xF0)
                {
                    break_pending = 1;
                }
                else if (scan_code == 0xE0)
                {
                    extended_pending = 1;
                }
                else
                {
                    // Process only key-press codes
                    if (!break_pending && !extended_pending)
                    {
                        // Display hexadecimal scan code
                        u8 low_nibble = scan_code & 0x0F;
                        u8 high_nibble = (scan_code >> 4) & 0x0F;

                        write_to_user_peripheral(
                            USER_PERIPH_0,
                            REG_DIGIT_0,
                            HEX_TO_7SEG[low_nibble]
                        );

                        write_to_user_peripheral(
                            USER_PERIPH_0,
                            REG_DIGIT_1,
                            HEX_TO_7SEG[high_nibble]
                        );

                        // Display scan code on LEDs
                        XGpio_DiscreteWrite(
                            &GpioOutput_LEDs,
                            LEDS_CHANNEL,
                            scan_code & 0x00FF
                        );

                        // Print only once for each new scan code
                        if (scan_code != last_scan_code)
                        {
                            // Send hexadecimal scan code to UART
                            xil_printf(
                                "PS/2 code: 0x%02X\r\n",
                                scan_code
                            );

                            // Convert scan code to ASCII
                            char ascii = ps2_set2_to_ascii(scan_code);

                            // Send ASCII character to UART
                            if (ascii != 0)
                            {
                                xil_printf(
                                    "ASCII: %c\r\n",
                                    ascii
                                );
                            }

                            // Save last printed scan code
                            last_scan_code = scan_code;
                        }
                    }

                    // Reset prefix flags
                    break_pending = 0;
                    extended_pending = 0;
                }
            }
        }
    }

    // Disable MicroBlaze caches
    Xil_DCacheDisable();
    Xil_ICacheDisable();

    return 0;
}

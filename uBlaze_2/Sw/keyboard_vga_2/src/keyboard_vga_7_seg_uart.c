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


// Pushbutton bit masks
#define BTNC_MASK               (1 << 0)  // BTN[0] - N17
#define BTNU_MASK               (1 << 1)  // BTN[1] - M18
#define BTNR_MASK               (1 << 2)  // BTN[2] - M17
#define BTND_MASK               (1 << 3)  // BTN[3] - P18
#define BTNL_MASK               (1 << 4)  // BTN[4] - P17

// VGA output peripheral
#define USER_PERIPH_VGA       2

#define REG_OBJ1_HPOS         0
#define REG_OBJ1_VPOS         1
#define REG_OBJ2_HPOS         2
#define REG_OBJ2_VPOS         3

// VGA input peripheral
#define USER_PERIPH_VGA_INPUT 2 // Corregido de 3 a 2 según periférico VGA
#define REG_VGA_VSYNC         0

// Screen dimensions
#define VGA_WIDTH             640
#define VGA_HEIGHT            480

// Límites ajustados al tamaño real de object_1 (ancho 10) y object_2 (8x8)
#define MAX_OBJ1_X            (VGA_WIDTH - 10)
#define MAX_OBJ2_X            (VGA_WIDTH - 8)
#define MAX_OBJ2_Y            (VGA_HEIGHT - 8)

// Movement
#define MOVE_STEP             5

// Automatic movement: one update every 30 frames
#define AUTO_MOVE_FRAMES      30


#define MODE_MANUAL 0
#define MODE_AUTO   1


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
    XGpio GpioOutput_LEDs, GpioInput_Switches;

    // SWITCHES
	 Status = XGpio_Initialize (&GpioInput_Switches, XPAR_AXI_GPIO_0_BASEADDR);
	 if (Status != XST_SUCCESS) {
         		xil_printf("Gpio Initialization Failed\r\n");
		  return XST_FAILURE;
	 }
     
    // Initialize LEDs GPIO
    Status = XGpio_Initialize (&GpioOutput_LEDs, XPAR_AXI_GPIO_1_BASEADDR);
	 if (Status != XST_SUCCESS) {
        		xil_printf("Gpio Initialization Failed\r\n");
		  return XST_FAILURE;
	 }
     

 /* Set the direction for all signals to be inputs */
	 XGpio_SetDataDirection(&GpioInput_Switches, SWITCHES_CHANNEL, 0xFFFFFFFF);
    // Configure LEDs as outputs
    XGpio_SetDataDirection(
        &GpioOutput_LEDs,
        LEDS_CHANNEL,
        0x00000000
    );

    // Clear 7-seg-display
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


    //initialize the positions of the objects 1 and 2
    u32 object1_x = 100;
    u32 object1_y = 100;

    u32 object2_x = 200;
    u32 object2_y = 236;

    u32 prev_buttons = 0;
    u32 prev_vsync = 0;

    u32 frame_counter = 0;

    int direction_x = 1;
    int direction_y = 1; 
    //initialize movement mode
    u32 movement_mode = MODE_MANUAL;
  
    //Send the initial coordinates to the VGA hardware:
        write_to_user_peripheral(
            USER_PERIPH_VGA, REG_OBJ1_HPOS, object1_x
        );

        write_to_user_peripheral(
            USER_PERIPH_VGA, REG_OBJ1_VPOS, object1_y
        );

        write_to_user_peripheral(
            USER_PERIPH_VGA, REG_OBJ2_HPOS, object2_x
        );

        write_to_user_peripheral(
            USER_PERIPH_VGA, REG_OBJ2_VPOS, object2_y
        ); 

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

        // --------------------------------------------
        // 1. OBJECT 1: horizontal position from switches
        // --------------------------------------------

        
        // Read physical switches
        u32 switches = XGpio_DiscreteRead(
            &GpioInput_Switches,
            SWITCHES_CHANNEL
        );

        // Use the 10 least significant bits as horizontal position
        u32 new_object1_x = switches & 0x3FF;

        // Keep the coordinate inside the 640-pixel screen (ancho de pared = 10)
        if (new_object1_x > MAX_OBJ1_X) {
            new_object1_x = MAX_OBJ1_X;
        }

        // Only write when the position changes
        if (new_object1_x != object1_x) {
            object1_x = new_object1_x;

            write_to_user_peripheral(
                USER_PERIPH_VGA,
                REG_OBJ1_HPOS,
                object1_x
            );
        }

        // --------------------------------------------
        // 2. OBJECT 2: manual movement with buttons
        // --------------------------------------------

/* Read pushbuttons */
u32 buttons = (u32)read_from_user_peripheral(
    USER_PERIPH_0, REG_BUTTONS
) & 0x1F;

/* Detect newly pressed buttons */
u32 pressed = buttons & (~prev_buttons);

/* Toggle movement mode with the center button */
if (pressed & BTNC_MASK) {
    movement_mode = !movement_mode;

    if (movement_mode == MODE_MANUAL) {
        xil_printf("Manual movement enabled\r\n");
    }
    else {
        xil_printf("Automatic movement enabled\r\n");

        frame_counter = 0;

        // Synchronize VSYNC before detecting rising edges.
        prev_vsync = read_from_user_peripheral(
            USER_PERIPH_VGA_INPUT, REG_VGA_VSYNC
        ) & 0x1;
    }
}

/* --------------------------------------------
   MANUAL MOVEMENT
   -------------------------------------------- */
if (movement_mode == MODE_MANUAL) {

    if (pressed & BTNU_MASK) {
        if (object2_y >= MOVE_STEP)
            object2_y -= MOVE_STEP;
        else
            object2_y = 0;
    }

    if (pressed & BTND_MASK) {
        if (object2_y + MOVE_STEP <= MAX_OBJ2_Y)
            object2_y += MOVE_STEP;
        else
            object2_y = MAX_OBJ2_Y;
    }

    if (pressed & BTNL_MASK) {
        if (object2_x >= MOVE_STEP)
            object2_x -= MOVE_STEP;
        else
            object2_x = 0;
    }

    if (pressed & BTNR_MASK) {
        if (object2_x + MOVE_STEP <= MAX_OBJ2_X)
            object2_x += MOVE_STEP;
        else
            object2_x = MAX_OBJ2_X;
    }

    // Write coordinates only when a directional button is pressed.
    if (pressed & (BTNU_MASK | BTND_MASK |
                   BTNL_MASK | BTNR_MASK)) {

        write_to_user_peripheral(
            USER_PERIPH_VGA, REG_OBJ2_HPOS, object2_x
        );

        write_to_user_peripheral(
            USER_PERIPH_VGA, REG_OBJ2_VPOS, object2_y
        );
    }
}

/* --------------------------------------------
   AUTOMATIC MOVEMENT
   -------------------------------------------- */
else if (movement_mode == MODE_AUTO) {

    u32 vsync = read_from_user_peripheral(
        USER_PERIPH_VGA_INPUT, REG_VGA_VSYNC
    ) & 0x1;

    // Detect a rising edge of VSYNC.
    if (vsync == 1 && prev_vsync == 0) {

        frame_counter++;

        // Move once every 30 frames.
        if (frame_counter >= AUTO_MOVE_FRAMES) {

            frame_counter = 0;

            // Horizontal movement.
            if (direction_x == 1) {
                if (object2_x + MOVE_STEP >= MAX_OBJ2_X) {
                    object2_x = MAX_OBJ2_X;
                    direction_x = -1;
                }
                else {
                    object2_x += MOVE_STEP;
                }
            }
            else {
                if (object2_x <= MOVE_STEP) {
                    object2_x = 0;
                    direction_x = 1;
                }
                else {
                    object2_x -= MOVE_STEP;
                }
            }

            // Vertical movement.
            if (direction_y == 1) {
                if (object2_y + MOVE_STEP >= MAX_OBJ2_Y) {
                    object2_y = MAX_OBJ2_Y;
                    direction_y = -1;
                }
                else {
                    object2_y += MOVE_STEP;
                }
            }
            else {
                if (object2_y <= MOVE_STEP) {
                    object2_y = 0;
                    direction_y = 1;
                }
                else {
                    object2_y -= MOVE_STEP;
                }
            }

            // Send updated coordinates to VGA hardware.
            write_to_user_peripheral(
                USER_PERIPH_VGA, REG_OBJ2_HPOS, object2_x
            );

            write_to_user_peripheral(
                USER_PERIPH_VGA, REG_OBJ2_VPOS, object2_y
            );
        }
    }

    prev_vsync = vsync;
}

/* Update button state every iteration. */
prev_buttons = buttons;    
}

    // Disable MicroBlaze caches
    Xil_DCacheDisable();
    Xil_ICacheDisable();

    return 0;
}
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

#define GPIO_SWITCHES_BASEADDR  XPAR_XGPIO_0_BASEADDR
#define GPIO_LEDS_BASEADDR      XPAR_XGPIO_1_BASEADDR

// User Peripheral 0 (Buttons input & 7-Segment Display output)
#define USER_PERIPH_0           0
#define REG_BUTTONS             0   // Read: BTN(4 downto 0)
#define REG_DIGIT_0             0   // Write: 7-seg digit 0 (LSB / rightmost)
#define REG_DIGIT_1             1   // Write: 7-seg digit 1
#define REG_DIGIT_2             2   // Write: 7-seg digit 2
#define REG_DIGIT_3             3   // Write: 7-seg digit 3
#define REG_DIGIT_4             4   // Write: 7-seg digit 4
#define REG_DIGIT_5             5   // Write: 7-seg digit 5
#define REG_DIGIT_6             6   // Write: 7-seg digit 6
#define REG_DIGIT_7             7   // Write: 7-seg digit 7 (MSB / leftmost)
#define REG_EN_DISPLAY          8   // Write: 1 = display ON, 0 = display OFF

// Pushbutton bit masks
#define BTNC_MASK               (1 << 0)  // BTN[0] - N17
#define BTNU_MASK               (1 << 1)  // BTN[1] - M18
#define BTNR_MASK               (1 << 2)  // BTN[2] - M17
#define BTND_MASK               (1 << 3)  // BTN[3] - P18
#define BTNL_MASK               (1 << 4)  // BTN[4] - P17

#define POLL_DELAY_US           5000 //tiempo on
#define LED_STEP_TICKS          30 //tiempo de cambio

// Active-high 7-segment lookup table ordered as: A(7) B(6) C(5) D(4) E(3) F(2) G(1) DP(0)
static const u8 HEX_TO_7SEG[16] = {
    0xFC, // 0: A B C D E F
    0x60, // 1: B C
    0xDA, // 2: A B D E G
    0xF2, // 3: A B C D G
    0x66, // 4: B C F G
    0xB6, // 5: A C D F G
    0xBE, // 6: A C D E F G
    0xE0, // 7: A B C
    0xFE, // 8: A B C D E F G
    0xF6, // 9: A B C D F G
    0xEE, // A: A B C E F G
    0x3E, // b: C D E F G
    0x9C, // C: A D E F
    0x7A, // d: B C D E G
    0x9E, // E: A D E F G
    0x8E  // F: A E F G
};

int main()
{
    // Enable MicroBlaze cache memories
    Xil_ICacheEnable();
    Xil_DCacheEnable();

    xil_printf("se ha ejecutado el .c\n\r");

    int Status;
    XGpio GpioInput_Switches;
    XGpio GpioOutput_LEDs;

    // Initialize Switches GPIO
    Status = XGpio_Initialize(&GpioInput_Switches, GPIO_SWITCHES_BASEADDR);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // Initialize LEDs GPIO
    Status = XGpio_Initialize(&GpioOutput_LEDs, GPIO_LEDS_BASEADDR);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // ponemos salida y entradas en gpio
    XGpio_SetDataDirection(&GpioInput_Switches, SWITCHES_CHANNEL, 0xFFFFFFFF);
    XGpio_SetDataDirection(&GpioOutput_LEDs, LEDS_CHANNEL, 0x00000000);

    // limpiamos todo para debuggear
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_2, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_3, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_4, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_5, 0x00);
    write_to_user_peripheral(USER_PERIPH_0, REG_EN_DISPLAY, 1);

    // State variables
    u32 prev_buttons = 0;
    int led_index = 15;         // Start from leftmost LED (LD15)
    int dir_left_to_right = 1;  // 1: LD15 -> LD0, 0: LD0 -> LD15
    int tick_counter = 0;

    while (1)
    {
        // detectar boton usando correspndiente mascara
        u32 buttons = (u32)read_from_user_peripheral(USER_PERIPH_0, REG_BUTTONS) & 0x1F;
        u32 pressed = buttons & (~prev_buttons); // Rising edge detection
        prev_buttons = buttons;

        if (pressed != 0) {
            if (pressed & BTNC_MASK) {
                xil_printf("Boton presionado: BTNC\n\r");
            }
            if (pressed & BTNU_MASK) {
                dir_left_to_right = !dir_left_to_right;
                xil_printf("Boton presionado: BTNU -> Cambio de direccion(%s)\n\r",
                           dir_left_to_right ? "Left to Right" : "Right to Left");
            }
            if (pressed & BTNL_MASK) {
                xil_printf("Boton presionado: BTNL\n\r");
            }
            if (pressed & BTNR_MASK) {
                xil_printf("Boton presionado: BTNR\n\r");
            }
            if (pressed & BTND_MASK) {
                xil_printf("Boton presionado: BTND\n\r");
            }
        }

        // escribir hex usando funcion HEX_TO_7SEG
        u32 switches = XGpio_DiscreteRead(&GpioInput_Switches, SWITCHES_CHANNEL) & 0xFFFF;

        u8 sw_lsb_low  = switches & 0x0F;          // SW[3:0]
        u8 sw_lsb_high = (switches >> 4) & 0x0F;   // SW[7:4]
        u8 sw_msb_low  = (switches >> 8) & 0x0F;   // SW[11:8]
        u8 sw_msb_high = (switches >> 12) & 0x0F;  // SW[15:12]

        write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_0, HEX_TO_7SEG[sw_lsb_low]);//primero
        write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_1, HEX_TO_7SEG[sw_lsb_high]);//segundo
        write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_6, HEX_TO_7SEG[sw_msb_low]);//penultimo
        write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_7, HEX_TO_7SEG[sw_msb_high]);//ultimo

        // loop de leds

        if (tick_counter == 0) {
            XGpio_DiscreteWrite(&GpioOutput_LEDs, LEDS_CHANNEL, (1U << led_index));

            if (dir_left_to_right) { //cambios de direccion
                led_index = (led_index == 0) ? 15 : (led_index - 1);
            } else {
                led_index = (led_index == 15) ? 0 : (led_index + 1);
            }
        }

        tick_counter++;
        if (tick_counter >= LED_STEP_TICKS) {
            tick_counter = 0;
        }

        usleep(POLL_DELAY_US);
    }

    // Disable MicroBlaze cache memories
    Xil_DCacheDisable();
    Xil_ICacheDisable();
    return 0;
}
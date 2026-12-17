#include <stdio.h>
#include "xparameters.h"
#include "xil_cache.h"
#include "xgpio.h"
#include "xil_printf.h"

#include "periph_sel_ip.h"
#include "periph_sel_ip_macros_and_functions_2026.h"

// -----------------------------------------------------------------------------
// GPIO (Interruptores)
// -----------------------------------------------------------------------------
#define SWITCHES_CHANNEL        1
#define GPIO_SWITCHES_BASEADDR  XPAR_XGPIO_0_BASEADDR

// -----------------------------------------------------------------------------
// Periférico 0: Display de 7 segmentos (Escritura) y Botones (Lectura)
// -----------------------------------------------------------------------------
#define PERIPH_0                0

// Registros de escritura (7 segmentos)
#define REG_DIGIT_0             0
#define REG_DIGIT_1             1
#define REG_DIGIT_2             2
#define REG_DIGIT_3             3
#define REG_DIGIT_4             4
#define REG_DIGIT_5             5
#define REG_DIGIT_6             6
#define REG_DIGIT_7             7
#define REG_EN_DISPLAY          8

// Registro de lectura (Botones) y máscaras según XDC
#define REG_BUTTONS             0
#define BTNC_MASK               (1 << 0)
#define BTNU_MASK               (1 << 1)
#define BTNR_MASK               (1 << 2)
#define BTND_MASK               (1 << 3)
#define BTNL_MASK               (1 << 4)

// -----------------------------------------------------------------------------
// Periférico 1: Teclado PS/2 (dirección 0x0000_0100)
// -----------------------------------------------------------------------------
#define PERIPH_PS2              1
#define REG_PS2_DATA            0

// Máscaras de bits en input_peripheral_1: [9]=end_data_reg, [8]=parity_error, [7:0]=data
#define PS2_DATA_MASK           0x000000FF
#define PS2_PARITY_MASK         (1 << 8)
#define PS2_END_DATA_MASK       (1 << 9)

// -----------------------------------------------------------------------------
// Periférico 2: Interfaz VGA 3 objetos (direcciones 0x0000_0200 .. 0x0000_0206)
// -----------------------------------------------------------------------------
#define PERIPH_VGA              2
#define REG_VGA_RE_VSYNC        0   // Lectura: bit 0 = re_vsync_reg
#define REG_OBJ1_HPOS           0   // Escritura
#define REG_OBJ1_VPOS           1   // Escritura
#define REG_OBJ2_HPOS           2   // Escritura
#define REG_OBJ2_VPOS           3   // Escritura
#define REG_OBJ3_HPOS           4   // Escritura
#define REG_OBJ3_VPOS           5   // Escritura
#define REG_VGA_RST_VSYNC       6   // Escritura: limpia biestable re_vsync

// Límites de pantalla VGA 640x480
#define SCREEN_W                640
#define SCREEN_H                480
#define OBJ2_SIZE               8

// Tabla Hexadecimal -> 7 segmentos (A,B,C,D,E,F,G,DP activos a nivel alto)
static const u8 HEX_TO_7SEG[16] = {
    0xFC, 0x60, 0xDA, 0xF2, 0x66, 0xB6, 0xBE, 0xE0,
    0xFE, 0xF6, 0xEE, 0x3E, 0x9C, 0x7A, 0x9E, 0x8E
};

// Conversión PS/2 Set-2 -> ASCII
static char ps2_set2_to_ascii_char(u8 code)
{
    switch (code) {
        // Letras (mayúsculas)
        case 0x1C: return 'A';
        case 0x32: return 'B';
        case 0x21: return 'C';
        case 0x23: return 'D';
        case 0x24: return 'E';
        case 0x2B: return 'F';
        case 0x34: return 'G';
        case 0x33: return 'H';
        case 0x43: return 'I';
        case 0x3B: return 'J';
        case 0x42: return 'K';
        case 0x4B: return 'L';
        case 0x3A: return 'M';
        case 0x31: return 'N';
        case 0x44: return 'O';
        case 0x4D: return 'P';
        case 0x15: return 'Q';
        case 0x2D: return 'R';
        case 0x1B: return 'S';
        case 0x2C: return 'T';
        case 0x3C: return 'U';
        case 0x2A: return 'V';
        case 0x1D: return 'W';
        case 0x22: return 'X';
        case 0x35: return 'Y';
        case 0x1A: return 'Z';

        // Fila numérica
        case 0x45: return '0';
        case 0x16: return '1';
        case 0x1E: return '2';
        case 0x26: return '3';
        case 0x25: return '4';
        case 0x2E: return '5';
        case 0x36: return '6';
        case 0x3D: return '7';
        case 0x3E: return '8';
        case 0x46: return '9';

        // Teclas especiales
        case 0x29: return ' ';   // Espacio
        case 0x5A: return '\r';  // Enter
        case 0x66: return '\b';  // Backspace
        default:   return 0;     // No soportado
    }
}

int main()
{
    Xil_ICacheEnable();
    Xil_DCacheEnable();

    xil_printf("empezó\n\r");

    // Inicializar GPIO de interruptores
    XGpio GpioInput_Switches;
    if (XGpio_Initialize(&GpioInput_Switches, GPIO_SWITCHES_BASEADDR) != XST_SUCCESS) {
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&GpioInput_Switches, SWITCHES_CHANNEL, 0xFFFFFFFF);

    // Apagar todos los dígitos inicialmente y encender el display de 7 segmentos
    for (int reg = REG_DIGIT_0; reg <= REG_DIGIT_7; reg++) {
        write_to_user_peripheral(PERIPH_0, reg, 0x00);
    }
    write_to_user_peripheral(PERIPH_0, REG_EN_DISPLAY, 1);

    // Variables de estado PS/2
    int break_pending = 0;
    int extended_pending = 0;

    // Variables de estado VGA
    int obj1_x = 300;
    int obj2_x = 200;
    int obj2_y = 250;
    int vx = 2;
    int vy = 2;
    int auto_move = 1;
    u32 prev_buttons = 0;

    while (1)
    {
        // =====================================================================
        // TAREA 1: TECLADO PS/2 -> 7 SEGMENTOS Y UART
        // =====================================================================
        u32 ps2_reg = (u32)read_from_user_peripheral(PERIPH_PS2, REG_PS2_DATA);

        if (ps2_reg & PS2_END_DATA_MASK) {
            u8 scan_code    = (u8)(ps2_reg & PS2_DATA_MASK);
            u8 parity_error = (u8)((ps2_reg & PS2_PARITY_MASK) >> 8);

            // Resetear el biestable D de end_data escribiendo en Periférico 1, Registro 0
            write_to_user_peripheral(PERIPH_PS2, REG_PS2_DATA, 0);

            if (parity_error) {
                xil_printf("PS2 Parity Error! Byte: 0x%02X\n\r", scan_code);
            } else if (scan_code == 0xF0) {
                break_pending = 1;
            } else if (scan_code == 0xE0) {
                extended_pending = 1;
            } else if (break_pending) {
                break_pending = 0;
                extended_pending = 0;
            } else if (extended_pending) {
                extended_pending = 0;
            } else {
                // Mostrar código hexadecimal en los 2 dígitos derechos del 7 segmentos
                write_to_user_peripheral(PERIPH_0, REG_DIGIT_0, HEX_TO_7SEG[scan_code & 0x0F]);
                write_to_user_peripheral(PERIPH_0, REG_DIGIT_1, HEX_TO_7SEG[(scan_code >> 4) & 0x0F]);

                // Convertir a ASCII y enviar Hex + ASCII por UART
                char ascii = ps2_set2_to_ascii_char(scan_code);

                if (ascii == '\r') {
                    xil_printf("Hex: 0x%02X | ASCII: [ENTER]\n\r", scan_code);
                } else if (ascii == '\b') {
                    xil_printf("Hex: 0x%02X | ASCII: [BACKSPACE]\n\r", scan_code);
                } else if (ascii == ' ') {
                    xil_printf("Hex: 0x%02X | ASCII: [SPACE]\n\r", scan_code);
                } else if (ascii != 0) {
                    xil_printf("Hex: 0x%02X | ASCII: '%c' \n\r", scan_code, ascii);
                } else {
                    xil_printf("Hex: 0x%02X | ASCII: [Unsupported]\n\r", scan_code);
                }
            }
        }

        // =====================================================================
        // TAREA 2: VGA 3 OBJETOS -> SINCRONIZADA CON RE_VSYNC (60 Hz)
        // =====================================================================
        u32 vga_status = (u32)read_from_user_peripheral(PERIPH_VGA, REG_VGA_RE_VSYNC);

        if (vga_status & 0x01) {
            // Limpiar el biestable de re_vsync escribiendo en Registro 6 del Periférico 2
            write_to_user_peripheral(PERIPH_VGA, REG_VGA_RST_VSYNC, 0);

            // 1. Objeto 1: Posición horizontal controlada por SW[9:0]
            u32 switches = XGpio_DiscreteRead(&GpioInput_Switches, SWITCHES_CHANNEL) & 0x3FF;
            obj1_x = (switches > (SCREEN_W - 10)) ? (SCREEN_W - 10) : (int)switches;

            // 2. Botones: Incremento manual X/Y (BTNR / BTND) y pausa auto (BTNC)
            u32 buttons = (u32)read_from_user_peripheral(PERIPH_0, REG_BUTTONS) & 0x1F;
            u32 pressed = buttons & (~prev_buttons);
            prev_buttons = buttons;

            if (pressed & BTNC_MASK) {
                auto_move = !auto_move;
                xil_printf("Movimiento automatico VGA: %s\n\r", auto_move ? "ON" : "OFF");
            }
            if (pressed & BTNR_MASK) {
                obj2_x = (obj2_x + 15) % (SCREEN_W - OBJ2_SIZE);
            }
            if (pressed & BTND_MASK) {
                obj2_y = (obj2_y + 15) % (SCREEN_H - OBJ2_SIZE);
            }

            // 3. Objeto 2: Movimiento automático con rebote en bordes
            if (auto_move) {
                obj2_x += vx;
                obj2_y += vy;

                if (obj2_x <= 0) {
                    obj2_x = 0;
                    vx = -vx;
                } else if (obj2_x >= (SCREEN_W - OBJ2_SIZE)) {
                    obj2_x = SCREEN_W - OBJ2_SIZE;
                    vx = -vx;
                }

                if (obj2_y <= 0) {
                    obj2_y = 0;
                    vy = -vy;
                } else if (obj2_y >= (SCREEN_H - OBJ2_SIZE)) {
                    obj2_y = SCREEN_H - OBJ2_SIZE;
                    vy = -vy;
                }
            }

            // 4. Actualizar registros auxiliares de posición del Periférico 2
            write_to_user_peripheral(PERIPH_VGA, REG_OBJ1_HPOS, obj1_x);
            write_to_user_peripheral(PERIPH_VGA, REG_OBJ1_VPOS, 455);
            write_to_user_peripheral(PERIPH_VGA, REG_OBJ2_HPOS, obj2_x);
            write_to_user_peripheral(PERIPH_VGA, REG_OBJ2_VPOS, obj2_y);
            write_to_user_peripheral(PERIPH_VGA, REG_OBJ3_HPOS, 0);
            write_to_user_peripheral(PERIPH_VGA, REG_OBJ3_VPOS, 0);
        }
    }

    Xil_DCacheDisable();
    Xil_ICacheDisable();
    return 0;
}
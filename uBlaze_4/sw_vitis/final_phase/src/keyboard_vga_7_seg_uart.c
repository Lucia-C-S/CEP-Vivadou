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

// ============================================================================
// FINAL: PARABOLIC MATH & PS/2 PRE-LAUNCH CONFIGURATION
// ============================================================================

#define SCALE           1000
#define GRAVITY_SCALED  9800   // 9.8 * 1000
#define DT_SCALED       100    // Time step per frame update = 0.1 s (100 / 1000)

// Launch origin near bottom-left of screen (ground level above wall/bottom)
#define ORIGIN_X        20
#define ORIGIN_Y        (VGA_HEIGHT - OBJ2_SIZE - 5) // 467

// Lookup table for cos(theta)*1000 and sin(theta)*1000 from 0 to 90 deg (step 5 deg)
// Index = angle_deg / 5 (19 entries: 0, 5, 10, ..., 90)
static const s32 COS_TABLE[19] = {
    1000, 996, 985, 966, 940, 906, 866, 819, 766,
     707, 643, 574, 500, 423, 342, 259, 174,  87,   0
};

static const s32 SIN_TABLE[19] = {
       0,  87, 174, 259, 342, 423, 500, 574, 643,
     707, 766, 819, 866, 906, 940, 966, 985, 996, 1000
};

// Projectile states
#define PROJ_CONFIG     0
#define PROJ_FLYING     1

// ----------------------------------------------------------------------------
// A. PS/2 Keyboard Handler (inside the key-press block when !break_pending)
// Controls before launch (when proj_state == PROJ_CONFIG):
//   'a' / 'd' : Increase / Decrease initial velocity (v0)
//   'w' / 's' : Increase / Decrease angle_deg by 5 degrees
//   ' ' (Space) or '\n' (Enter): Launch bsall
//   'r'       : Reset projectile back to CONFIG at origin
// ----------------------------------------------------------------------------
void handle_projectile_keys(char ascii, u32 *state, s32 *vel, s32 *ang,
                            s32 *t_sc, u32 *obj2_x, u32 *obj2_y)
{
    if (*state == PROJ_CONFIG)
    {
        if (ascii == 'a') {
            if (*vel < 71) (*vel)++;
            xil_printf("Config -> v0: %d, angle: %d deg\r\n", *vel, *ang);
        }
        else if (ascii == 'd') {
            if (*vel > 5) (*vel)--;
            xil_printf("Config -> v0: %d, angle: %d deg\r\n", *vel, *ang);
        }
        else if (ascii == 'w') {
            if (*ang < 90) *ang += 5;
            xil_printf("Config -> v0: %d, angle: %d deg\r\n", *vel, *ang);
        }
        else if (ascii == 's') {
            if (*ang > 0) *ang -= 5;
            xil_printf("Config -> v0: %d, angle: %d deg\r\n", *vel, *ang);
        }
        else if (ascii == ' ' || ascii == '\n') {
            *t_sc  = 0;
            *state = PROJ_FLYING;
            xil_printf("v0=%d, angle=%d deg\r\n", *vel, *ang);
        }
    }

    // Allow reset at any time with 'r'
    if (ascii == 'r') {
        *state  = PROJ_CONFIG;
        *t_sc   = 0;
        *obj2_x = ORIGIN_X;
        *obj2_y = ORIGIN_Y;
        write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ2_HPOS, *obj2_x);
        write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ2_VPOS, *obj2_y);
        xil_printf("Ball reset to origin.\r\n");
    }
}

// ----------------------------------------------------------------------------
// B. Parabolic Trajectory Update (called on VSYNC rising edge when PROJ_FLYING)
// ----------------------------------------------------------------------------
void update_parabolic_step(u32 *state, s32 vel, s32 ang, s32 *t_sc,
                           u32 *obj2_x, u32 *obj2_y)
{
    *t_sc += DT_SCALED; // Advance time by 0.1s per frame (or every N frames)

    int idx = ang / 5;
    s32 cos_a = COS_TABLE[idx]; // scaled by 1000
    s32 sin_a = SIN_TABLE[idx]; // scaled by 1000

    // x(t) = v0 * cos(theta) * t
    // (vel * cos_a * t_sc) has scale 1000 * 1000 = 1,000,000
    s32 x_phys = (vel * cos_a * (*t_sc)) / (SCALE * SCALE);

    // y(t) = v0 * sin(theta) * t - 0.5 * g * t^2
    s32 term1  = (vel * sin_a * (*t_sc)) / (SCALE * SCALE);
    s32 t_sq   = ((*t_sc) * (*t_sc)) / SCALE; // t^2 * 1000
    s32 term2  = (GRAVITY_SCALED * t_sq) / (2 * SCALE * SCALE);
    s32 y_phys = term1 - term2;

    // Ground hit check (y_phys <= 0 after launch)
    if (y_phys <= 0 && *t_sc > DT_SCALED) {
        y_phys = 0;
        *state = PROJ_CONFIG; // Stop at ground (unless bouncing is enabled)
        xil_printf("WARNING: Ball touched the ground at x = %d\r\n", x_phys);
    }

    // Map physics coordinates to VGA pixel coordinates
    s32 vga_x = ORIGIN_X + x_phys;
    s32 vga_y = ORIGIN_Y - y_phys;

    // Clamp to screen bounds
    if (vga_x < 0) vga_x = 0;
    if (vga_x > MAX_OBJ2_X) vga_x = MAX_OBJ2_X;
    if (vga_y < 0) vga_y = 0;
    if (vga_y > MAX_OBJ2_Y) vga_y = MAX_OBJ2_Y;

    *obj2_x = (u32)vga_x;
    *obj2_y = (u32)vga_y;

    write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ2_HPOS, *obj2_x);
    write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ2_VPOS, *obj2_y);
}
// ----------------------------------------------------------------------------
// Improvement 1. Displays X on digits [7..4] and Y on digits [3..0] in decimal
// ----------------------------------------------------------------------------
void display_xy_7seg(u32 x, u32 y)
{
    // Extract decimal digits for X (0..9999)
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_4, HEX_TO_7SEG[x % 10]);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_5, HEX_TO_7SEG[(x / 10) % 10]);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_6, HEX_TO_7SEG[(x / 100) % 10]);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_7, HEX_TO_7SEG[(x / 1000) % 10]);

    // Extract decimal digits for Y (0..9999)
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_0, HEX_TO_7SEG[y % 10]);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_1, HEX_TO_7SEG[(y / 10) % 10]);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_2, HEX_TO_7SEG[(y / 100) % 10]);
    write_to_user_peripheral(USER_PERIPH_0, REG_DIGIT_3, HEX_TO_7SEG[(y / 1000) % 10]);
}

// ----------------------------------------------------------------------------
// Improvement 2. Ground Touch Warning & Bouncing on the Ground
// ----------------------------------------------------------------------------
// State variables for incremental physics with ground bounce
s32 pos_x_sc = ORIGIN_X * SCALE;
s32 pos_y_sc = ORIGIN_Y * SCALE;
s32 vx_sc    = 0;
s32 vy_sc    = 0;

// Call once at launch:
void launch_with_bounce(s32 vel, s32 ang)
{
    int idx  = ang / 5;
    pos_x_sc = ORIGIN_X * SCALE;
    pos_y_sc = ORIGIN_Y * SCALE;
    vx_sc    = vel * COS_TABLE[idx];       // pixels/s * 1000
    vy_sc    = -(vel * SIN_TABLE[idx]);    // negative because VGA Y goes up when decreasing
}

// Call every frame update (dt = 0.05s -> DT_STEP = 50):
void step_parabolic_bounce(u32 *state, u32 *obj2_x, u32 *obj2_y)
{
    const s32 DT_STEP = 50; // 0.05s

    // Update position: pos += v * dt
    pos_x_sc += (vx_sc * DT_STEP) / SCALE;
    pos_y_sc += (vy_sc * DT_STEP) / SCALE;

    // Gravity increases downward VGA velocity: vy += g * dt
    vy_sc += (GRAVITY_SCALED * DT_STEP) / SCALE;

    // Check ground collision (ORIGIN_Y is ground level)
    if (pos_y_sc >= ORIGIN_Y * SCALE) {
        pos_y_sc = ORIGIN_Y * SCALE;
        xil_printf("WARNING: Ball touched the ground at x = %d!\r\n", pos_x_sc / SCALE);

        // Bounce with 75% energy retention
        vy_sc = -(vy_sc * 75) / 100;

        // Stop bouncing if vertical speed is too small
        if (vy_sc > -2000) {
            vy_sc  = 0;
            vx_sc  = 0;
            *state = PROJ_CONFIG;
            xil_printf("Ball came to rest.\r\n");
        }
    }

    *obj2_x = (u32)(pos_x_sc / SCALE);
    *obj2_y = (u32)(pos_y_sc / SCALE);
}


// ----------------------------------------------------------------------------
// Improvement 3: allow Initial Speed > 71 & Out-of-Screen Handling
// ----------------------------------------------------------------------------
// Allow v0 up to 150 and handle out-of-screen trajectories cleanly
int check_out_of_bounds(s32 vga_x, s32 vga_y, u32 *state)
{
    if (vga_x > MAX_OBJ2_X) {
        xil_printf("Ball exited right edge of screen! Resetting.\r\n");
        *state = PROJ_CONFIG;
        return 1; // Out of bounds
    }
    if (vga_y < 0) {
        // Ball went above the top of the screen: keep simulating in physics,
        // but hide/clamp at y = 0 until gravity brings it back down!
        return 2; // Temporarily above top edge
    }
    return 0; // Inside screen
}
// ----------------------------------------------------------------------------
//Improvement 4: Automatic Wall Movement (Object 1) & Collision Detection
// ----------------------------------------------------------------------------
// Wall oscillation state
int wall_dir = 1;
const u32 WALL_SPEED = 3;

void update_moving_wall_and_collision(u32 *obj1_x, u32 obj2_x, u32 obj2_y, u32 *state)
{
    // 1. Move Object 1 (wall) horizontally back and forth
    if (wall_dir == 1) {
        if (*obj1_x + WALL_SPEED >= MAX_OBJ1_X) {
            *obj1_x  = MAX_OBJ1_X;
            wall_dir = -1;
        } else {
            *obj1_x += WALL_SPEED;
        }
    } else {
        if (*obj1_x <= WALL_SPEED) {
            *obj1_x  = 0;
            wall_dir = 1;
        } else {
            *obj1_x -= WALL_SPEED;
        }
    }
    write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ1_HPOS, *obj1_x);

    // 2. Axis-Aligned Bounding Box (AABB) Collision Detection
    // Object 1 box: X in [*obj1_x, *obj1_x + 10), Y in [455, 480)
    // Object 2 box: X in [obj2_x, obj2_x + 8),   Y in [obj2_y, obj2_y + 8)
    int overlap_x = (obj2_x < (*obj1_x + 10)) && ((obj2_x + 8) > *obj1_x);
    int overlap_y = (obj2_y < 480)            && ((obj2_y + 8) > 455);

    if (overlap_x && overlap_y) {
        xil_printf("Pong! Ball hit the moving racket at x = %d\r\n", *obj1_x);
        *state = PROJ_CONFIG; // Or invert vx_sc = -vx_sc to bounce off the wall!
    }
}
// ============================================================================
// FINAL: DUAL PREDICTIVE AI RACKETS (AUTONOMOUS PING PONG)
// ============================================================================

#define REG_OBJ3_HPOS       4
#define REG_OBJ3_VPOS       5

#define LEFT_RACKET_X       15
#define RIGHT_RACKET_X      615
#define RACKET_WIDTH        10
#define RACKET_HEIGHT       60
#define MAX_RACKET_Y        (VGA_HEIGHT - RACKET_HEIGHT) // 420
#define RACKET_AI_SPEED     4

// Predicts the exact Y coordinate where the ball will cross target_x,
// accounting for multiple top/bottom wall reflections.
u32 predict_ball_y(s32 bx, s32 by, s32 vx, s32 vy, s32 target_x)
{
    // If ball is moving away from target_x, return screen center as neutral stance
    if ((vx > 0 && target_x < bx) || (vx < 0 && target_x > bx) || vx == 0) {
        return (VGA_HEIGHT - RACKET_HEIGHT) / 2;
    }

    // Number of frames/steps until ball reaches target_x
    s32 dx = (target_x > bx) ? (target_x - bx) : (bx - target_x);
    s32 abs_vx = (vx > 0) ? vx : -vx;
    s32 steps = dx / abs_vx;

    // Unwrapped Y position without wall reflections
    s32 raw_y = by + (vy * steps);

    // Fold raw_y into [0, MAX_OBJ2_Y] using triangle-wave reflection
    s32 period = 2 * MAX_OBJ2_Y;
    s32 mod_y  = raw_y % period;
    if (mod_y < 0) mod_y += period;

    s32 predicted_ball_y = (mod_y <= MAX_OBJ2_Y) ? mod_y : (period - mod_y);

    // Aim center of racket (RACKET_HEIGHT / 2) at center of ball (OBJ2_SIZE / 2)
    s32 target_racket_y = predicted_ball_y + (OBJ2_SIZE / 2) - (RACKET_HEIGHT / 2);

    if (target_racket_y < 0) target_racket_y = 0;
    if (target_racket_y > MAX_RACKET_Y) target_racket_y = MAX_RACKET_Y;

    return (u32)target_racket_y;
}

// Smoothly moves a racket toward its predicted target_y
void move_racket_toward(u32 *racket_y, u32 target_y)
{
    if (*racket_y + RACKET_AI_SPEED < target_y) {
        *racket_y += RACKET_AI_SPEED;
    } else if (*racket_y > target_y + RACKET_AI_SPEED) {
        *racket_y -= RACKET_AI_SPEED;
    } else {
        *racket_y = target_y;
    }
}

// Call once per frame (on VSYNC rising edge) during Autonomous Rally Mode
void update_auto_rally(s32 *bx, s32 *by, s32 *vx, s32 *vy,
                       u32 *left_racket_y, u32 *right_racket_y)
{
    // 1. Advance ball position
    *bx += *vx;
    *by += *vy;

    // 2. Bounce off top and bottom screen edges
    if (*by <= 0) {
        *by = 0;
        *vy = -(*vy);
    } else if (*by >= MAX_OBJ2_Y) {
        *by = MAX_OBJ2_Y;
        *vy = -(*vy);
    }

    // 3. Predict impact Y for both rackets and move them smoothly
    u32 left_target  = predict_ball_y(*bx, *by, *vx, *vy, LEFT_RACKET_X + RACKET_WIDTH);
    u32 right_target = predict_ball_y(*bx, *by, *vx, *vy, RIGHT_RACKET_X - OBJ2_SIZE);

    move_racket_toward(left_racket_y,  left_target);
    move_racket_toward(right_racket_y, right_target);

    // 4. Check paddle collisions (Left & Right rackets)
    // Left Racket hit check
    if (*vx < 0 &&
        *bx <= (LEFT_RACKET_X + RACKET_WIDTH) &&
        (*bx + OBJ2_SIZE) >= LEFT_RACKET_X &&
        (*by + OBJ2_SIZE) >= (s32)(*left_racket_y) &&
        *by <= (s32)(*left_racket_y + RACKET_HEIGHT))
    {
        *bx = LEFT_RACKET_X + RACKET_WIDTH;
        *vx = -(*vx); // Bounce right
    }

    // Right Racket hit check
    if (*vx > 0 &&
        (*bx + OBJ2_SIZE) >= RIGHT_RACKET_X &&
        *bx <= (RIGHT_RACKET_X + RACKET_WIDTH) &&
        (*by + OBJ2_SIZE) >= (s32)(*right_racket_y) &&
        *by <= (s32)(*right_racket_y + RACKET_HEIGHT))
    {
        *bx = RIGHT_RACKET_X - OBJ2_SIZE;
        *vx = -(*vx); // Bounce left
    }

    // Safety fallback: if a miss ever occurs at screen edges, bounce so rally never stops
    if (*bx <= 0) {
        *bx = 0;
        *vx = -(*vx);
    } else if (*bx >= MAX_OBJ2_X) {
        *bx = MAX_OBJ2_X;
        *vx = -(*vx);
    }

    // 5. Write updated positions to VGA hardware registers
    write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ1_VPOS, *left_racket_y);
    write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ3_VPOS, *right_racket_y);
    write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ2_HPOS, (u32)(*bx));
    write_to_user_peripheral(USER_PERIPH_VGA, REG_OBJ2_VPOS, (u32)(*by));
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


    //FINAL -phase 3 Parabolic & improvements state variables
    u32 proj_state        = PROJ_CONFIG;
    s32 v0                = 50;          // Initial speed (can go up to 150)
    s32 angle_deg         = 45;          // Firing angle in degrees (0..90)
    s32 pos_x_sc          = ORIGIN_X * SCALE;
    s32 pos_y_sc          = ORIGIN_Y * SCALE;
    s32 vx_sc             = 0;
    s32 vy_sc             = 0;
    u8  auto_wall_enable  = 1;           // Toggleable automatic wall movement
    u32 wall_frame_cnt    = 0;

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
/*
 * Experiment 1: Bicolor LED Matrix Control - ATmega32
 * Written for AVR-GCC (AVR Studio / Atmel Studio / avr-gcc + avrdude),
 * common-anode wiring.
 *
 * Wiring assumed (see Section 4 of the report - CHANGE if yours differs):
 *   PORTA (PA0-PA7) -> Row1-Row8 (rows: HIGH = row selected)
 *   PORTC (PC0-PC7) -> R1-R8 (red columns: LOW = that LED ON)
 *   PORTD (PD0-PD7) -> G1-G8 (green columns: LOW = that LED ON)
 */

#define F_CPU 1000000UL // default ATmega32 fuse setting = 1 MHz internal RC clock
#include <avr/io.h>
#include <util/delay.h>

/* ------------------------------------------------------------------------
 * 1) SYMBOL DEFINITION -- <<< CHANGE ME to your assigned symbol >>>
 * ------------------------------------------------------------------------
 * One byte per row (row 0 = top row ... row 7 = bottom row).
 * Bit = 1 means "this LED should be ON".
 * Bit7 (MSB) = column 1 (leftmost) ... Bit0 (LSB) = column 8 (rightmost).
 *
 * Example below draws the letter 'A':
 *   Row0: 0 0 0 0 1 0 0 0 -> 0x18
 *   Row1: 0 0 0 1 1 0 0 0 -> 0x3C
 *   Row2: 0 1 1 0 1 0 1 0 -> 0x66
 *   Row3: 0 1 1 0 1 1 1 0 -> 0x66
 *   Row4: 0 1 1 1 1 1 1 0 -> 0x7E
 *   Row5: 0 1 1 0 0 1 1 0 -> 0x66
 *   Row6: 0 1 1 0 0 1 1 0 -> 0x66
 *   Row7: 0 0 0 0 0 0 0 0 -> 0x00
 */
uint8_t symbol[8] = {
    0x18,
    0x3C,
    0x66,
    0x66,
    0x7E,
    0x66,
    0x66,
    0x00};

/* ------------------------------------------------------------------------
 * 2) COLOR SELECTION -- <<< CHANGE ME to your assigned color >>>
 * ------------------------------------------------------------------------
 * 1 = use RED port (PORTC), 0 = use GREEN port (PORTD)
 */
#define USE_RED 0

/* ------------------------------------------------------------------------
 * 3) PART SELECTION -- <<< CHANGE ME to whichever part you are demoing >>>
 * ------------------------------------------------------------------------
 * 1 = Static Display
 * 2 = Flash the Symbol
 * 3 = Rotate the Symbol (horizontal or vertical, see ROTATE_AXIS below)
 */
#define PART 3

/* ------------------------------------------------------------------------
 * 4) ROTATION SETTINGS -- only used when PART == 3
 * ------------------------------------------------------------------------
 * ROTATE_AXIS chooses WHICH WAY the symbol slides:
 *   0 = HORIZONTAL rotation -> symbol slides sideways (left/right),
 *       each row's bits are rotated within that row.
 *   1 = VERTICAL rotation   -> symbol slides up/down,
 *       whole rows swap places with each other.
 *
 * <<< CHANGE ME to your assigned rotation axis >>>
 */
#define ROTATE_AXIS 0

/* Used only when ROTATE_AXIS == 0 (horizontal):
 *   1 = RIGHT rotation, 0 = LEFT rotation
 * <<< CHANGE ME to your assigned horizontal direction >>>
 */
#define ROTATE_RIGHT 1

/* Used only when ROTATE_AXIS == 1 (vertical):
 *   1 = DOWN rotation, 0 = UP rotation
 * <<< CHANGE ME to your assigned vertical direction >>>
 */
#define ROTATE_DOWN 1

/* Initializes the three ports used to drive the matrix. */
void ports_init(void)
{
    // PORTC pins double as JTAG pins on the ATmega32.
    // Writing 1 to JTD twice in a row (within 4 clock cycles) disables
    // JTAG so we can freely use all 8 pins of PORTC as normal I/O.
    MCUCSR = (1 << JTD);
    MCUCSR = (1 << JTD);

    DDRA = 0xFF; // PORTA = rows -> all pins output
    DDRC = 0xFF; // PORTC = red columns -> all pins output
    DDRD = 0xFF; // PORTD = green columns -> all pins output

    PORTA = 0x00; // all rows OFF initially (no +5V anywhere yet)
    PORTC = 0xFF; // red columns OFF (active-LOW, so HIGH = off)
    PORTD = 0xFF; // green columns OFF (active-LOW, so HIGH = off)
}

/* Scans through all 8 rows ONCE, lighting up "pattern[]" using whichever
 * color is selected by USE_RED. Call this repeatedly (in a loop) to make
 * the whole symbol appear steady to the human eye. */
void display_once(uint8_t pattern[8])
{
    uint8_t row;
    for (row = 0; row < 8; row++)
    {
        PORTA = 0x00; // turn OFF the previous row first
                      // (prevents "ghosting"/smearing between rows)
        if (USE_RED)
        {
            PORTC = ~pattern[row]; // active-LOW columns: invert the bit pattern
            PORTD = 0xFF;          // make sure green stays off
        }
        else
        {
            PORTD = ~pattern[row];
            PORTC = 0xFF; // make sure red stays off
        }

        PORTA = (1 << row); // turn ON this row (+5V) - lights the LEDs
                            // whose column pins are currently LOW

        _delay_ms(2); // <<< TUNE ME: try 1-3 ms per row.
                      // Too long -> visible flicker/scanning.
                      // Too short -> symbol looks dim.
    }
}

/* Turns every LED off (used for the "flash" part). */
void display_blank(void)
{
    PORTA = 0x00;
    PORTC = 0xFF;
    PORTD = 0xFF;
}

int main(void)
{
    ports_init();

#if PART == 1
    /* ---- Part 1: Static Display ---- */
    while (1)
    {
        display_once(symbol); // keep re-scanning the same symbol forever
    }

#elif PART == 2
    /* ---- Part 2: Flash the Symbol ---- */
    while (1)
    {
        // ---- Show the symbol for about 500 ms ----
        // display_once() takes about 8*2 ms = 16 ms per call (8 rows * 2 ms delay),
        // so ~30 calls gives roughly 500 ms of steady display. Adjust the
        // count if you changed the per-row delay above.
        for (uint16_t i = 0; i < 30; i++)
        {
            display_once(symbol);
        }

        // ---- Blank the matrix for about 500 ms ----
        display_blank();
        _delay_ms(500); // <<< TUNE ME: on/off duration for the flash
    }

#elif PART == 3
    /* ---- Part 3: Rotate the Symbol (Horizontal or Vertical) ---- */
    // Working copy of the symbol - we will rotate THIS copy, not the
    // original, so we don't lose the original pattern.
    uint8_t buf[8];
    for (uint8_t i = 0; i < 8; i++)
    {
        buf[i] = symbol[i];
    }

    while (1)
    {
        // ---- Show the current (possibly rotated) pattern for a short time ----
        for (uint16_t i = 0; i < 12; i++) // ~12*16 ms = ~190 ms per position
        {
            display_once(buf);
        }

#if ROTATE_AXIS == 0
        /* --------------------------------------------------------------
         * HORIZONTAL rotation: rotate the BITS within each row so the
         * pattern slides left or right and wraps around.
         * <<< This block implements LEFT/RIGHT rotation. >>>
         * Direction is controlled by ROTATE_RIGHT above.
         * -------------------------------------------------------------- */
        for (uint8_t r = 0; r < 8; r++)
        {
#if ROTATE_RIGHT
            uint8_t lsb = buf[r] & 0x01;         // save the bit that falls off the right
            buf[r] = (buf[r] >> 1) | (lsb << 7); // shift right, wrap saved bit to the left
#else
            uint8_t msb = (buf[r] & 0x80) ? 1 : 0; // save the bit that falls off the left
            buf[r] = (buf[r] << 1) | msb;          // shift left, wrap saved bit to the right
#endif
        }

#elif ROTATE_AXIS == 1
        /* --------------------------------------------------------------
         * VERTICAL rotation: rotate the ROWS themselves (whole bytes)
         * so the pattern slides up or down and wraps around.
         * <<< This block implements UP/DOWN rotation. >>>
         * Direction is controlled by ROTATE_DOWN above.
         *
         * Note: unlike horizontal rotation (which shifts bits inside
         * one row), vertical rotation shifts entire rows' positions in
         * the buf[8] array - row 0 becomes row 1, row 1 becomes row 2,
         * etc. (or the reverse for UP), with the edge row wrapping
         * around to the opposite side.
         * -------------------------------------------------------------- */
#if ROTATE_DOWN
        {
            uint8_t last_row = buf[7];      // save the row that falls off the bottom
            for (uint8_t r = 7; r > 0; r--) // shift every row DOWN by one position
            {
                buf[r] = buf[r - 1];
            }
            buf[0] = last_row; // wrap saved bottom row back to the top
        }
#else
        {
            uint8_t first_row = buf[0];     // save the row that falls off the top
            for (uint8_t r = 0; r < 7; r++) // shift every row UP by one position
            {
                buf[r] = buf[r + 1];
            }
            buf[7] = first_row; // wrap saved top row back to the bottom
        }
#endif
#endif
    }
#endif
}
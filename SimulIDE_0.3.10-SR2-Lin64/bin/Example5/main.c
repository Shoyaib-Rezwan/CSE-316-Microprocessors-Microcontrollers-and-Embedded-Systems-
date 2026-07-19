#include <avr/io.h>
int main()
{
    DDRA = 0x00;
    DDRB = DDRC = 0xFF;
    unsigned char upper = 0, lower = 0;
    while (1)
    {
        upper = PINA & 0xF0;
        upper = upper >> 4;
        lower = PINA & 0x0F;
        PORTB = upper;
        PORTC = lower << 4;
    }
    return 0;
}
#include <avr/io.h>
int main()
{
    DDRC = 0x00;
    DDRB = 0xFF;
    DDRD = 0xFF;
    while (1)
    {
        if (PINC < 100)
        {
            PORTB = PINC;
            PORTD=0;
        }
        else
        {
            PORTD = PINC;
            PORTB=0;
        }
    }
    return 0;
}
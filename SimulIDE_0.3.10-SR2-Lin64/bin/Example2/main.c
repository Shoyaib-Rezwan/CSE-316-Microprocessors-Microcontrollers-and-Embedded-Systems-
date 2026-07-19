#include <avr/io.h>
int main(void)
{
    DDRB = 0x00;
    DDRA = 0xFF;
    while (1)
    {
        PORTA = PINB;
    }
    return 0;
}
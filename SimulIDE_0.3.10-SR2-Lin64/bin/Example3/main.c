#define F_CPU 16000000
#include <avr/io.h>
#include <util/delay.h>
int main()
{
    DDRA = 0x00;
    DDRB = 0xFF;
    PORTB=0;
    while (1)
    {
        if (PINA == 1)
        {
            PORTB++;
            _delay_ms(1000);
        }
    }
    return 0;
}
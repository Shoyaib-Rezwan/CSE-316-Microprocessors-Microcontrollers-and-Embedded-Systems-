#define F_CPU 16000000UL
#include <avr/io.h>
#include <util/delay.h>

int main(void)
{
    DDRA = 0b11111111;
    PORTA = 0b00000001; // set initial state immediately

    while (1)
    {
        _delay_ms(1000);
        if(PORTA==1<<7)
        {
            PORTA=1;
        }
        else
            PORTA=PORTA<<1;
    }
}
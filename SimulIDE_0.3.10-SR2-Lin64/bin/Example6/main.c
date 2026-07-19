#include <avr/io.h>
#include <avr/interrupt.h>
ISR(INT1_vect)
{
    PORTB = ~PORTB;
}
int main(void)
{
    DDRB = 0xFF;
    PORTB= 0b11001100;
    MCUCR = MCUCR & !(1 << ISC11) | (1 << ISC10);
    GICR = GICR | (1 << INT1);
    sei();
    while (1)
        ;
}
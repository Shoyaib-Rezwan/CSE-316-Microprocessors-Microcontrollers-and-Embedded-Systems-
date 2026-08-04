MCU = atmega32
F_CPU = 1000000UL
PROGRAMMER = usbasp
PORT = usb

CC = avr-gcc
OBJCOPY = avr-objcopy
CFLAGS = -mmcu=$(MCU) -DF_CPU=$(F_CPU) -Os -Wall

all: main.hex

main.elf: main.c
	$(CC) $(CFLAGS) -o main.elf main.c

main.hex: main.elf
	$(OBJCOPY) -O ihex -R .eeprom main.elf main.hex

flash: main.hex
	avrdude -c $(PROGRAMMER) -p $(MCU) -P $(PORT) -U flash:w:main.hex:i

clean:
	rm -f main.elf main.hex
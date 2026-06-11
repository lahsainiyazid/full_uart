MCU=atmega328p
F_CPU=16000000UL
PORT=/dev/ttyUSB0
BAUD=115200

TARGET=main
SRC=main.c

all:
	avr-gcc -mmcu=$(MCU) -Os -DF_CPU=$(F_CPU) \
	-o $(TARGET).elf $(SRC)
	avr-objcopy -O ihex -R .eeprom \
	$(TARGET).elf $(TARGET).hex

upload: all
	sudo avrdude -c arduino -p m328p -P $(PORT) \
	-b $(BAUD) -U flash:w:$(TARGET).hex:i

clean:
	rm -f *.elf *.hex

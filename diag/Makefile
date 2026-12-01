CROSS_COMPILE ?= aarch64-linux-gnu-
CC = $(CROSS_COMPILE)gcc
LD = $(CROSS_COMPILE)ld
OBJCOPY = $(CROSS_COMPILE)objcopy
CFLAGS = -std=c11 -Wall -Wextra -Werror -ffreestanding -fno-builtin -fno-stack-protector -fno-pie -fno-pic -fno-asynchronous-unwind-tables -fno-unwind-tables -mgeneral-regs-only -O2
.PHONY: all clean code472
all:
	@test -n "$(LOAD_ADDR)" -a -n "$(UART_BASE)" || { echo "Set verified LOAD_ADDR and UART_BASE explicitly"; exit 1; }
	mkdir -p build
	$(CC) -c start.S -o build/start.o
	$(CC) $(CFLAGS) -DDIAG_UART_BASE=$(UART_BASE) -c diag.c -o build/diag.o
	$(LD) --defsym=LOAD_ADDR=$(LOAD_ADDR) -T link.ld build/start.o build/diag.o -o build/diag.elf
	$(OBJCOPY) -O binary build/diag.elf build/diag.bin
code472:
	mkdir -p build
	$(CC) -c code472.S -o build/code472.o
	$(LD) -Ttext=0 --entry=_start build/code472.o -o build/code472.elf
	$(OBJCOPY) -O binary -j .text build/code472.elf build/code472.bin
clean:
	rm -rf build

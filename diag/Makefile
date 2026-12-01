CLANG ?= clang
LD_LLD ?= ld.lld
OBJCOPY ?= llvm-objcopy
CFLAGS = --target=aarch64-none-elf -std=c11 -Wall -Wextra -Werror -ffreestanding -fno-builtin -fno-stack-protector -mgeneral-regs-only -O2
.PHONY: all clean
all:
	@test -n "$(LOAD_ADDR)" -a -n "$(UART_BASE)" || { echo "Set verified LOAD_ADDR and UART_BASE explicitly"; exit 1; }
	mkdir -p build
	$(CLANG) --target=aarch64-none-elf -c start.S -o build/start.o
	$(CLANG) $(CFLAGS) -DDIAG_UART_BASE=$(UART_BASE) -c diag.c -o build/diag.o
	$(LD_LLD) --defsym=LOAD_ADDR=$(LOAD_ADDR) -T link.ld build/start.o build/diag.o -o build/diag.elf
	$(OBJCOPY) -O binary build/diag.elf build/diag.bin
clean:
	rm -rf build

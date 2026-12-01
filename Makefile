CROSS_COMPILE ?= aarch64-linux-gnu-
CC = $(CROSS_COMPILE)gcc
HOSTCC ?= cc
CFLAGS = -std=c11 -Wall -Wextra -Werror -ffreestanding -fno-builtin -O2 -Iinclude
.PHONY: all clean test
all: build/dsi_probe.o build/dsi2_core.o
build/%.o: src/%.c include/rk3588_display.h include/dsi2_core.h
	mkdir -p build
	$(CC) $(CFLAGS) -c $< -o $@
test: build/test_dsi2
	./build/test_dsi2
build/test_dsi2: src/dsi2_core.c tests/test_dsi2.c include/rk3588_display.h include/dsi2_core.h
	mkdir -p build
	$(HOSTCC) -std=c11 -Wall -Wextra -Werror -Iinclude src/dsi2_core.c tests/test_dsi2.c -o $@
clean:
	rm -rf build

CROSS_COMPILE ?= aarch64-linux-gnu-
CC = $(CROSS_COMPILE)gcc
CFLAGS = -std=c11 -Wall -Wextra -Werror -ffreestanding -fno-builtin -O2 -Iinclude
.PHONY: all clean
all: build/dsi_probe.o
build/dsi_probe.o: src/dsi_probe.c include/rk3588_display.h
	mkdir -p build
	$(CC) $(CFLAGS) -c $< -o $@
clean:
	rm -rf build

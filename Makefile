# Makefile for torrentcheck
# Compatible with x86-64, ARM64, and other architectures

CC = gcc
CFLAGS = -O -D_FILE_OFFSET_BITS=64 -Wall -Wextra
SOURCES = torrentcheck.c sha1.c
TARGET = torrentcheck

# Detect architecture and set appropriate flags
ARCH := $(shell uname -m)

ifeq ($(ARCH),aarch64)
    # ARM64 specific flags
    CFLAGS += -march=armv8-a
else ifeq ($(ARCH),arm64)
    # ARM64 on macOS
    CFLAGS += -march=armv8-a
else ifeq ($(ARCH),x86_64)
    # x86-64 specific flags
    CFLAGS += -march=x86-64
endif

# Default target
all: $(TARGET)

$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) $(SOURCES) -o $(TARGET)

clean:
	rm -f $(TARGET)

install: $(TARGET)
	install -m 755 $(TARGET) /usr/local/bin/

uninstall:
	rm -f /usr/local/bin/$(TARGET)

test: $(TARGET)
	./$(TARGET)

.PHONY: all clean install uninstall test

# Architecture-specific compilation targets
arm64:
	$(MAKE) ARCH=aarch64 CFLAGS="$(CFLAGS) -march=armv8-a"

x86_64:
	$(MAKE) ARCH=x86_64 CFLAGS="$(CFLAGS) -march=x86-64"

# Cross-compilation for ARM64 (if cross-compiler is available)
cross-arm64:
	$(MAKE) CC=aarch64-linux-gnu-gcc CFLAGS="$(CFLAGS) -march=armv8-a"

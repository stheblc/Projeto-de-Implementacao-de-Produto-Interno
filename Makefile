CC            := gcc
CFLAGS_COMMON := -Wall -Wextra -std=c11

CFLAGS_BASE := $(CFLAGS_COMMON) -O0 -g0
CFLAGS_O2   := $(CFLAGS_COMMON) -O2
CFLAGS_O3   := $(CFLAGS_COMMON) -O3
CFLAGS_FAST := $(CFLAGS_COMMON) -O3 -march=native -ffast-math -funroll-loops

SRC_DIR := src

SRC_MATRIX  := $(SRC_DIR)/matrix.c
HDR_MATRIX  := $(SRC_DIR)/matrix.h
SRC_MATMUL  := $(SRC_DIR)/matmul.c
SRC_CSV2BIN := $(SRC_DIR)/csv2bin.c
SRC_BIN2CSV := $(SRC_DIR)/bin2csv.c

BINS := csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast

.PHONY: all clean help

all: $(BINS)

csv2bin: $(SRC_CSV2BIN) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_O2) -o $@ $(SRC_CSV2BIN) $(SRC_MATRIX)

bin2csv: $(SRC_BIN2CSV) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_O2) -o $@ $(SRC_BIN2CSV) $(SRC_MATRIX)

matmul_base: $(SRC_MATMUL) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_BASE) -o $@ $(SRC_MATMUL) $(SRC_MATRIX)

matmul_o2: $(SRC_MATMUL) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_O2) -o $@ $(SRC_MATMUL) $(SRC_MATRIX)

matmul_o3: $(SRC_MATMUL) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_O3) -o $@ $(SRC_MATMUL) $(SRC_MATRIX)

matmul_fast: $(SRC_MATMUL) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_FAST) -o $@ $(SRC_MATMUL) $(SRC_MATRIX)

clean:
	$(RM) $(BINS)

help:
	@echo "Alvos: csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast all clean"

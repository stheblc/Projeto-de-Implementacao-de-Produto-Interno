
CC      := gcc
CFLAGS_COMMON := -Wall -Wextra -std=c11

CFLAGS_BASE := $(CFLAGS_COMMON) -O0 -g0
CFLAGS_O2   := $(CFLAGS_COMMON) -O2
CFLAGS_O3   := $(CFLAGS_COMMON) -O3
CFLAGS_FAST := $(CFLAGS_COMMON) -O3 -march=native -ffast-math -funroll-loops

SRC_DIR := src
BIN_DIR := bin
SRC_MATMUL  := $(SRC_DIR)/matmul.c
SRC_CSV2BIN := $(SRC_DIR)/csv2bin.c
SRC_BIN2CSV := $(SRC_DIR)/bin2csv.c

.PHONY: all clean csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast help

all: csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast

csv2bin:
	@echo "TODO: compilar csv2bin - src/csv2bin.c ainda nao implementado"
	@# $(CC) $(CFLAGS_O2) -o csv2bin $(SRC_CSV2BIN)

bin2csv:
	@echo "TODO: compilar bin2csv - src/bin2csv.c ainda nao implementado"
	@# $(CC) $(CFLAGS_O2) -o bin2csv $(SRC_BIN2CSV)

matmul_base:
	@echo "TODO: compilar matmul_base com flags -O0 -g0"
	@# $(CC) $(CFLAGS_BASE) -o matmul_base $(SRC_MATMUL)

matmul_o2:
	@echo "TODO: compilar matmul_o2 com flags -O2"
	@# $(CC) $(CFLAGS_O2) -o matmul_o2 $(SRC_MATMUL)

matmul_o3:
	@echo "TODO: compilar matmul_o3 com flags -O3"
	@# $(CC) $(CFLAGS_O3) -o matmul_o3 $(SRC_MATMUL)

matmul_fast:
	@echo "TODO: compilar matmul_fast com flags -O3 -march=native -ffast-math -funroll-loops"
	@# $(CC) $(CFLAGS_FAST) -o matmul_fast $(SRC_MATMUL)

clean:
	$(RM) csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast

help:
	@echo "Alvos: csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast all clean"

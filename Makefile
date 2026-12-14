CC            := gcc
MPICC         := mpicc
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

SRC_CACHE   := $(SRC_DIR)/matmul_cache.c
SRC_OMP     := $(SRC_DIR)/matmul_omp.c
SRC_MPI     := $(SRC_DIR)/matmul_mpi.c
HDR_KERNEL  := $(SRC_DIR)/kernel.h

# ---------------------------------------------------------------------------
# Descoberta da cache em tempo de compilação (Variação 1).
#
# consulta o tamanho da cache L2 e deriva o lado do tile BLOCK de modo que os
# três tiles (painéis de A/B e tile de C) caibam na L2 com margem de ~50%:
#     3 * BLOCK^2 * 4 bytes <= L2/2  =>  BLOCK = floor(sqrt(L2/24))
# arredondado para múltiplo de 8 (alinhamento/SIMD) e limitado a [16, 512].
# ---------------------------------------------------------------------------
L2_CACHE_BYTES := $(shell getconf LEVEL2_CACHE_SIZE 2>/dev/null || echo 1310720)
BLOCK          := $(shell awk -v c="$(L2_CACHE_BYTES)" '\
    BEGIN { b = int(sqrt(c / 24)); b -= b % 8; if (b < 16) b = 16; if (b > 512) b = 512; print b }')

CFLAGS_CACHE := $(CFLAGS_COMMON) -O3 -march=native \
                -DBLOCK=$(BLOCK) -DL2_CACHE_BYTES=$(L2_CACHE_BYTES)
CFLAGS_OMP   := $(CFLAGS_COMMON) -O3 -march=native -fopenmp -DBLOCK=$(BLOCK)
CFLAGS_MPI   := $(CFLAGS_COMMON) -O3 -march=native -DBLOCK=$(BLOCK)

BINS := csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast \
        matmul_cache matmul_omp matmul_mpi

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

matmul_cache: $(SRC_CACHE) $(HDR_KERNEL) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_CACHE) -o $@ $(SRC_CACHE) $(SRC_MATRIX)

matmul_omp: $(SRC_OMP) $(HDR_KERNEL) $(SRC_MATRIX) $(HDR_MATRIX)
	$(CC) $(CFLAGS_OMP) -o $@ $(SRC_OMP) $(SRC_MATRIX)

matmul_mpi: $(SRC_MPI) $(HDR_KERNEL) $(SRC_MATRIX) $(HDR_MATRIX)
	$(MPICC) $(CFLAGS_MPI) -o $@ $(SRC_MPI) $(SRC_MATRIX)

clean:
	$(RM) $(BINS)

help:
	@echo "Alvos: csv2bin bin2csv matmul_base matmul_o2 matmul_o3 matmul_fast"
	@echo "       matmul_cache matmul_omp matmul_mpi all clean"
	@echo ""
	@echo "Cache detectada em tempo de compilação:"
	@echo "  L2_CACHE_BYTES = $(L2_CACHE_BYTES)"
	@echo "  BLOCK          = $(BLOCK)"

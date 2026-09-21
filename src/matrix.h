
#ifndef MATRIX_H
#define MATRIX_H

#include <stdint.h>
#include <stdio.h>

#define MATRIX_ALIGN 64

typedef struct {
    uint64_t rows;  
    uint64_t cols;  
    float   *data;   
} matrix_t;

float *matrix_alloc_aligned(uint64_t rows, uint64_t cols);
void matrix_free(matrix_t *m);
int matrix_load_bin(const char *path, matrix_t *m);
int matrix_store_bin(const char *path, const matrix_t *m);

#endif
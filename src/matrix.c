
#define _POSIX_C_SOURCE 200112L 

#include "matrix.h"
#include <stdlib.h>
#include <string.h>

#if defined(_WIN32)
#  include <malloc.h>
#endif

float *matrix_alloc_aligned(uint64_t rows, uint64_t cols)
{
    if (rows == 0 || cols == 0)
        return NULL;
    if (rows > SIZE_MAX / cols)
        return NULL;
    size_t count = (size_t)rows * (size_t)cols;
    if (count > SIZE_MAX / sizeof(float))
        return NULL;
    size_t bytes = count * sizeof(float);

#if defined(_WIN32)
    return (float *)_aligned_malloc(bytes, MATRIX_ALIGN);
#else
    void *p = NULL;
    if (posix_memalign(&p, MATRIX_ALIGN, bytes) != 0)
        return NULL;
    return (float *)p;
#endif
} /*
 int OVERRIDE matrix_alloc(matrix_t *m, uint64_t rows, uint64_t cols) {
    if (m == NULL)
        return -1;
    m->data = matrix_alloc_aligned(rows, cols);
    if (m->data == NULL) {
        m->rows = 0;
        m->cols = 0;
        return -1;
    }
    m->rows = rows;
    m->cols = cols;
    return 0;
} */
void matrix_free(matrix_t *m)
{
    if (m == NULL)
        return;
    if (m->data != NULL) {
#if defined(_WIN32)
        _aligned_free(m->data);
#else
        free(m->data);
#endif
    }
    m->data = NULL;
    m->rows = 0;
    m->cols = 0;
}

int matrix_load_bin(const char *path, matrix_t *m)
{
    FILE *fp = fopen(path, "rb");
    if (fp == NULL) {
        fprintf(stderr, "matrix_load_bin: não foi possível abrir '%s'\n", path);
        return -1;
    }

    uint64_t header[2];
    if (fread(header, sizeof(uint64_t), 2, fp) != 2) {
        fprintf(stderr, "matrix_load_bin: cabeçalho inválido em '%s'\n", path);
        fclose(fp);
        return -1;
    }

    m->rows = header[0];
    m->cols = header[1];
    m->data = matrix_alloc_aligned(m->rows, m->cols);
    if (m->data == NULL) {
        fprintf(stderr, "matrix_load_bin: falha de alocação (%llu x %llu)\n",
                (unsigned long long)m->rows, (unsigned long long)m->cols);
        fclose(fp);
        return -1;
    }

    size_t total = (size_t)m->rows * (size_t)m->cols;
    if (fread(m->data, sizeof(float), total, fp) != total) {
        fprintf(stderr, "matrix_load_bin: payload incompleto em '%s'\n", path);
        matrix_free(m);
        fclose(fp);
        return -1;
    }

    fclose(fp);
    return 0;
}

int matrix_store_bin(const char *path, const matrix_t *m)
{
    FILE *fp = fopen(path, "wb");
    if (fp == NULL) {
        fprintf(stderr, "matrix_store_bin: não foi possível criar '%s'\n", path);
        return -1;
    }

    uint64_t header[2] = { m->rows, m->cols };
    if (fwrite(header, sizeof(uint64_t), 2, fp) != 2) {
        fprintf(stderr, "matrix_store_bin: falha ao escrever cabeçalho em '%s'\n", path);
        fclose(fp);
        return -1;
    }
    size_t total = (size_t)m->rows * (size_t)m->cols;
    if (fwrite(m->data, sizeof(float), total, fp) != total) {
        fprintf(stderr, "matrix_store_bin: falha ao escrever payload em '%s'\n", path);
        fclose(fp);
        return -1;
    }

    fclose(fp);
    return 0;
}

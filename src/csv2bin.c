
#define _POSIX_C_SOURCE 199309L

#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <time.h>

#include "matrix.h"

static inline double obter_tempo_segundos(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
}

static char *read_entire_file(const char *path, size_t *out_size)
{
    FILE *fp = fopen(path, "rb");
    if (fp == NULL)
        return NULL;

    if (fseek(fp, 0, SEEK_END) != 0) {
        fclose(fp);
        return NULL;
    }
    long size = ftell(fp);
    if (size < 0 || fseek(fp, 0, SEEK_SET) != 0) {
        fclose(fp);
        return NULL;
    }

    char *buf = (char *)malloc((size_t)size + 1);
    if (buf == NULL) {
        fclose(fp);
        return NULL;
    }
    if (fread(buf, 1, (size_t)size, fp) != (size_t)size) {
        free(buf);
        fclose(fp);
        return NULL;
    }
    buf[size] = '\0';
    fclose(fp);
    *out_size = (size_t)size;
    return buf;
}

int main(int argc, char *argv[])
{
    if (argc != 3) {
        fprintf(stderr, "Uso: %s <entrada.csv> <saida.bin>\n", argv[0]);
        return 1;
    }

    double t_leitura_inicio = obter_tempo_segundos();

    size_t csv_size = 0;
    char *buf = read_entire_file(argv[1], &csv_size);
    if (buf == NULL) {
        fprintf(stderr, "csv2bin: não foi possível ler '%s'\n", argv[1]);
        return 1;
    }

    char *p = buf;
    char *end = NULL;

    errno = 0;
    unsigned long long m = strtoull(p, &end, 10);
    if (errno != 0 || end == p || *end != ',' || m == 0) {
        fprintf(stderr, "csv2bin: cabeçalho CSV inválido (esperado 'M,N')\n");
        free(buf);
        return 1;
    }
    p = end + 1;
    errno = 0;
    unsigned long long n = strtoull(p, &end, 10);
    if (errno != 0 || end == p || (*end != '\n' && *end != '\r') || n == 0) {
        fprintf(stderr, "csv2bin: cabeçalho CSV inválido (esperado 'M,N')\n");
        free(buf);
        return 1;
    }
    while (*end == '\r' || *end == '\n')
        end++;
    p = end;

    matrix_t mat;
    mat.rows = (uint64_t)m;
    mat.cols = (uint64_t)n;
    mat.data = matrix_alloc_aligned(mat.rows, mat.cols);
    if (mat.data == NULL) {
        fprintf(stderr, "csv2bin: falha de alocação (%llu x %llu)\n", m, n);
        free(buf);
        return 1;
    }

    size_t total = (size_t)m * (size_t)n;
    for (size_t i = 0; i < total; i++) {
        errno = 0;
        float v = strtof(p, &end);
        if (end == p) {
            fprintf(stderr, "csv2bin: valor inválido na posição %zu\n", i);
            matrix_free(&mat);
            free(buf);
            return 1;
        }
        mat.data[i] = v;
        p = end;
        if (i + 1 < total) {
            if (*p == ',')
                p++;                      
            else if (*p == '\r')
                p++;                       
            else if (*p == '\n')
                p++;                      
            else {
                fprintf(stderr, "csv2bin: separador inesperado na posição %zu\n", i);
                matrix_free(&mat);
                free(buf);
                return 1;
            }
        }
    }
    free(buf);

    double t_leitura_fim = obter_tempo_segundos();

    if (matrix_store_bin(argv[2], &mat) != 0) {
        matrix_free(&mat);
        return 1;
    }

    double t_escrita_fim = obter_tempo_segundos();

    printf("TEMPO_LEITURA_CSV: %.6f | TEMPO_ESCRITA_BIN: %.6f\n",
           t_leitura_fim - t_leitura_inicio,
           t_escrita_fim - t_leitura_fim);

    matrix_free(&mat);
    return 0;
}

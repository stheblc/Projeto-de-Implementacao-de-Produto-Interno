/**
 * bin2csv.c - Converte matriz do formato binário proprietário (.bin)
 * para o formato texto (.csv).
 *
 * Uso: ./bin2csv <entrada.bin> <saida.csv>
 *
 * Lê o cabeçalho de 16 bytes, carrega o bloco contíguo via fread
 * (matrix_load_bin) e exporta no formato CSV padronizado:
 *   Linha 1: "M,N\n"; linhas seguintes com N valores "%.6f"
 *   separados por vírgula, sem espaços (docs/Projeto_...md:20-25).
 */
#define _POSIX_C_SOURCE 199309L

#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#include "matrix.h"

static inline double obter_tempo_segundos(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
}

int main(int argc, char *argv[])
{
    if (argc != 3) {
        fprintf(stderr, "Uso: %s <entrada.bin> <saida.csv>\n", argv[0]);
        return 1;
    }

    double t_leitura_inicio = obter_tempo_segundos();

    matrix_t mat;
    if (matrix_load_bin(argv[1], &mat) != 0)
        return 1;

    double t_leitura_fim = obter_tempo_segundos();

    FILE *out = fopen(argv[2], "w");
    if (out == NULL) {
        fprintf(stderr, "bin2csv: não foi possível criar '%s'\n", argv[2]);
        matrix_free(&mat);
        return 1;
    }

    /* Linha 1: dimensões. */
    fprintf(out, "%llu,%llu\n",
            (unsigned long long)mat.rows, (unsigned long long)mat.cols);

    /* Linhas 2..M+1: monta cada linha em buffer e grava com uma fwrite,
       evitando uma chamada de E/S por valor. */
    const size_t field = 14; /* "%.6f" com margem para sinal e inteiro */
    char *line = (char *)malloc((size_t)mat.cols * field + 1);
    if (line == NULL) {
        fprintf(stderr, "bin2csv: falha de alocação do buffer de linha\n");
        fclose(out);
        matrix_free(&mat);
        return 1;
    }

    for (uint64_t i = 0; i < mat.rows; i++) {
        char *w = line;
        for (uint64_t j = 0; j < mat.cols; j++) {
            if (j > 0)
                *w++ = ',';
            w += sprintf(w, "%.6f", (double)mat.data[i * mat.cols + j]);
        }
        *w++ = '\n';
        if (fwrite(line, 1, (size_t)(w - line), out) != (size_t)(w - line)) {
            fprintf(stderr, "bin2csv: falha ao escrever linha %llu\n",
                    (unsigned long long)(i + 2));
            free(line);
            fclose(out);
            matrix_free(&mat);
            return 1;
        }
    }

    free(line);
    fclose(out);

    double t_escrita_fim = obter_tempo_segundos();

    printf("TEMPO_LEITURA_BIN: %.6f | TEMPO_ESCRITA_CSV: %.6f\n",
           t_leitura_fim - t_leitura_inicio,
           t_escrita_fim - t_leitura_fim);

    matrix_free(&mat);
    return 0;
}

/*
 * matmul_omp.c - Variação 2: multiplicação matricial com OpenMP (memória
 * compartilhada).
 *
 * Estratégia de paralelização: decomposição por blocos de LINHAS de C.
 * O loop externo sobre os blocos de linhas (ii) é particionado entre as
 * threads; cada thread calcula um conjunto de linhas inteiras e contíguas
 * de C por meio do núcleo bloqueado (kernel.h).
 *
 * Justificativa das diretivas (ver relatório):
 *   - #pragma omp parallel for: cria a equipe de threads e distribui as
 *     iterações do loop `ii` (canônico, stride BLOCK_ROW).
 *   - schedule(static): o trabalho por bloco é uniforme (mesmo número de
 *     linhas => mesma carga), então o custo de agendamento dinâmico é evitado.
 *   - Sem `collapse`/`reduction`: cada bloco `ii` escreve apenas em linhas
 *     de C que lhe pertencem => não há data race nem necessidade de redução;
 *     A e B são somente-leitura (shared por padrão) e `i,j,k` são privados.
 *   - Sem `nowait`/`flush` adicionais: o ponto de barreira implícito ao fim
 *     do loop garante a consistência antes da medição do tempo.
 *
 * Uso: ./matmul_omp <matrizA.bin> <matrizB.bin> <resultado.bin>
 */
#define _POSIX_C_SOURCE 199309L

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <time.h>

#ifdef _OPENMP
#include <omp.h>
#endif

#include "matrix.h"
#include "kernel.h"

#ifndef BLOCK
#define BLOCK 64
#endif

static inline double obter_tempo_segundos(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
}

int main(int argc, char *argv[])
{
    if (argc != 4) {
        fprintf(stderr, "Uso: %s <matrizA.bin> <matrizB.bin> <resultado.bin>\n", argv[0]);
        return 1;
    }

    double t_io_inicio = obter_tempo_segundos();

    matrix_t A, B, C;
    if (matrix_load_bin(argv[1], &A) != 0)
        return 1;
    if (matrix_load_bin(argv[2], &B) != 0) {
        matrix_free(&A);
        return 1;
    }

    double t_io_leitura_fim = obter_tempo_segundos();
    const uint64_t M = A.rows;
    const uint64_t K = A.cols;
    const uint64_t N = B.cols;

    if (B.rows != K) {
        fprintf(stderr, "matmul_omp: dimensões incompatíveis: A é %llux%llu, B é %llux%llu\n",
                (unsigned long long)M, (unsigned long long)K,
                (unsigned long long)B.rows, (unsigned long long)N);
        matrix_free(&A);
        matrix_free(&B);
        return 1;
    }

    C.rows = M;
    C.cols = N;
    C.data = matrix_alloc_aligned(M, N);
    if (C.data == NULL) {
        fprintf(stderr, "matmul_omp: falha de alocação de C (%llu x %llu)\n",
                (unsigned long long)M, (unsigned long long)N);
        matrix_free(&A);
        matrix_free(&B);
        return 1;
    }
    for (uint64_t i = 0; i < M * N; i++)
        C.data[i] = 0.0f;

    const float *restrict a = A.data;
    const float *restrict b = B.data;
    float       *restrict c = C.data;
#if defined(__GNUC__)
    a = (const float *)__builtin_assume_aligned(a, MATRIX_ALIGN);
    b = (const float *)__builtin_assume_aligned(b, MATRIX_ALIGN);
    c = (float *)__builtin_assume_aligned(c, MATRIX_ALIGN);
#endif

    const uint64_t block_row = BLOCK;
    const int nthreads =
#ifdef _OPENMP
        omp_get_max_threads();
#else
        1;
#endif

    double t_comp_inicio = obter_tempo_segundos();

    /* Decomposição por blocos de linhas: cada thread resolve um ou mais
       blocos `ii`, sem compartilhamento de escrita entre threads. */
#ifdef _OPENMP
#pragma omp parallel for schedule(static)
#endif
    for (uint64_t ii = 0; ii < M; ii += block_row) {
        uint64_t imax = ii + block_row < M ? ii + block_row : M;
        gemm_panel(ii, imax, N, K, a, b, c, BLOCK, BLOCK);
    }

    double t_comp_fim = obter_tempo_segundos();

    double t_io_escrita_inicio = obter_tempo_segundos();

    if (matrix_store_bin(argv[3], &C) != 0) {
        matrix_free(&A);
        matrix_free(&B);
        matrix_free(&C);
        return 1;
    }

    double t_io_escrita_fim = obter_tempo_segundos();

    const double tempo_io   = (t_io_leitura_fim - t_io_inicio)
                            + (t_io_escrita_fim - t_io_escrita_inicio);
    const double tempo_comp = t_comp_fim - t_comp_inicio;
    const double gflops = tempo_comp > 0.0
        ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
        : 0.0;

    printf("TEMPO_IO: %.6f | TEMPO_COMP: %.6f | GFLOPS: %.4f | THREADS: %d\n",
           tempo_io, tempo_comp, gflops, nthreads);

    matrix_free(&A);
    matrix_free(&B);
    matrix_free(&C);
    return 0;
}

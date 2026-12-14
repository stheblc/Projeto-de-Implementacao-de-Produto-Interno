#ifndef MATMUL_KERNEL_H
#define MATMUL_KERNEL_H

#include <stdint.h>

/*
 * Núcleo único de multiplicação matricial (C += A x B) reutilizado pelas
 * três variações (cache-aware, OpenMP e OpenMPI). Mantém a ordem i -> k -> j
 * do motor serial original, mas com tiling explícito para melhorar a
 * localidade de referência na hierarquia de cache (L1/L2/L3).
 *
 * Layout row-major contíguo: A é MxK, B é KxN, C é MxN. Os parâmetros bj e
 * bk são as arestas dos tiles sobre j e k; o tile sobre i é controlado pelo
 * chamador (gemm_blocked itera em blocos de `bi` linhas; o driver OpenMP
 * paraleliza exatamente sobre esses blocos).
 */

static inline void gemm_panel(uint64_t i0, uint64_t i1,
                              uint64_t N, uint64_t K,
                              const float *restrict a,
                              const float *restrict b,
                              float *restrict c,
                              uint64_t bj, uint64_t bk)
{
    for (uint64_t kk = 0; kk < K; kk += bk) {
        uint64_t kmax = kk + bk < K ? kk + bk : K;
        for (uint64_t jj = 0; jj < N; jj += bj) {
            uint64_t jmax = jj + bj < N ? jj + bj : N;
            for (uint64_t i = i0; i < i1; i++) {
                const float *restrict arow = a + i * K;
                float       *restrict crow = c + i * N;
                for (uint64_t k = kk; k < kmax; k++) {
                    const float aik = arow[k];
                    const float *restrict brow = b + k * N;
                    for (uint64_t j = jj; j < jmax; j++)
                        crow[j] += aik * brow[j];
                }
            }
        }
    }
}

static inline void gemm_blocked(uint64_t M, uint64_t N, uint64_t K,
                                const float *restrict a,
                                const float *restrict b,
                                float *restrict c,
                                uint64_t bi, uint64_t bj, uint64_t bk)
{
    for (uint64_t ii = 0; ii < M; ii += bi) {
        uint64_t imax = ii + bi < M ? ii + bi : M;
        gemm_panel(ii, imax, N, K, a, b, c, bj, bk);
    }
}

#endif

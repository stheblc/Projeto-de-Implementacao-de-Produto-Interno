/*
 * matmul_mpi.c - Variação 3: multiplicação matricial com OpenMPI (memória
 * distribuída, modelo SPMD).
 *
 * Decomposição de domínio por PAINÉIS DE LINHAS de A (e, por consequência,
 * de C). Fluxo de comunicação:
 *
 *   rank 0:  carrega A (M x K) e B (K x N) do disco;
 *   rank 0 -> todos:   MPI_Bcast(B)          (B é reutilizada por inteiro
 *                                              em todos os ranks);
 *   rank 0 -> todos:   MPI_Scatterv(A)       (cada rank recebe suas linhas);
 *   cada rank:         C_local = A_local x B (via núcleo bloqueado);
 *   todos -> rank 0:   MPI_Gatherv(C_local)  (recompõe C);
 *   rank 0:  grava C no disco.
 *
 * O uso de Scatterv/Gatherv garante que M não precisa ser múltiplo de P
 * (contagens e deslocamentos explícitos). As métricas separam o tempo de
 * comunicação (Bcast+Scatter+Gather) do tempo estrito de computação.
 *
 * Uso: mpirun -np P ./matmul_mpi <matrizA.bin> <matrizB.bin> <resultado.bin>
 */
#define _POSIX_C_SOURCE 199309L

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

#include <mpi.h>

#include "matrix.h"
#include "kernel.h"

#ifndef BLOCK
#define BLOCK 64
#endif

int main(int argc, char *argv[])
{
    MPI_Init(&argc, &argv);

    int rank = 0, size = 1;
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);

    if (argc != 4) {
        if (rank == 0)
            fprintf(stderr, "Uso: mpirun -np P %s <matrizA.bin> <matrizB.bin> <resultado.bin>\n", argv[0]);
        MPI_Finalize();
        return 1;
    }

    double t_io_inicio = 0.0, t_io_leitura_fim = 0.0;
    double t_io_escrita_inicio = 0.0, t_io_escrita_fim = 0.0;

    matrix_t A, B, C;
    A.data = NULL; B.data = NULL; C.data = NULL;

    if (rank == 0) {
        t_io_inicio = MPI_Wtime();
        if (matrix_load_bin(argv[1], &A) != 0) {
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
        if (matrix_load_bin(argv[2], &B) != 0) {
            matrix_free(&A);
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
        t_io_leitura_fim = MPI_Wtime();
    }

    uint64_t M = 0, K = 0, N = 0;
    if (rank == 0) {
        M = A.rows; K = A.cols; N = B.cols;
        if (B.rows != K) {
            fprintf(stderr, "matmul_mpi: dimensões incompatíveis: A %llux%llu, B %llux%llu\n",
                    (unsigned long long)M, (unsigned long long)K,
                    (unsigned long long)B.rows, (unsigned long long)N);
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
    }
    MPI_Bcast(&M, 1, MPI_UINT64_T, 0, MPI_COMM_WORLD);
    MPI_Bcast(&K, 1, MPI_UINT64_T, 0, MPI_COMM_WORLD);
    MPI_Bcast(&N, 1, MPI_UINT64_T, 0, MPI_COMM_WORLD);

    /* Linhas de A (e de C) atribuídas a cada rank. */
    uint64_t local_rows = M / (uint64_t)size;
    uint64_t rem        = M % (uint64_t)size;
    if ((uint64_t)rank < rem)
        local_rows += 1;

    /* B é broadcast completa para todos os ranks. */
    if (rank != 0) {
        B.rows = K;
        B.cols = N;
        B.data = matrix_alloc_aligned(K, N);
        if (B.data == NULL) {
            fprintf(stderr, "matmul_mpi: falha de alocação de B no rank %d\n", rank);
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
    }

    matrix_t local;
    local.rows = local_rows;
    local.cols = N;
    local.data = matrix_alloc_aligned(local_rows, N);
    matrix_t local_a;
    local_a.rows = local_rows;
    local_a.cols = K;
    local_a.data = matrix_alloc_aligned(local_rows, K);
    if (local.data == NULL || local_a.data == NULL) {
        fprintf(stderr, "matmul_mpi: falha de alocação local no rank %d\n", rank);
        MPI_Abort(MPI_COMM_WORLD, 1);
    }
    for (uint64_t i = 0; i < local_rows * N; i++)
        local.data[i] = 0.0f;

    /* Contagens e deslocamentos (em elementos) para Scatterv/Gatherv. */
    int *counts  = (int *)malloc((size_t)size * sizeof(int));
    int *displs  = (int *)malloc((size_t)size * sizeof(int));
    int *lcounts = (int *)malloc((size_t)size * sizeof(int));
    int *ldispls = (int *)malloc((size_t)size * sizeof(int));
    if (counts == NULL || displs == NULL || lcounts == NULL || ldispls == NULL) {
        fprintf(stderr, "matmul_mpi: falha de alocação de metadados no rank %d\n", rank);
        MPI_Abort(MPI_COMM_WORLD, 1);
    }
    uint64_t acc_k = 0, acc_n = 0;
    for (int r = 0; r < size; r++) {
        uint64_t rows_r = M / (uint64_t)size + ((uint64_t)r < rem ? 1 : 0);
        counts[r]  = (int)(rows_r * K);
        lcounts[r] = (int)(rows_r * N);
        displs[r]  = (int)acc_k;
        ldispls[r] = (int)acc_n;
        acc_k += rows_r * K;
        acc_n += rows_r * N;
    }

    /* Comunicação: broadcast de B + distribuição das linhas de A. */
    double t_scatter0 = MPI_Wtime();
    MPI_Bcast(B.data, (int)(K * N), MPI_FLOAT, 0, MPI_COMM_WORLD);
    MPI_Scatterv(rank == 0 ? A.data : NULL, counts, displs, MPI_FLOAT,
                 local_a.data, (int)(local_rows * K), MPI_FLOAT, 0, MPI_COMM_WORLD);
    double t_scatter1 = MPI_Wtime();

    const float *restrict a = local_a.data;
    const float *restrict b = B.data;
    float       *restrict c = local.data;
#if defined(__GNUC__)
    a = (const float *)__builtin_assume_aligned(a, MATRIX_ALIGN);
    b = (const float *)__builtin_assume_aligned(b, MATRIX_ALIGN);
    c = (float *)__builtin_assume_aligned(c, MATRIX_ALIGN);
#endif

    /* Computação local (núcleo bloqueado compartilhado). */
    double t_comp0 = MPI_Wtime();
    gemm_blocked(local_rows, N, K, a, b, c, BLOCK, BLOCK, BLOCK);
    double t_comp1 = MPI_Wtime();

    /* Coleta do resultado em C no rank 0. */
    double t_gather0 = MPI_Wtime();
    if (rank == 0) {
        C.rows = M;
        C.cols = N;
        C.data = matrix_alloc_aligned(M, N);
        if (C.data == NULL) {
            fprintf(stderr, "matmul_mpi: falha de alocação de C no rank 0\n");
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
    }
    MPI_Gatherv(local.data, (int)(local_rows * N), MPI_FLOAT,
                rank == 0 ? C.data : NULL, lcounts, ldispls, MPI_FLOAT, 0, MPI_COMM_WORLD);
    double t_gather1 = MPI_Wtime();

    if (rank == 0) {
        t_io_escrita_inicio = MPI_Wtime();
        if (matrix_store_bin(argv[3], &C) != 0) {
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
        t_io_escrita_fim = MPI_Wtime();
    }

    if (rank == 0) {
        const double tempo_io   = (t_io_leitura_fim - t_io_inicio)
                                + (t_io_escrita_fim - t_io_escrita_inicio);
        const double tempo_comp = t_comp1 - t_comp0;
        const double tempo_comm = (t_scatter1 - t_scatter0) + (t_gather1 - t_gather0);
        const double gflops = tempo_comp > 0.0
            ? (2.0 * (double)M * (double)K * (double)N) / (tempo_comp * 1e9)
            : 0.0;
        printf("TEMPO_IO: %.6f | TEMPO_COMP: %.6f | TEMPO_COMM: %.6f | GFLOPS: %.4f | NP: %d\n",
               tempo_io, tempo_comp, tempo_comm, gflops, size);
    }

    matrix_free(&A);
    matrix_free(&B);
    if (rank == 0)
        matrix_free(&C);
    matrix_free(&local_a);
    matrix_free(&local);
    free(counts);
    free(displs);
    free(lcounts);
    free(ldispls);

    MPI_Finalize();
    return 0;
}

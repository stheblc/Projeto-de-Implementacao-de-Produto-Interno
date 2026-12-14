# Relatório Simples — Variações de Paralelismo no Produto Matricial

**Disciplina:** Computação Paralela e Distribuída
**Integrantes:** Clara, Jaryson Gomes, Sthefanny

Resumo dos resultados obtidos com as três variações. Todos os números usam
**35 repetições**, com média e **intervalo de confiança de 95%** (t de Student,
df = 34). Máquina de referência: Intel Core i5-12450HX (12 CPUs lógicos,
L2 = 1.25 MiB/núcleo, L3 = 12 MiB, AVX2 + FMA), GCC 15.2 + OpenMPI 5.0.10.

---

## 1. Variação Cache (blocking descoberto em tempo de compilação)

O `Makefile` lê `getconf LEVEL2_CACHE_SIZE` e deriva o tile
`BLOCK = √(L2/24) = 232`, passado ao compilador via `-DBLOCK=232`.

| Ordem | `base` (−O0) | `cache` | Ganho |
|---|---|---|---|
| 1000³ | 1.47 GFLOPS | 29.80 [28.57, 31.04] | ~20× |
| 2000³ | 1.63 GFLOPS | 34.26 [33.41, 35.12] | ~21× |

O ganho sobre os alvos já otimizados da fase 1 (`o3` ≈ 8.31 e `fast` ≈ 11.49
GFLOPS em 2000³) é de ~**3× a 4×**: manter o tile de C em L2 elimina o *cache
thrashing* que limitava as matrizes grandes.

---

## 2. Variação OpenMP (memória compartilhada)

`#pragma omp parallel for schedule(static)` sobre blocos de linhas de C (sem
data race, sem false sharing, sem redução).

**Escalabilidade (2000³, GFLOPS):**

| Threads | 1 | 2 | 4 | 8 | 12 |
|---|---|---|---|---|---|
| GFLOPS | 37.04 | 61.14 | 82.29 | 99.95 | 124.37 |

Speedup de **3.36×** com 12 threads. Satura por largura de banda de memória
(problema *memory-bound*); em 1000³ o ganho para além de 4 threads e regride
(53.68 → 43.09 GFLOPS de 8 para 12), pois o overhead de threads supera o ganho.

---

## 3. Variação OpenMPI (memória distribuída)

Decomposição por painéis de linhas com `MPI_Bcast(B)`, `MPI_Scatterv(A)` e
`MPI_Gatherv(C)`, separando `TEMPO_COMP` de `TEMPO_COMM`.

**Single-node (prova de conceito, GFLOPS):**

| NP | 1000³ | 2000³ |
|---|---|---|
| 1 | 32.45 | 38.96 |
| 2 | 71.18 | 67.93 |
| 4 | 114.49 | 99.32 |
| 8 | 169.07 | 133.10 |

**3 hospedeiros reais (containers, 35 repetições):**

| NP | 1000³ | 2000³ | comm 2000³ |
|---|---|---|---|
| 3 (1 proc/nó) | 99.18 | 111.19 [106.41, 115.97] | 0.052 s |
| 6 (2 procs/nó) | 160.71 | 134.11 [126.67, 141.54] | 0.117 s |

Escala sublinear: com mais processos, o tempo de comunicação cresce e se torna
comparável ao de computação (`TEMPO_COMM` em 2000³ sobe de 0.046 s a 0.117 s).

---

## 4. Comparação final (2000³)

| Variação | GFLOPS (média ± IC95%) |
|---|---|
| base (−O0) | 1.63 [1.58, 1.69] |
| cache (blocking L2) | 34.26 [33.41, 35.12] |
| omp (12 threads) | 124.37 [120.94, 127.79] |
| mpi (8 procs, 1 nó) | 133.10 [123.35, 142.85] |
| mpi (3 procs, 3 hosts) | 111.19 [106.41, 115.97] |

---

## Conclusão

As três variações são complementares: o **blocking** resolve a localidade de
dados (~21×), o **OpenMP** explora os núcleos de um nó (~3.4×) e o **OpenMPI**
estende a execução a múltiplas máquinas, mantendo ganhos similares com um
custo de comunicação quantificável. Em todos os casos os intervalos de
confiança (35 repetições) são estreitos, confirmando a robustez dos resultados.

Artefatos: `src/matmul_{cache,omp,mpi}.c`, `src/kernel.h`, scripts
`run_{parallel,mpi}_benchmark.sh`, `docker/deploy_mpi3.sh` e
`tools/{stats,plot}.py`. Dados brutos em `maquinas/Jaryson/*.csv`.

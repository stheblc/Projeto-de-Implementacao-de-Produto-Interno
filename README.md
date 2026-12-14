## Projeto de Implementação de Produto Interno

**Disciplina:** Computação Paralela e Distribuída  
**Tema:** Otimização de Produto Matricial

### Sobre o projeto

Implementação e análise da multiplicação de matrizes densas em ponto flutuante, considerando diferentes níveis de otimização, desempenho de entrada e saída, localidade de memória e vetorização, além de três variações de paralelismo:

1. **Cache blocking** (`matmul_cache`) — tile derivado do tamanho da cache L2, descoberto em tempo de compilação (`getconf`);
2. **OpenMP** (`matmul_omp`) — memória compartilhada, decomposição por linhas;
3. **OpenMPI** (`matmul_mpi`) — memória distribuída, ≥ 3 hospedeiros.

Ver `docs/relatorio_variacoes.md`, `docs/mpi_setup.md` e os scripts
`run_parallel_benchmark.sh` / `run_mpi_benchmark.sh` (35 repetições, média +
IC 95% via `tools/stats.py`).

### Integrantes

- Sthefanny
- Clara
- Jaryson

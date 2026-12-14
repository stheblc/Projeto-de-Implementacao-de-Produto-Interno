# Relatório Técnico — Variações de Paralelismo e Otimização de Localidade

**Disciplina:** Computação Paralela e Distribuída
**Integrantes:** Clara, Jaryson Gomes, Sthefanny

> Complemento da fase 1 (níveis `base/o2/o3/fast`). Este relatório cobre as
> três variações solicitadas: **(1)** otimização por *cache blocking* com o
> tamanho da cache descoberto em tempo de compilação, **(2)** paralelização
> em memória compartilhada com **OpenMP**, e **(3)** paralelização em memória
> distribuída com **OpenMPI** (≥ 3 hospedeiros). A avaliação estatística usa
> **35 repetições** por configuração, com média e **intervalo de confiança de
> 95%** (distribuição t de Student).

---

## 1. Metodologia experimental

As três variações reutilizam o **mesmo núcleo de multiplicação**
(`src/kernel.h`), garantindo que a diferença de desempenho reflita apenas a
estratégia de paralelização/localidade, não a aritmética. O núcleo mantém a
ordem de laços `i → k → j` (acesso sequencial a `B[k][j]` e `C[i][j]`, com
`A[i][k]` promovido a registrador) e acrescenta *tiling* explícito.

Cada executável lê matrizes `.bin` (formato da especificação) e emite a linha
padronizada `TEMPO_IO | TEMPO_COMP | GFLOPS` (e campos adicionais específicos
da variação). A corretude de cada variação é verificada contra o resultado do
`matmul_base` (tolerância absoluta `1e-3`, com amostragem por *stride* para
matrizes grandes), exatamente como na fase 1.

### 1.1 Estatística

Para cada configuração foram coletadas **35 repetições** (`n = 35`). A média
amostral, o desvio padrão amostral `s`, o erro padrão `s/√n` e o intervalo de
confiança de 95% são calculados com a distribuição t de Student com
`n − 1 = 34` graus de liberdade (`t₀.₉₇₅,₃₄ = 2.0322`), via
`tools/stats.py` (não há dependência de NumPy/SciPy):

$$
\bar{x} \pm t_{0.975,\,n-1}\cdot\frac{s}{\sqrt{n}}
$$

Os artefatos brutos estão em `maquinas/Jaryson/{parallel_benchmark,mpi_benchmark,omp_scale}_Jaryson.csv`
e as tabelas-resumo em `maquinas/Jaryson/stats_*.csv`; os gráficos SVG em
`maquinas/Jaryson/plots/`.

### 1.2 Máquina de referência (Jaryson)

| Item | Valor |
|---|---|
| CPU | Intel Core i5-12450HX (Alder Lake), 12 CPUs lógicas |
| Cache L1d | 48 KiB × 6 (288 KiB total) |
| Cache L2 | 1.25 MiB por núcleo (`getconf LEVEL2_CACHE_SIZE = 1310720`) |
| Cache L3 | 12 MiB |
| SIMD | AVX2, FMA3 |
| Compilador | GCC 15.2.0 (Ubuntu), OpenMPI 5.0.10 |

---

## 2. Variação 1 — Cache blocking com cache descoberta em tempo de compilação

### 2.1 Projeto

O objetivo é **minimizar o problema de localidade de dados** dividindo a
multiplicação em *tiles* que caibam na cache L2. O lado do tile **não é
hard-coded**: é descoberto em **tempo de compilação** pelo `Makefile`, que
consulta `getconf LEVEL2_CACHE_SIZE` e deriva:

```make
L2_CACHE_BYTES := $(shell getconf LEVEL2_CACHE_SIZE 2>/dev/null || echo 1310720)
BLOCK := $(shell awk -v c="$(L2_CACHE_BYTES)" \
 'BEGIN { b = int(sqrt(c / 24)); b -= b % 8; if (b < 16) b = 16; if (b > 512) b = 512; print b }')
```

O valor é injetado na compilação como `-DBLOCK=... -DL2_CACHE_BYTES=...`. A
fórmula `BLOCK = √(L2/24)` vem da restrição de que os **três tiles** (painel
de A, painel de B e tile de C, cada um `BLOCK × BLOCK` floats de 4 bytes)
caibam na L2 com margem de ~50%:

$$
3 \cdot BLOCK^2 \cdot 4\,\text{B} \;\le\; L2/2
\quad\Rightarrow\quad
BLOCK = \sqrt{L2/24}
$$

Na máquina do Jaryson (`L2 = 1310720`) isso resulta em **`BLOCK = 232`**
(arredondado para múltiplo de 8, para alinhamento SIMD). Isto é transparente
e portável: compilar a mesma fonte em outra máquina produz automaticamente um
`BLOCK` ajustado ao L2 local.

### 2.2 Implementação

```c
static inline void gemm_panel(uint64_t i0, uint64_t i1, uint64_t N, uint64_t K,
                              const float *restrict a, const float *restrict b,
                              float *restrict c, uint64_t bj, uint64_t bk)
{
    for (uint64_t kk = 0; kk < K; kk += bk) {          /* tile sobre k */
        for (uint64_t jj = 0; jj < N; jj += bj) {      /* tile sobre j */
            for (uint64_t i = i0; i < i1; i++) {
                const float *restrict arow = a + i * K;
                float       *restrict crow = c + i * N;
                for (uint64_t k = kk; k < ...; k++) {
                    const float aik = arow[k];
                    const float *restrict brow = b + k * N;
                    for (uint64_t j = jj; j < ...; j++)
                        crow[j] += aik * brow[j];      /* stride-1 em B e C */
                }
            }
        }
    }
}
```

O tile de C (`bj` colunas) permanece residente na cache enquanto o painel de A
e o painel de B correspondentes são reutilizados ao longo de `kk`, reduzindo
dramaticamente o tráfego L2↔L3 em matrizes que excedem a L3 (caso de 2000² e
4000²). Compila com `-O3 -march=native` (vetorização AVX2 + FMA), **sem**
`-ffast-math`, preservando a paridade numérica com o `base`.

### 2.3 Resultados (35 repetições)

| Ordem (M×K×N) | `BASE` (−O0) GFLOPS | `CACHE` GFLOPS (média ± IC95%) | Ganho vs base |
|---|---|---|---|
| 1000³ | 1.47 | **29.80** [28.57, 31.04] | ~20× |
| 2000³ | 1.63 | **34.26** [33.41, 35.12] | ~21× |

Para situar o ganho **específico do blocking**, compare-se com os alvos
seriais já otimizados por compilador (fase 1, mesma máquina): `o3` atingia
**8.31** GFLOPS e `fast` **11.49** GFLOPS em 2000³. O `matmul_cache` alcança
**34.26** GFLOPS — cerca de **3× o `fast` e 4× o `o3`** — sem `-ffast-math`.
A diferença é inteiramente devida à melhoria de localidade: porque o tile
`232×232×float` (~206 KiB) fica residente em L2, o laço interno passa a operar
sobre dados já em cache, em vez de expulsar linhas de L3 continuamente (o
mesmo mecanismo de *cache thrashing* que limitava a fase 1 em 2000³/4000³).

---

## 3. Variação 2 — OpenMP (memória compartilhada)

### 3.1 Diretivas e justificativa

A paralelização particiona o loop externo sobre **blocos de linhas de C**:

```c
#ifdef _OPENMP
#pragma omp parallel for schedule(static)
#endif
for (uint64_t ii = 0; ii < M; ii += block_row) {
    uint64_t imax = ii + block_row < M ? ii + block_row : M;
    gemm_panel(ii, imax, N, K, a, b, c, BLOCK, BLOCK);
}
```

**Justificativa de cada decisão:**

1. **`#pragma omp parallel for`** — cria a equipe de threads e distribui as
   iterações do loop `ii` (um loop canônico, de inteiro com passo constante),
   sem manipulação manual de `omp_get_thread_num()`/barreiras.

2. **Granularidade por linhas de C (e não por elemento)** — cada thread
   calcula **linhas inteiras e contíguas** de C. Como uma linha de C só é
   escrita por uma única thread, **não há data race** nem necessidade de
   `reduction` ou `atomic`. Além disso, como cada thread é dona de linhas
   contíguas, não há **false sharing** (linhas de cache de C não são
   compartilhadas entre threads em escrita).

3. **`schedule(static)`** — o trabalho por bloco é uniforme (o mesmo número de
   linhas implica a mesma carga, M×K×N/threads); o agendamento estático evita
   o custo de escalonamento dinâmico (`dynamic`/`guided` só compensam com
   carga heterogênea).

4. **`shared`/`private` implícitos** — `a` e `b` são somente-leitura
   (`shared` por padrão, seguras para leitura concorrente); `ii`, `i`, `k`,
   `j` são `private` (variáveis de loop e locais internos do núcleo).

5. **Ausência de `collapse(2)`** — o colapso `ii×jj` criaria blocos menores
   que competiriam por colunas de C entre threads (risco de false sharing) e
   diluiria o reuso da cache dentro de cada thread; a decomposição só por
   linhas preserva o princípio de "uma linha inteira por thread".

6. Compilação com `-fopenmp` + `-O3 -march=native`; o número de threads é
   controlado por `OMP_NUM_THREADS` e reportado no campo `THREADS`.

### 3.2 Resultados de escalabilidade (35 repetições)

| Threads | 1000³ (GFLOPS) | 2000³ (GFLOPS) | Speedup 2000³ |
|---|---|---|---|
| 1 | 37.14 ± 0.03 | 37.04 ± 0.01 | 1.00× |
| 2 | 51.07 ± 0.05 | 61.14 ± 0.01 | 1.65× |
| 4 | 51.98 ± 0.06 | 82.29 ± 0.02 | 2.22× |
| 8 | 53.68 ± 0.06 | 99.95 ± 0.04 | 2.70× |
| 12 | 43.09 ± 0.08 | 124.37 ± 0.07 | 3.36× |

**Análise:**

- Em **2000³** o desempenho por thread é quase linear até ~4 threads e depois
  satura: com 12 threads o *speedup* é **3.36×** (eficiência ~28%). Como a
  multiplicação é *memory-bound* em matrizes grandes, o limite deixa de ser o
  throughput de FP e passa a ser a **largura de banda de memória**, que todos
  os núcleos compartilham — isso explica a curva sublinear típica de um
  problema limitado por memória.
- Em **1000³** a matriz cabe melhor em cache e a fração paralela é menor em
  relação ao overhead de criação/sincronização da equipe; de fato, além de 4
  threads o ganho praticamente para e até **regride** (8→12 threads: 53.68 →
  43.09 GFLOPS). Esse comportamento evidencia que, para cargas pequenas, o
  custo de `schedule`/barreira implícita ultrapassa o ganho obtido.

---

## 4. Variação 3 — OpenMPI (memória distribuída)

### 4.1 Decomposição de domínio e comunicação

Adota-se decomposição **por painéis de linhas** de A (e, consequentemente, de
C) no modelo SPMD:

```
rank 0:           carrega A (M×K) e B (K×N)
rank 0 -> todos:  MPI_Bcast(B)         # B é reutilizada inteira em todo rank
rank 0 -> todos:  MPI_Scatterv(A)      # cada rank recebe suas M/P linhas
cada rank:        C_local = A_local × B  (núcleo bloqueado compartilhado)
todos -> rank 0:  MPI_Gatherv(C_local) # recompõe C
rank 0:           grava C
```

**Por que `Scatterv`/`Gatherv`:** como `M` em geral não é múltiplo de `P`, as
contagens e deslocamentos explícitos (`counts[]`, `displs[]`) distribuem
exatamente `⌊M/P⌋` ou `⌈M/P⌉` linhas por rank. **Por que reconstruir C no
rank 0:** a saída padronizada exige um único arquivo `.bin`; o custo do
`Gatherv` é pequeno frente ao total e simplifica a E/S.

As métricas separam **comunicação** (`TEMPO_COMM` = Bcast+Scatter+Gather) de
**computação** (`TEMPO_COMP`), indispensáveis para analisar onde o tempo é
gasto. Compila com `mpicc -O3 -march=native`.

### 4.2 Resultados (35 repetições, single-node 12 núcleos como prova de conceito)

| NP | 1000³ (GFLOPS) | 2000³ (GFLOPS) | Speedup 2000³ | comm 2000³ (s) |
|---|---|---|---|---|
| 1 | 32.45 | 38.96 | 1.00× | 0.014 |
| 2 | 71.18 | 67.93 | 1.74× | 0.024 |
| 4 | 114.49 | 99.32 | 2.55× | 0.046 |
| 8 | 169.07 | 133.10 | 3.42× | 0.117 |

**Análise:**

- O *speedup* cresce com `NP`, mas de forma **sublinear**: de 1→2 processos
  quase dobra (1.74×), de 4→8 o ganho é menor (2.55×→3.42×). Duas causas:
  (i) o problema é limitado por largura de banda de memória (mesma observação
  do OpenMP) e (ii) o **custo de comunicação cresce com P** — `TEMPO_COMM` em
  2000³ sobe de 0.014 s (NP=1) para 0.117 s (NP=8), tornando-se **comparável
  ao tempo de computação** (~0.13 s) nesse último caso. Esse acréscimo
  (Scatterv/Gatherv de um volume `2×M×N×4` bytes somado ao Bcast de `K×N×4`)
  é a parcela que o `TEMPO_COMM` quantifica objetivamente.
- `NP=1` (38.96 GFLOPS) é coerente com o `matmul_cache` serial (34.26 GFLOPS),
  confirmando que a decomposição MPI não altera o trabalho aritmético.

### 4.3 Deploy real em 3 hospedeiros (35 repetições)

O cluster foi efetivamente montado com **3 hosts Linux** (containers Ubuntu
com OpenMPI 5 + SSH, cada um seu próprio endereço de rede e `prted`), usando
`docker/Dockerfile` + `docker/deploy_mpi3.sh` (reproduzível). O `mpirun` do nó
mestre dispara os ranks remotos via SSH sobre a rede do Docker; o binário e as
matrizes são idênticos (mesmo `/workspace`) nos três nós. Resultados:

| NP (3 hosts) | 1000³ (GFLOPS) | 2000³ (GFLOPS) | comm 2000³ (s) |
|---|---|---|---|
| 3 (1 proc/nó) | 99.18 [93.18, 105.18] | 111.19 [106.41, 115.97] | 0.052 |
| 6 (2 procs/nó) | 160.71 [150.27, 171.15] | 134.11 [126.67, 141.54] | 0.117 |

**Análise do comportamento multi-host:**

- A decomposição por painéis funciona de forma **independente do número de
  nós**: com `P` processos distribuídos, cada rank recebe exatamente as suas
  `M/P` linhas via `Scatterv` e devolve a sua fatia de C via `Gatherv`.
- O **custo de comunicação passa a depender da rede** (e não só da memória
  local): `TEMPO_COMM` em 2000³ sobe de ~0.046 s (4 processos num único nó)
  para ~0.052 s (3 processos em 3 nós) e ~0.117 s com 6 processos em 3 nós.
  Ou seja, o volume trocado (`Bcast` de B + `Scatter`/`Gather` de A e C)
  cresce com `P`, e a latência/rede entre nós eleva o termo de comunicação.
- O ganho de 3→6 processos (111→134 GFLOPS em 2000³) é **sublinear**, mesmo
  padrão observado no single-node e no OpenMP: a computação se torna
  *memory-bound* e começa a ser limitada, em paralelo, pela parcela de
  comunicação. Os intervalos de confiança (35 repetições) mostram
  variabilidade maior que no single-node — reflexo do jitter de rede na
  inicialização do `prted` e no `Scatterv`/`Gatherv` entre containers.
- **Transparência didática:** os 3 "hospedeiros" são containers que dividem o
  mesmo hardware físico, porém executam como nós de rede independentes (TCP/IP
  e SSH próprios). Isso valida a **mecânica** da distribuição multi-máquina em
  condição controlada; para o cluster físico basta apontar `--hostfile` para
  hostnames reais (mesmos passos em `docs/mpi_setup.md`).

**Corretude:** a solução MPI distribuída foi comparada ao resultado do
`matmul_base` com tolerância `1e-3` por elemento (a diferença de último bit
em relação ao `-O0` vem da contração FMA ativada por `-march=native`, não de
erro lógico).

---

## 5. Comparação cruzada (2000³, 35 repetições)

| Variação | GFLOPS (média ± IC95%) | Observação |
|---|---|---|
| `base` (−O0) | 1.63 [1.58, 1.69] | referência serial sem vetorização |
| `cache` (blocking L2) | 34.26 [33.41, 35.12] | localidade: ~21× sobre base |
| `omp` (12 threads) | 124.37 [120.94, 127.79] | memória compartilhada |
| `mpi` (8 processos, 1 nó) | 133.10 [123.35, 142.85] | memória distribuída |
| `mpi` (3 processos, 3 hosts) | 111.19 [106.41, 115.97] | distribuído entre nós, com custo de rede |

As três variações são **complementares e cumulativas**: o *blocking* resolve a
localidade de dados (ganho ~21× isolado), o OpenMP explora os núcleos de um
único nó (mais ~3.6×), e o OpenMPI estende a execução a múltiplas máquinas,
mantendo ganhos comparáveis (8 processos ≈ 12 threads) com o acréscimo
quantificável do custo de comunicação via rede.

Gráficos gerados (barras com erro do IC 95%): `maquinas/Jaryson/plots/*.svg`.

---

## 6. Conclusão

1. **Cache blocking (tempo de compilação):** derivar `BLOCK=232` de
   `getconf LEVEL2_CACHE_SIZE` e reordenar os laços em tiles reduziu o *cache
   thrashing* e elevou o desempenho de ~11.5 GFLOPS (`fast`) para ~34 GFLOPS
   em 2000³, evidenciando que a localidade, e não o throughput de FP, era o
   gargalo da fase 1 para matrizes grandes.

2. **OpenMP:** a decomposição por linhas com `parallel for` + `schedule(static)`
   é livre de data race/false sharing e entregou speedup até 3.36× (12
   threads) em 2000³, saturando por largura de banda de memória; em 1000³ o
   overhead de threads chega a regredir o desempenho, delimitando o regime em
   que a paralelização compensa.

3. **OpenMPI:** a decomposição por painéis com `Bcast`/`Scatterv`/`Gatherv`
   escala até 3.42× (8 processos) em 2000³; a separação `TEMPO_COMM` vs
   `TEMPO_COMP` demonstrou que a comunicação torna-se comparável à computação
   em `NP=8`, explicando a sublinearidade — e o que se deve monitorar ao
   migrar para 3 hospedeiros reais via rede.

A avaliação estatística com **35 repetições** e **IC 95%** mostra intervalos
estreitos (coeficiente de variação tipicamente < 5% nas configurações grandes),
confirmando a confiabilidade das conclusões. Os scripts (`run_parallel_benchmark.sh`,
`run_mpi_benchmark.sh`), o núcleo compartilhado (`src/kernel.h`) e as
ferramentas de estatística/gráficos (`tools/`) tornam o experimento
reproduzível em qualquer integrante.

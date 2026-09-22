# Relatório Técnico — Otimização de Produto Matricial

**Disciplina:** Computação Paralela e Distribuída
**Integrantes:** Clara, Jaryson Gomes, Sthefanny

> Base do relatório conforme a seção 8 da especificação
> (`docs/Projeto_Implementacao_Produto_Interno.md`).
> A versão final deve ser exportada em PDF (6 a 10 páginas).

---

## 1. Descrição da Implementação em C

### 1.1 Disposição linear contígua das matrizes

As matrizes são representadas por um único bloco contíguo de `float`
(32 bits, IEEE 754) em *row-major order* (`src/matrix.h`), e não por
arrays de ponteiros. Isso garante que linhas consecutivas residam em
endereços adjacentes, maximizando o reuso de linhas de cache.

### 1.2 Tratamento de alinhamento

A alocação usa `posix_memalign` com alinhamento de 64 bytes
(`MATRIX_ALIGN`, em `src/matrix.c`), cobrindo linhas de cache e os
registradores `ymm`/`zmm`. No motor (`src/matmul.c`), os ponteiros são
declarados com `restrict` e anotados com `__builtin_assume_aligned`,
permitindo ao GCC emitir cargas vetoriais alinhadas (`vmovaps`) e
assumir não-aliasing entre A, B e C.

### 1.3 Justificativa da ordem de laços i → k → j

No laço mais interno (sobre `j`):

- `B[k][j]` e `C[i][j]` são percorridos com *stride* 1 (acesso sequencial
  à memória, amigável ao prefetcher e à vetorização SIMD);
- `A[i][k]` é constante: o compilador o promove a um registrador escalar,
  eliminando `N` leituras de memória por iteração externa.

---

## 2. Comparativo de E/S (CSV vs. Binário)

Metodologia: os conversores `csv2bin` e `bin2csv` foram instrumentados
com `clock_gettime(CLOCK_MONOTONIC)` — a mesma função
`obter_tempo_segundos()` do motor — separando as fases de leitura e
escrita de cada um. O `csv2bin` fornece **Leitura CSV** (carga do
arquivo + parsing `strtof`) e **Escrita BIN** (`matrix_store_bin`); o
`bin2csv` fornece **Leitura BIN** (`matrix_load_bin`) e **Escrita CSV**
(formatação `sprintf` + `fwrite`). Medições com 3 repetições sobre a
mesma matriz A determinística do benchmark (seed 42), na máquina do
Jaryson; valores abaixo são a mediana
(fonte: `maquinas/Jaryson/io_benchmark_Jaryson.csv`).

| Ordem | Leitura CSV (s) | Leitura BIN (s) | Escrita CSV (s) | Escrita BIN (s) |
|---|---|---|---|---|
| 1000 | 0.238 | 0.045 | 2.440 | 0.080 |
| 2000 | 0.568 | 0.072 | 6.801 | 0.124 |
| 4000 | 2.090 | 0.562 | 14.246 | 0.582 |

**Análise.** O formato binário é superior nas quatro operações, e a
diferença é estrutural, não apenas de volume:

- **Leitura:** o binário carrega o bloco contíguo com um único `fread`
  (custo proporcional ao *payload*: 4 MB em 1000², 64 MB em 4000²). O
  CSV exige varrer o texto e converter cada um dos `D²` valores com
  `strtof` — o parsing domina o tempo, não o disco. Razão CSV/BIN de
  ~4× a ~8×.
- **Escrita:** a assimetria é ainda maior (~24× a ~55×), pois cada
  elemento passa por `sprintf("%.6f")` — formatação de ponto flutuante
  para texto é substancialmente mais custosa que o parsing —, além de
  gerar um arquivo ~3,3× maior que o binário (14 bytes/valor vs.
  4 bytes/valor).
- **Validação cruzada:** a soma `2 × Leitura BIN + Escrita BIN` (o
  `matmul` lê A e B e escreve C) estima ~0,17 s em 1000³ e ~1,71 s em
  4000³, compatível em ordem de grandeza com o `TEMPO_IO` mediano do
  benchmark principal (~0,09 s e ~1,07 s, respectivamente), que se
  beneficia do cache de páginas do SO após repetições consecutivas.

Conclusão parcial: em 4000³, a E/S em CSV custaria ~16,3 s no total
contra ~1,7 s em binário — daí a decisão da especificação de restringir
o motor `matmul` ao formato binário, relegando o CSV à interoperação.



---

## 3. Análise Comparativa Multi-Hardware

### 3.1 Especificações das máquinas

| Item | Jaryson | Clara | Sthefanny |
|---|---|---|---|
| CPU | Intel Core i5-12450HX (12th Gen, Alder Lake) | AMD Ryzen 5 5600G with Radeon Graphics (Zen 3, Family 25) | TODO |
| Núcleos/Threads | 12 CPUs lógicas | 6 Cores / 12 Threads | TODO |
| Cache L1d | 288 KiB (48 KiB × 6) | 192 KiB (32 KiB × 6) | TODO |
| Cache L2 | 7.5 MiB | 3 MiB (512 KiB × 6) | TODO |
| Cache L3 | 12 MiB | 16 MiB (1 instância) | TODO |
| Extensões SIMD | SSE4.2, AVX2, FMA (ver `specs/cpu_info_Jaryson.txt`) | SSE4.2, AVX2, FMA, SHA (ver specs/cpu_info_Clara.txt) | TODO |
| RAM | ver `specs/ram_info_Jaryson.txt` | 7.7 GiB Total (ver specs/ram_info_Clara.txt) | TODO |
| GCC | ver `specs/gcc_info_Jaryson.txt` | gcc 15.2.0 (ver specs/gcc_info_Clara.txt) | TODO |

### 3.2 GFLOPS por alvo e por máquina

Medições com 3 repetições; valores abaixo são a mediana de `TEMPO_COMP`
convertida em GFLOPS = 2·M·K·N / (TEMPO_COMP · 10⁹).

**Jaryson** (fonte: `maquinas/Jaryson/benchmark_Jaryson.csv`):

| Alvo | 1000³ | 2000³ | 4000³ |
|---|---|---|---|
| base (-O0) | 1.78 | 1.80 | 1.78 |
| o2 | 6.21 | 4.89 | 4.89 |
| o3 | 18.37 | 8.31 | 7.97 |
| fast | 23.74 | 11.49 | 9.83 |

**Clara** (fonte: `maquinas/Clara/benchmark_Clara.csv`):

| Alvo | 1000³ | 2000³ | 4000³ |
|---|---|---|---|
| base (-O0) | 1.29 | 1.28 | 1.27 |
| o2 | 6.52 | 5.63 | 5.26 |
| o3 | 22.40 | 10.60 | 8.03 |
| fast | 34.23 | 12.70 | 10.10 | 

| **Sthefanny:** TODO

> **TODO:** gráfico de barras (4 alvos × 3 máquinas).

**Observações preliminares (Jaryson):** em 1000³ o `fast` atinge ~24
GFLOPS, mas em 2000³/4000³ a vantagem sobre o `o3` cai — indício de
limitação por largura de banda de memória quando as matrizes excedem a
cache L3 (12 MiB), não por throughput computacional.

**Observações preliminares (Clara (AMD Ryzen 5 5600G)):** Em 1000³, a microarquitetura Zen 3 atinge um pico de **34,23 GFLOPS** no alvo `fast` (superando o `o3` de 22,40 GFLOPS graças às instruções AVX2 e FMA3). Contudo, à medida que o tamanho da matriz escala para 2000³ e 4000³, o desempenho cai para **12,70 GFLOPS** e **10,10 GFLOPS**. O mesmo fenómeno de afunilamento em memória ocorre quando o volume de dados excede a capacidade da cache L3 (16 MiB).

---

## 4. Dissecação do Código de Máquina

### 4.1 Máquina do Jaryson

Artefatos em `maquinas/Jaryson/asm/`:

- `asm_base_Jaryson.s` / `asm_fast_Jaryson.s` (objdump, sintaxe Intel)
- `asm_base_anotado_Jaryson.s` / `asm_fast_anotado_Jaryson.s` (GCC `-S -fverbose-asm`)

Evidências objetivas no binário `matmul_fast`:

- **38 instruções FMA** (`vfmadd132ps`, `vfmadd213ps`) no lugar dos
  pares `vmulps` + `vaddps`;
- **46 usos de registradores `ymm`** (AVX2, 8 floats por instrução);
- No `matmul_base`, **zero** instruções vetoriais: o laço interno opera
  escalar com acessos à pilha (`mov [rbp - offset], ...`).

#### Laço mais interno: `src/matmul.c:79` — `crow[j] += aik * brow[j];`

**`matmul_base` (`-O0 -g0`)** — `asm_base_anotado_Jaryson.s`, linhas 303–333:

```asm
mov   rax, QWORD PTR -240[rbp]      # recarrega j da pilha
lea   rdx, 0[0+rax*4]               # offset j*4 bytes
mov   rax, QWORD PTR -104[rbp]      # recarrega ponteiro crow da pilha
add   rax, rdx
movss xmm1, DWORD PTR [rax]         # lê crow[j]  (1 float)
mov   rax, QWORD PTR -240[rbp]      # recarrega j da pilha novamente
lea   rdx, 0[0+rax*4]
mov   rax, QWORD PTR -112[rbp]      # recarrega brow da pilha
add   rax, rdx
movss xmm0, DWORD PTR [rax]         # lê brow[j]  (1 float)
mulss xmm0, DWORD PTR -268[rbp]     # aik * brow[j] (aik lido da pilha)
addss xmm0, xmm1                    # + crow[j]
movss DWORD PTR [rax], xmm0         # grava 1 float
add   QWORD PTR -240[rbp], 1        # j++ (na pilha)
```

**`matmul_fast` (`-O3 -march=native -ffast-math -funroll-loops`)** —
`asm_fast_anotado_Jaryson.s`, linhas 313–344:

```asm
vmovups     ymm6, YMMWORD PTR [rdx]         # lê 8 floats de brow de uma vez
vfmadd213ps ymm6, ymm15, YMMWORD PTR [rax]  # crow[0:8] += aik * brow[0:8]
vmovups     YMMWORD PTR [rax], ymm6         # grava 8 floats de uma vez
# ... padrão repetido nos rótulos .L94, .L93, .L92, .L91, .L90, .L89
```

**Análise da ação do otimizador:**

1. **Pilha vs. registradores:** no `-O0`, cada iteração processa **1
   float** e realiza cerca de **8 acessos à memória** — `j`, `crow`,
   `brow` e `aik` são todos relidos da pilha (`[rbp - offset]`) a cada
   volta do laço. O `-O0` executa o código-fonte literalmente, sem manter
   valores em registradores.
2. **Vetorização AVX2:** no `-fast`, o corpo usa registradores `ymm`
   (`YMMWORD PTR` = 32 bytes = **8 floats por instrução**). O registrador
   `ymm15` contém o escalar `aik` replicado 8 vezes *broadcast*,
   carregado uma única vez por iteração do laço `k`.
3. **Fusão FMA:** `vfmadd213ps ymm6, ymm15, mem` computa
   `ymm6 = (ymm15 × mem) + ymm6` em **uma única instrução**, substituindo
   o par `mulss`/`addss` — metade da latência e o dobro de FLOPs por
   ciclo. Habilitada por `-march=native` (a CPU possui FMA3) em conjunto
   com `-ffast-math`, que relaxa a associatividade estrita de ponto
   flutuante.
4. **Desenrolamento:** os rótulos `.L89`–`.L94` repetem o
   mesmo corpo 6 vezes em sequência (efeito de `-funroll-loops`),
   amortizando o teste de parada do laço e mantendo o pipeline cheio.

**Conclusão quantitativa:** a mesma linha-fonte virou 13 instruções
escalares com ~8 acessos à pilha por float no `-O0`, e 3 instruções
processando 8 floats cada no `-fast`. Isso explica o salto medido de
**1,78 para 23,74 GFLOPS** em 1000³: ~8× pela vetorização AVX2, ganho
adicional pela fusão FMA e eliminação do overhead de controle pelo
unrolling.

### 4.2 Máquina da Clara

Artefactos gerados em `maquinas/Clara/asm/`:

- `asm_base_Clara.s` / `asm_fast_Clara.s` (objdump com sintaxe Intel)
- `asm_base_anotado_Clara.s` / `asm_fast_anotado_Clara.s` (GCC `-S -fverbose-asm`)

#### Evidências objetivas no binário `matmul_fast`:

- **Ajuste Microarquitetural:** O GCC identificou a arquitetura nativa como `-march=znver3` (microarquitetura AMD Zen 3).
- **Instruções Vetoriais e FMA:**
  - Uso intensivo dos registradores **YMM de 256 bits** (`ymm0`–`ymm15`), operando sobre **8 floats** simultaneamente (`YMMWORD PTR`).
  - Emissão de instruções Fused Multiply-Add da extensão FMA3 (`vfmadd213ps` e `vfmadd132ps`), fundindo as etapas de multiplicação e adição numa única instrução de hardware.
  - Carregamento e difusão do escalar `aik` com a instrução `vbroadcastss ymm5, xmm1`.
- **Comportamento em `matmul_base`:**
  - Ausência total de instruções SIMD vetoriais no laço principal.
  - Operações estritamente escalares em precisão simples (`movss`, `mulss`, `addss`), com constantes acessos à pilha (`[rbp - offset]`) a cada iteração.

---

#### Análise do laço mais interno (`src/matmul.c:79` — `crow[j] += aik * brow[j];`)

**`matmul_base` (`-O0`) — `asm_base_anotado_Clara.s` (Linhas 309–331):**

```asm
mov     rax, QWORD PTR -240[rbp]        # Recarrega o índice j da pilha
lea     rdx, 0[0+rax*4]                 # Calcula offset (j * 4 bytes)
mov     rax, QWORD PTR -104[rbp]        # Recarrega o ponteiro crow
add     rax, rdx
movss   xmm1, DWORD PTR [rax]           # Lê crow[j] (1 float)

mov     rax, QWORD PTR -240[rbp]        # Recarrega o índice j novamente
lea     rdx, 0[0+rax*4]                 # Calcula offset de brow (j * 4)
mov     rax, QWORD PTR -112[rbp]        # Recarrega o ponteiro base de 'brow' da pilha
add     rax, rdx                        # Soma ponteiro base + offset
movss   xmm0, DWORD PTR [rax]           # Lê brow[j] (1 float)

mulss   xmm0, DWORD PTR -268[rbp]       # aik * brow[j] (aik lido da pilha)
addss   xmm0, xmm1                      # crow[j] + (aik * brow[j])
movss   DWORD PTR [rax], xmm0           # Grava o resultado em crow[j]
add     QWORD PTR -240[rbp], 1          # j++ (atualiza o contador na pilha)

### 4.3 Máquina da Sthefanny

> TODO

---

## 5. Conclusão

> **TODO:** discussão cruzada do impacto de `-march=native` nas três
> microarquiteturas distintas e da relação E/S vs. computação.

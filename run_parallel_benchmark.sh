#!/usr/bin/env bash
#
# run_parallel_benchmark.sh - Protocolo experimental das variações de memória
# compartilhada (cache-aware e OpenMP) + referência serial (base).
#
# Uso:
#   ./run_parallel_benchmark.sh <integrante> [repeticoes] [tamanhos...]
#
# Exemplos:
#   ./run_parallel_benchmark.sh Jaryson                    # 35 reps, 1000 2000 4000
#   ./run_parallel_benchmark.sh Jaryson 35 1000 2000       # menos tamanhos
#   ./run_parallel_benchmark.sh Jaryson 5 512              # teste rápido
#
# O que faz:
#   1. Valida o integrante contra maquinas/
#   2. Compila os alvos (make matmul_base matmul_cache matmul_omp)
#   3. Gera matrizes A/B determinísticas (LCG seed 42/1337) e converte p/ .bin
#   4. Executa base/cache/omp x <repeticoes> (padrão 35), capturando o stdout
#   5. Verifica a corretude de cache/omp contra o resultado do base
#      (tolerância 1e-3, com amostragem por stride p/ matrizes grandes)
#   6. Grava maquinas/<integrante>/parallel_benchmark_<integrante>.csv
#   7. Ao final, sugere rodar tools/stats.py para média + IC 95%
#
# Nota: 35 repetições de `base` em 4000x4000 são caras (~1 min/repetição na
# máquina do Jaryson). Para a fase estatística, considere rodar com tamanhos
# menores (ex.: 1000 2000) para reduzir o tempo total.

set -euo pipefail

# ---------------------------------------------------------------- argumentos
ALUNO="${1:-}"
REPS="${2:-35}"
shift $(( $# > 0 ? 1 : 0 )) || true
shift $(( $# > 0 ? 1 : 0 )) || true
SIZES=("$@")
if [ "${#SIZES[@]}" -eq 0 ]; then
    SIZES=(1000 2000 4000)
fi

if [ -z "$ALUNO" ] || [ ! -d "maquinas/$ALUNO" ]; then
    echo "Uso: $0 <integrante> [repeticoes] [tamanhos...]" >&2
    echo "Integrantes disponiveis (pastas em maquinas/):" >&2
    ls maquinas/ >&2
    exit 1
fi

CSV_OUT="maquinas/$ALUNO/parallel_benchmark_$ALUNO.csv"
TOL="1e-3"

# ---------------------------------------------------------------- build
echo "== Compilando alvos (matmul_base, matmul_cache, matmul_omp) =="
make matmul_base matmul_cache matmul_omp

# Captura o BLOCK derivado do L2 (mesmo valor usado na compilação).
BLOCK_VAL=$(make help 2>/dev/null | sed -nE 's/.*BLOCK[[:space:]]*=[[:space:]]*([0-9]+).*/\1/p')
BLOCK_VAL="${BLOCK_VAL:-}"

# ------------------------------------------------------------- gerar matriz
DATA_DIR=".bench_par_data"
mkdir -p "$DATA_DIR"

gen_csv() {
    local d="$1" seed="$2" out="$3"
    awk -v n="$d" -v seed="$seed" 'BEGIN{
        s = seed;
        printf "%d,%d\n", n, n;
        for (i = 0; i < n; i++) {
            for (j = 0; j < n; j++) {
                s = (1103515245 * s + 12345) % 2147483648;
                v = (s / 2147483648.0) * 2.0 - 1.0;
                printf "%.6f%s", v, (j < n - 1 ? "," : "\n");
            }
        }
    }' > "$out"
}

check_csv() {
    local ref="$1" got="$2" stride="${3:-1}"
    awk -v tol="$TOL" -v stride="$stride" -F, '
        NR == FNR {
            if (FNR > 1 && (FNR - 2) % stride == 0)
                for (j = 1; j <= NF; j++) ref[FNR SUBSEP j] = $j
            next
        }
        FNR > 1 && (FNR - 2) % stride == 0 {
            for (j = 1; j <= NF; j++) {
                d = $j - ref[FNR SUBSEP j]; if (d < 0) d = -d;
                if (d > tol) { printf "DIVERGE em (%d,%d): %s vs %s\n", FNR-2, j-1, ref[FNR SUBSEP j], $j; exit 1 }
            }
        }' "$ref" "$got"
}

extract() { # $1=saída $2=campo
    echo "$1" | sed -E "s/.*$2: ([0-9.]+).*/\1/"
}

# ------------------------------------------------------------------ header
echo "maquina,variacao,M,K,N,rep,TEMPO_IO,TEMPO_COMP,TEMPO_COMM,GFLOPS,NP,THREADS,BLOCK" > "$CSV_OUT"
echo "== Gravando resultados em $CSV_OUT =="

for D in "${SIZES[@]}"; do
    echo ""
    echo "== Tamanho ${D}x${D} =="

    A_CSV="$DATA_DIR/A_${D}.csv"; A_BIN="$DATA_DIR/A_${D}.bin"
    B_CSV="$DATA_DIR/B_${D}.csv"; B_BIN="$DATA_DIR/B_${D}.bin"
    C_BIN="$DATA_DIR/C_${D}.bin"

    if [ ! -f "$A_BIN" ]; then
        echo "   gerando matrizes A e B (${D}x${D})..."
        gen_csv "$D" 42   "$A_CSV"
        gen_csv "$D" 1337 "$B_CSV"
        ./csv2bin "$A_CSV" "$A_BIN"
        ./csv2bin "$B_CSV" "$B_BIN"
        rm -f "$A_CSV" "$B_CSV"
    fi

    for alvo in base cache omp; do
        threads=""
        block=""
        [ "$alvo" = "cache" ] && block="$BLOCK_VAL"
        [ "$alvo" = "omp" ] && block="$BLOCK_VAL"
        for rep in $(seq 1 "$REPS"); do
            out=$(./"matmul_$alvo" "$A_BIN" "$B_BIN" "$C_BIN")
            t_io=$(extract "$out" TEMPO_IO)
            t_comp=$(extract "$out" TEMPO_COMP)
            gflops=$(extract "$out" GFLOPS)
            if [ "$alvo" = "omp" ]; then
                threads=$(extract "$out" THREADS)
            fi
            echo "$ALUNO,$alvo,$D,$D,$D,$rep,$t_io,$t_comp,,$gflops,,$threads,$block" >> "$CSV_OUT"
            printf '   %-6s rep %3d: %s\n' "$alvo" "$rep" "$out"
        done

        if [ "$alvo" = "base" ]; then
            ./bin2csv "$C_BIN" "$DATA_DIR/C_${D}_ref.csv"
        else
            local_stride=1
            [ "$D" -ge 2000 ] && local_stride=16
            ./bin2csv "$C_BIN" "$DATA_DIR/C_${D}_got.csv"
            if check_csv "$DATA_DIR/C_${D}_ref.csv" "$DATA_DIR/C_${D}_got.csv" "$local_stride"; then
                echo "   corretude $alvo vs base: OK (tol $TOL, stride $local_stride)"
            else
                echo "   ERRO: $alvo divergiu do base no tamanho $D" >&2
                exit 1
            fi
            rm -f "$DATA_DIR/C_${D}_got.csv"
        fi
    done
    rm -f "$DATA_DIR/C_${D}_ref.csv"
done

echo ""
echo "== Concluido =="
echo "   CSV: $CSV_OUT"
echo "   Estatistica (media + IC 95%):"
echo "     python3 tools/stats.py $CSV_OUT --group variacao,M,K,N --out maquinas/$ALUNO/stats_$ALUNO.csv"

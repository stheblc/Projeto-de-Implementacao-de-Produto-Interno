#!/usr/bin/env bash
#
# run_benchmark.sh - Protocolo experimental do trabalho pratico.
#
# Uso:
#   ./run_benchmark.sh <integrante> [repeticoes] [tamanhos...]
#
# Exemplos:
#   ./run_benchmark.sh Jaryson                 # 3 reps, tamanhos 1000 2000 4000
#   ./run_benchmark.sh Clara 5                 # 5 reps
#   ./run_benchmark.sh Sthefanny 1 512         # teste rapido com 512
#
# O que faz:
#   1. Valida o integrante contra as pastas existentes em maquinas/
#   2. Compila os 6 alvos (make all)
#   3. Gera matrizes A e B deterministicas (CSV) para cada tamanho D
#   4. Converte para o formato binario (csv2bin)
#   5. Executa matmul_{base,o2,o3,fast} x repeticoes, capturando o stdout
#      padronizado "TEMPO_IO: ... | TEMPO_COMP: ... | GFLOPS: ..."
#   6. Grava as linhas em maquinas/<integrante>/benchmark_<integrante>.csv
#   7. Confere a corretude de cada alvo contra o resultado do base
#      (tolerancia absoluta de 1e-3 por elemento)
#   8. Copia os 4 binarios do motor para maquinas/<integrante>/bin/
#
# O executavel matmul NAO sabe quem e o integrante: a identificacao e
# feita exclusivamente por este script, via argumento de linha de comando.

set -euo pipefail

# ---------------------------------------------------------------- argumentos
ALUNO="${1:-}"
REPS="${2:-3}"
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

CSV_OUT="maquinas/$ALUNO/benchmark_$ALUNO.csv"
BIN_OUT="maquinas/$ALUNO/bin"
TOL="1e-3"

# ---------------------------------------------------------------- build
echo "== Compilando alvos (make all) =="
make all

# ------------------------------------------------------- diretorio de dados
DATA_DIR=".bench_data"
mkdir -p "$DATA_DIR"

# ------------------------------------------------------------- gerar matriz
# Gera CSV DxD deterministico via LCG proprio (nao depende de srand do awk).
gen_csv() {
    local d="$1" seed="$2" out="$3"
    awk -v n="$d" -v seed="$seed" 'BEGIN{
        s = seed;
        printf "%d,%d\n", n, n;
        for (i = 0; i < n; i++) {
            for (j = 0; j < n; j++) {
                s = (1103515245 * s + 12345) % 2147483648;  # LCG glibc
                v = (s / 2147483648.0) * 2.0 - 1.0;         # [-1, 1)
                printf "%.6f%s", v, (j < n - 1 ? "," : "\n");
            }
        }
    }' > "$out"
}

# ---------------------------------------------------- verificacao numerica
# Compara dois CSVs de matriz com tolerancia absoluta; retorna 0 se ok.
# Para matrizes grandes, amostra 1 a cada <stride> linhas para nao
# esgotar a memoria (4000x4000 teria 16M de entradas no awk).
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

# ------------------------------------------------------------------ header
echo "maquina,alvo,M,K,N,rep,TEMPO_IO,TEMPO_COMP,GFLOPS" > "$CSV_OUT"
echo "== Gravando resultados em $CSV_OUT =="

# ------------------------------------------------------------------- loop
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
        rm -f "$A_CSV" "$B_CSV"   # economiza disco; CSV regeneravel
    fi

    for alvo in base o2 o3 fast; do
        for rep in $(seq 1 "$REPS"); do
            out=$(./"matmul_$alvo" "$A_BIN" "$B_BIN" "$C_BIN")
            t_io=$(echo "$out"   | sed -E 's/.*TEMPO_IO: ([0-9.]+).*/\1/')
            t_comp=$(echo "$out" | sed -E 's/.*TEMPO_COMP: ([0-9.]+).*/\1/')
            gflops=$(echo "$out" | sed -E 's/.*GFLOPS: ([0-9.]+).*/\1/')
            echo "$ALUNO,$alvo,$D,$D,$D,$rep,$t_io,$t_comp,$gflops" >> "$CSV_OUT"
            printf '   %-6s rep %d: %s\n' "$alvo" "$rep" "$out"
        done

        # Corretude: compara o ultimo resultado do alvo contra o do base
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

# -------------------------------------------------- copia binarios (secao 7)
echo ""
echo "== Copiando binarios para $BIN_OUT/ =="
cp matmul_base matmul_o2 matmul_o3 matmul_fast "$BIN_OUT/"

echo ""
echo "== Concluido =="
echo "   CSV:      $CSV_OUT"
echo "   Binarios: $BIN_OUT/{matmul_base,matmul_o2,matmul_o3,matmul_fast}"
echo "   Dados de matrizes mantidos em $DATA_DIR/ (remova quando quiser)"

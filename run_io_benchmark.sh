#!/usr/bin/env bash
#
# run_io_benchmark.sh - Protocolo de medicao de E/S (CSV vs. Binario)
# para a secao 2 do relatorio.
#
# Uso:
#   ./run_io_benchmark.sh <integrante> [repeticoes] [tamanhos...]
#
# Exemplos:
#   ./run_io_benchmark.sh Jaryson                 # 3 reps, tamanhos 1000 2000 4000
#   ./run_io_benchmark.sh Jaryson 1 512           # teste rapido com 512
#
# O que faz:
#   1. Valida o integrante contra as pastas existentes em maquinas/
#   2. Compila csv2bin/bin2csv instrumentados (make csv2bin bin2csv)
#   3. Gera matriz CSV DxD deterministica (mesmo LCG do run_benchmark.sh)
#   4. Para cada repeticao:
#      - csv2bin: captura TEMPO_LEITURA_CSV e TEMPO_ESCRITA_BIN
#      - bin2csv: captura TEMPO_LEITURA_BIN e TEMPO_ESCRITA_CSV
#   5. Grava as linhas em maquinas/<integrante>/io_benchmark_<integrante>.csv
#   6. Remove os CSVs grandes ao final (regeneraveis via gen_csv)
#
# Nota: mede-se a conversao de UMA matriz DxD por rodada (a mesma matriz
# A, seed 42 do benchmark principal). O TEMPO_IO do matmul soma duas
# leituras binarias (A e B) mais uma escrita (C), servindo como
# validacao cruzada de ordem de grandeza.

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

CSV_OUT="maquinas/$ALUNO/io_benchmark_$ALUNO.csv"

# ---------------------------------------------------------------- build
echo "== Compilando conversores (make csv2bin bin2csv) =="
make csv2bin bin2csv

# ------------------------------------------------------- diretorio de dados
DATA_DIR=".bench_io_data"
mkdir -p "$DATA_DIR"

# ------------------------------------------------------------- gerar matriz
# Mesmo LCG do run_benchmark.sh (seed 42 = matriz A), para que os dados
# medidos sejam identicos aos do benchmark de computacao.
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

# ------------------------------------------------------------------ header
echo "maquina,ordem,rep,leitura_csv,leitura_bin,escrita_csv,escrita_bin" > "$CSV_OUT"
echo "== Gravando resultados em $CSV_OUT =="

# ------------------------------------------------------------------- loop
for D in "${SIZES[@]}"; do
    echo ""
    echo "== Tamanho ${D}x${D} =="

    A_CSV="$DATA_DIR/A_${D}.csv"
    A_BIN="$DATA_DIR/A_${D}.bin"
    A_CSV_OUT="$DATA_DIR/A_${D}_roundtrip.csv"

    echo "   gerando matriz A (${D}x${D}) em CSV..."
    gen_csv "$D" 42 "$A_CSV"

    for rep in $(seq 1 "$REPS"); do
        out=$(./csv2bin "$A_CSV" "$A_BIN")
        t_leitura_csv=$(echo "$out" | sed -E 's/.*TEMPO_LEITURA_CSV: ([0-9.]+).*/\1/')
        t_escrita_bin=$(echo "$out" | sed -E 's/.*TEMPO_ESCRITA_BIN: ([0-9.]+).*/\1/')

        out=$(./bin2csv "$A_BIN" "$A_CSV_OUT")
        t_leitura_bin=$(echo "$out" | sed -E 's/.*TEMPO_LEITURA_BIN: ([0-9.]+).*/\1/')
        t_escrita_csv=$(echo "$out" | sed -E 's/.*TEMPO_ESCRITA_CSV: ([0-9.]+).*/\1/')

        echo "$ALUNO,$D,$rep,$t_leitura_csv,$t_leitura_bin,$t_escrita_csv,$t_escrita_bin" >> "$CSV_OUT"
        printf '   rep %d: leitura_csv=%s leitura_bin=%s escrita_csv=%s escrita_bin=%s\n' \
               "$rep" "$t_leitura_csv" "$t_leitura_bin" "$t_escrita_csv" "$t_escrita_bin"
    done

    rm -f "$A_CSV" "$A_BIN" "$A_CSV_OUT"   # economiza disco; regeneravel
done

echo ""
echo "== Concluido =="
echo "   CSV: $CSV_OUT"

#!/usr/bin/env bash
#
# run_mpi_benchmark.sh - Protocolo experimental da variação OpenMPI.
#
# Uso:
#   ./run_mpi_benchmark.sh <integrante> [repeticoes] [tamanhos...] [np]
#   ./run_mpi_benchmark.sh <integrante> 35 1000 2000 4000 4 --hostfile hostfile
#
# O que faz:
#   1. Valida o integrante contra maquinas/
#   2. Compila (make matmul_base matmul_mpi)
#   3. Gera matrizes A/B determinísticas (LCG seed 42/1337) e converte p/ .bin
#   4. Roda matmul_base 1x p/ gerar resultado de referência
#   5. Executa matmul_mpi com mpirun (single-node ou via --hostfile) x reps
#   6. Verifica corretude da solução MPI contra o base (tol 1e-3, stride)
#   7. Grava maquinas/<integrante>/mpi_benchmark_<integrante>.csv
#
# Para múltiplos hospedeiros (>= 3 hosts / VMs), use --hostfile com um arquivo
# no formato do OpenMPI (uma linha por host: "<host> slots=N"). Os binários e
# os arquivos .bin devem estar acessíveis em todos os nós (partilha via NFS ou
# cópia idêntica). Ver docs/mpi_setup.md.

set -euo pipefail

# ---------------------------------------------------------------- argumentos
ALUNO="${1:-}"
REPS="${2:-35}"
shift $(( $# > 0 ? 1 : 0 )) || true
shift $(( $# > 0 ? 1 : 0 )) || true
SIZES=()
HOSTFILE=""
while [ $# -gt 0 ]; do
    case "$1" in
        --hostfile) HOSTFILE="$2"; shift 2 ;;
        *) SIZES+=("$1"); shift ;;
    esac
done
if [ "${#SIZES[@]}" -eq 0 ]; then
    SIZES=(1000 2000 4000)
fi

# NP é uma lista de números de processos (p/ estudo de escalabilidade):
#   NP_MPI="1 2 4 8" ./run_mpi_benchmark.sh Jaryson 35 1000 2000
NP_LIST="${NP_MPI:-4}"
read -r -a NPARR <<< "$NP_LIST"

if [ -z "$ALUNO" ] || [ ! -d "maquinas/$ALUNO" ]; then
    echo "Uso: $0 <integrante> [repeticoes] [tamanhos...] [--hostfile <file>]" >&2
    echo "Integrantes disponiveis (pastas em maquinas/):" >&2
    ls maquinas/ >&2
    exit 1
fi

CSV_OUT="maquinas/$ALUNO/mpi_benchmark_$ALUNO.csv"
TOL="1e-3"

# ---------------------------------------------------------------- build
echo "== Compilando alvos (matmul_base, matmul_mpi) =="
make matmul_base matmul_mpi

BLOCK_VAL=$(make help 2>/dev/null | sed -nE 's/.*BLOCK[[:space:]]*=[[:space:]]*([0-9]+).*/\1/p')
BLOCK_VAL="${BLOCK_VAL:-}"

# ------------------------------------------------------------- gerar matriz
DATA_DIR=".bench_mpi_data"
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

extract() { echo "$1" | sed -E "s/.*$2: ([0-9.]+).*/\1/"; }

# ------------------------------------------------------------------ header
echo "maquina,variacao,M,K,N,rep,TEMPO_IO,TEMPO_COMP,TEMPO_COMM,GFLOPS,NP,THREADS,BLOCK" > "$CSV_OUT"
echo "== Gravando resultados em $CSV_OUT (NP=${NP_LIST}) =="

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

    # Referência serial uma única vez por tamanho
    ./matmul_base "$A_BIN" "$B_BIN" "$C_BIN" > /dev/null
    ./bin2csv "$C_BIN" "$DATA_DIR/C_${D}_ref.csv"

    for NP in "${NPARR[@]}"; do
        echo "-- NP=$NP --"
        MPIRUN=(mpirun)
        if [ -n "$HOSTFILE" ]; then
            MPIRUN+=(--hostfile "$HOSTFILE")
        else
            MPIRUN+=(--oversubscribe)
        fi
        MPIRUN+=(-np "$NP")

        for rep in $(seq 1 "$REPS"); do
            out=$("${MPIRUN[@]}" ./matmul_mpi "$A_BIN" "$B_BIN" "$C_BIN")
            t_io=$(extract "$out" TEMPO_IO)
            t_comp=$(extract "$out" TEMPO_COMP)
            t_comm=$(extract "$out" TEMPO_COMM)
            gflops=$(extract "$out" GFLOPS)
            np_out=$(extract "$out" NP)
            echo "$ALUNO,mpi,$D,$D,$D,$rep,$t_io,$t_comp,$t_comm,$gflops,$np_out,,$BLOCK_VAL" >> "$CSV_OUT"
            printf '   rep %3d: %s\n' "$rep" "$out"
        done

        # Corretude
        local_stride=1
        [ "$D" -ge 2000 ] && local_stride=16
        ./bin2csv "$C_BIN" "$DATA_DIR/C_${D}_got.csv"
        if check_csv "$DATA_DIR/C_${D}_ref.csv" "$DATA_DIR/C_${D}_got.csv" "$local_stride"; then
            echo "   corretude mpi vs base (NP=$NP): OK (tol $TOL, stride $local_stride)"
        else
            echo "   ERRO: mpi divergiu do base no tamanho $D (NP=$NP)" >&2
            exit 1
        fi
        rm -f "$DATA_DIR/C_${D}_got.csv"
    done
    rm -f "$DATA_DIR/C_${D}_ref.csv"
done

echo ""
echo "== Concluido =="
echo "   CSV: $CSV_OUT"
echo "   Estatistica (media + IC 95%, agrupando por NP):"
echo "     python3 tools/stats.py $CSV_OUT --group variacao,M,K,N,NP --out maquinas/$ALUNO/stats_mpi_$ALUNO.csv"

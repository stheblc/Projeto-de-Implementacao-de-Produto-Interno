#!/usr/bin/env bash
#
# deploy_mpi3.sh - Sobe um cluster de 3 hospedeiros (containers) com OpenMPI
# e executa o benchmark distribuído do matmul_mpi.
#
# Cada container é um "nó" de rede independente (OpenMPI + SSH sem senha),
# compartilhando o mesmo /workspace (mesmo binário e mesmas matrizes em todos
# os nós). Rodar A PARTIR DA RAIZ DO REPOSITÓRIO, dentro do WSL:
#
#   bash docker/deploy_mpi3.sh
#
# Resultados gravados em maquinas/Jaryson/mpi3_hosts_Jaryson.csv.
#
# Variáveis de ambiente opcionais:
#   REPS      número de repetições (padrão 35)
#   SIZES     lista de tamanhos (padrão "1000 2000")
#   NP_LIST   lista de nº de processos (padrão "3 6")

set -euo pipefail

REPO="${REPO:-$(pwd)}"
REPS="${REPS:-35}"
SIZES=(${SIZES:-1000 2000})
NP_LIST=(${NP_LIST:-3 6})

IMG="mpi3nodes"
NET="mpi3net"
WORK="${TMPDIR:-/tmp}/mpi3"

echo "== 0. Preparando diretório de trabalho $WORK =="
rm -rf "$WORK"
mkdir -p "$WORK/context" "$WORK/workspace/data" "$WORK/workspace/src"

cp "$REPO/docker/Dockerfile" "$WORK/context/Dockerfile"
cp "$REPO/src/matmul_mpi.c" "$REPO/src/matrix.c" "$REPO/src/matrix.h" "$REPO/src/kernel.h" "$WORK/workspace/src/"

echo "== 1. Construindo imagem $IMG =="
docker build -q -t "$IMG" "$WORK/context"

echo "== 2. Criando rede e subindo node1/node2/node3 =="
docker network create "$NET" >/dev/null 2>&1 || true
for n in node1 node2 node3; do
    docker rm -f "$n" >/dev/null 2>&1 || true
    docker run -d --name "$n" --hostname "$n" --network "$NET" \
        -v "$WORK/workspace:/workspace" \
        "$IMG" sh -c 'mkdir -p /run/sshd && exec /usr/sbin/sshd -D' >/dev/null
done

echo "== 3. Aguardando SSH cross-node =="
for i in $(seq 1 30); do
    if docker exec node1 sh -c 'ssh -o BatchMode=yes -o ConnectTimeout=2 ubuntu@node2 hostname && ssh -o BatchMode=yes -o ConnectTimeout=2 ubuntu@node3 hostname' >/dev/null 2>&1; then
        echo "   SSH OK (iteração $i)"
        break
    fi
    sleep 1
done
docker exec -u ubuntu node1 sh -c 'ssh -o BatchMode=yes ubuntu@node2 hostname && ssh -o BatchMode=yes ubuntu@node3 hostname'

echo "== 4. Compilando matmul_mpi dentro do node1 =="
docker exec -u ubuntu -e HOME=/home/ubuntu -w /workspace node1 sh -c \
    'mpicc -O3 -march=native -DBLOCK=232 -o matmul_mpi src/matmul_mpi.c src/matrix.c'

echo "== 5. Copiando matrizes + referência (base -O0) =="
for D in "${SIZES[@]}"; do
    cp "$REPO/.bench_mpi_data/A_${D}.bin" "$WORK/workspace/data/"
    cp "$REPO/.bench_mpi_data/B_${D}.bin" "$WORK/workspace/data/"
    "$REPO/matmul_base" \
        "$WORK/workspace/data/A_${D}.bin" "$WORK/workspace/data/B_${D}.bin" \
        "$WORK/workspace/data/Cref_${D}.bin" >/dev/null
done

echo "== 6. Benchmark multi-hospedeiro ($REPS reps) =="
CSV="$WORK/workspace/mpi3_hosts.csv"
echo "maquina,variacao,M,K,N,rep,TEMPO_IO,TEMPO_COMP,TEMPO_COMM,GFLOPS,NP,THREADS,BLOCK" > "$CSV"
for NP in "${NP_LIST[@]}"; do
    SLOTS=$(( (NP + 2) / 3 ))
    HF="$WORK/workspace/hostfile_$NP"
    printf 'node1 slots=%d\nnode2 slots=%d\nnode3 slots=%d\n' "$SLOTS" "$SLOTS" "$SLOTS" > "$HF"
    for D in "${SIZES[@]}"; do
        for rep in $(seq 1 "$REPS"); do
            out=$(docker exec -u ubuntu -e HOME=/home/ubuntu -w /workspace node1 \
                mpirun --oversubscribe --hostfile "/workspace/hostfile_$NP" \
                /workspace/matmul_mpi "/workspace/data/A_${D}.bin" \
                "/workspace/data/B_${D}.bin" "/workspace/data/C_${D}.bin")
            ti=$(echo "$out" | sed -E 's/.*TEMPO_IO: ([0-9.]+).*/\1/')
            tc=$(echo "$out" | sed -E 's/.*TEMPO_COMP: ([0-9.]+).*/\1/')
            tx=$(echo "$out" | sed -E 's/.*TEMPO_COMM: ([0-9.]+).*/\1/')
            gf=$(echo "$out" | sed -E 's/.*GFLOPS: ([0-9.]+).*/\1/')
            npo=$(echo "$out" | sed -E 's/.*NP: ([0-9]+).*/\1/')
            echo "Jaryson,mpi3,$D,$D,$D,$rep,$ti,$tc,$tx,$gf,$npo,,," >> "$CSV"
            if [ $((rep % 7)) -eq 0 ]; then
                echo "   NP=$NP D=$D rep=$rep: $out"
            fi
        done
    done
done

echo "== 7. Corretude (tolerância 1e-3 vs base; -march=native usa FMA) =="
for D in "${SIZES[@]}"; do
    "$REPO/bin2csv" "$WORK/workspace/data/C_${D}.bin" "$WORK/workspace/data/Cmpi_${D}.csv" >/dev/null
    "$REPO/bin2csv" "$WORK/workspace/data/Cref_${D}.bin" "$WORK/workspace/data/Cref_${D}.csv" >/dev/null
    if awk -v tol=1e-3 -F, '
        NR==FNR { for (j=1;j<=NF;j++) r[FNR SUBSEP j]=$j; next }
        { for (j=1;j<=NF;j++) { d=$j-r[FNR SUBSEP j]; if(d<0)d=-d; if(d>tol) exit 1 } }
    ' "$WORK/workspace/data/Cref_${D}.csv" "$WORK/workspace/data/Cmpi_${D}.csv"; then
        echo "   D=$D: OK (tol 1e-3)"
    else
        echo "   D=$D: DIVERGIU (> 1e-3)"
    fi
done

echo "== 8. Copiando resultados para o repositório =="
cp "$CSV" "$REPO/maquinas/Jaryson/mpi3_hosts_Jaryson.csv"
echo "RESULTADO: $REPO/maquinas/Jaryson/mpi3_hosts_Jaryson.csv"
echo "(cluster de teste deixado de pé; derrube com: docker rm -f node1 node2 node3)"

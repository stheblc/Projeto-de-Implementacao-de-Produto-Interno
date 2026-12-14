# Guia de configuração — OpenMPI em múltiplos hospedeiros (Variação 3)

Este guia descreve como preparar **pelo menos 3 hospedeiros** (máquinas
físicas ou VMs) para executar a variação OpenMPI (`matmul_mpi`) e reproduzir
o benchmark distribuído.

## 0. Atalho: cluster de teste com Docker (3 nós)

Para reproduzir imediatamente o cenário de 3 hospedeiros usado no relatório:

```bash
# dentro do WSL, na raiz do repositório
bash docker/deploy_mpi3.sh
```

O script constrói a imagem `mpi3nodes` (`docker/Dockerfile`: Ubuntu + OpenMPI +
SSH sem senha), sobe `node1/node2/node3` numa rede própria, compila o
`matmul_mpi` dentro do nó 1 e executa o benchmark (35 repetições, NP=3 e NP=6).
Resultados em `maquinas/<integrante>/mpi3_hosts_<integrante>.csv`; a corretude
é verificada contra `matmul_base` (tol 1e-3).

Derrubar o cluster ao final: `docker rm -f node1 node2 node3`.

## 1. Pré-requisito em cada nó

Instale o compilador e o OpenMPI em **todos** os nós:

```bash
sudo apt-get update
sudo apt-get install -y build-essential openmpi-bin libopenmpi-dev
```

Confirme a versão e que todos os nós usam a **mesma versão** de OpenMPI
(importante para compatibilidade ABI):

```bash
mpicc --version
mpirun --version
```

## 2. Rede e resolução de nomes

Os nós devem se enxergar por nome/IP. Em cada nó, verifique com:

```bash
hostname
ip a
ping -c 1 <ip-do-outro-no>
```

Alternativamente, adicione os IPs em `/etc/hosts` de cada nó (exemplo):

```
192.168.56.101   node1
192.168.56.102   node2
192.168.56.103   node3
```

## 3. Usuário comum e SSH sem senha

O `mpirun` dispara processos remotos via SSH. Crie o **mesmo usuário** (mesmo
UID) em todos os nós e configure login sem senha do nó mestre (node1) para os
demais:

```bash
# no nó mestre (node1)
ssh-keygen -t ed25519 -N '' -f ~/.ssh/id_ed25519
ssh-copy-id aluno@node2
ssh-copy-id aluno@node3
```

Teste (deve entrar sem pedir senha):

```bash
ssh aluno@node2 hostname
ssh aluno@node3 hostname
```

## 4. Dados e binário acessíveis em todos os nós

Por simplicidade, use um **caminho idêntico** em todos os nós. Duas opções
equivalentes:

- **NFS:** exporte o diretório do projeto no mestre e monte-o nos demais no
  mesmo ponto (ex.: `/home/aluno/matmul`);
- **Cópia síncrona:** copie o `matmul_mpi` e os arquivos `.bin` para o mesmo
  caminho em cada nó.

```bash
# exemplo de sincronização manual (executado do node1)
scp matmul_mpi aluno@node2:/home/aluno/matmul/
scp .bench_mpi_data/*.bin aluno@node2:/home/aluno/matmul/.bench_mpi_data/
```

## 5. Hostfile

Crie um `hostfile` (veja `hostfile.example`) com uma linha por nó e o número
de slots desejado:

```
node1 slots=4
node2 slots=4
node3 slots=4
```

## 6. Execução do benchmark distribuído

No nó mestre, na raiz do repositório:

```bash
./run_mpi_benchmark.sh Jaryson 35 1000 2000 4000 --hostfile hostfile
```

`NP` (total de processos) é controlado pela variável `NP_MPI`:

```bash
NP_MPI=8 ./run_mpi_benchmark.sh Jaryson 35 1000 2000 --hostfile hostfile
```

O resultado gravado em `maquinas/<integrante>/mpi_benchmark_<integrante>.csv`
registra o `NP` de cada medição; a estatística (média + IC 95%) pode ser
obtida com:

```bash
python3 tools/stats.py maquinas/Jaryson/mpi_benchmark_Jaryson.csv \
    --group variacao,M,K,N,NP --out maquinas/Jaryson/stats_mpi_Jaryson.csv
```

## 7. Teste rápido local (sem cluster)

Para validar o código em uma única máquina (WSL) antes de usar o cluster:

```bash
mpirun -np 4 ./matmul_mpi A.bin B.bin C.bin
```

## 8. Solução de problemas comuns

- **`Host key verification failed`:** rode `ssh-copy-id` para cada nó.
- **`There are not enough slots available in the system`:** reduza o `NP` ou
  use `mpirun --oversubscribe -np N ...` em testes locais.
- **Resultados divergentes entre nós:** verifique que todos os nós leem o
  **mesmo** `.bin` (ponto de montagem/cópia idêntica).
- **`ORTE daemon failed` / timeouts:** confirme firewall liberado
  (`sudo ufw allow 22/tcp`) e resolução de nomes ok.

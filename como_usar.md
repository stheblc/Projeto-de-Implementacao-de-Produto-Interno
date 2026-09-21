# Como Usar

Guia rápido de execução do projeto. Especificação completa em
`docs/Projeto_Implementacao_Produto_Interno.md`.

## Pré-requisito

Linux (nativo ou WSL) com compilador:

```bash
sudo apt-get install -y build-essential
```

## Execução correta

Cada integrante executa no **próprio computador**, na raiz do repositório:

```bash
# 1. Compilar tudo
make all

# 2. Rodar o benchmark informando o PRÓPRIO nome (Eu ja executei no meu, entao seria algo como:  ./run_benchmark.sh Jaryson, ou Clara, depende de quem ta rodando. mas deve se executado EXATAMENTE o mesmo nome das pastas, caso contrario, o algoritmo gera um erro.)
./run_benchmark.sh <integrante>
```
<!-- Conforme explicado acima -->
Onde `<integrante>` é exatamente o nome da pasta em `maquinas/`:  


| Integrante | Comando |
|---|---|
| Clara | `./run_benchmark.sh Clara` |
| Jaryson | `./run_benchmark.sh Jaryson` |
| Sthefanny | `./run_benchmark.sh Sthefanny` |

O script já faz tudo: compila, gera as matrizes, executa os 4 níveis de
otimização (`base`, `o2`, `o3`, `fast`), verifica a corretude dos
resultados, grava `maquinas/<integrante>/benchmark_<integrante>.csv` e
copia os binários para `maquinas/<integrante>/bin/`.

Opcionalmente: `./run_benchmark.sh <integrante> <repeticoes> <tamanhos...>`
(padrão: 3 repetições, tamanhos 1000 2000 4000).

## 3. Coletar specs e assembly da máquina

Ainda no próprio computador:

```bash
# Specs
lscpu > maquinas/<integrante>/specs/cpu_info_<integrante>.txt
lscpu -C >> maquinas/<integrante>/specs/cpu_info_<integrante>.txt
free -h > maquinas/<integrante>/specs/ram_info_<integrante>.txt
gcc --version > maquinas/<integrante>/specs/gcc_info_<integrante>.txt

# Assembly
objdump -d -M intel -S matmul_base > maquinas/<integrante>/asm/asm_base_<integrante>.s
objdump -d -M intel -S matmul_fast > maquinas/<integrante>/asm/asm_fast_<integrante>.s
gcc -O0 -S -masm=intel -fverbose-asm src/matmul.c -o maquinas/<integrante>/asm/asm_base_anotado_<integrante>.s
gcc -O3 -march=native -ffast-math -funroll-loops -S -masm=intel -fverbose-asm src/matmul.c -o maquinas/<integrante>/asm/asm_fast_anotado_<integrante>.s
```

## 4. Commitar os artefatos gerados

```bash
git add maquinas/<integrante>/
git commit -m "chore: adicionar artefatos da maquina do <integrante>"
git push
```

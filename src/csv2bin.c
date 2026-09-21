/**
 * csv2bin.c - Utilitário de conversão CSV -> BIN
 *
 * Formato CSV (docs/Projeto_Implementacao_Produto_Interno.md:20-25):
 *   Linha 1: M,N
 *   Linhas 2..M+1: N floats com %.6f separados por vírgula, sem espaços
 *
 * Formato BIN (docs/Projeto_Implementacao_Produto_Interno.md:27-37):
 *   Header 16 bytes: uint64_t M (bytes 0-7) + uint64_t N (bytes 8-15) little-endian
 *   Payload M*N*4 bytes: floats IEEE754 row-major
 *
 * Uso: ./csv2bin <entrada.csv> <saida.bin>
 * Requisito: escrita preferencialmente em única chamada fwrite
 *
 * TODO: implementar - arquivo estrutura criado, lógica pendente
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

int main(int argc, char *argv[]) {
    if (argc != 3) {
        fprintf(stderr, "Uso: %s <entrada.csv> <saida.bin>\n", argv[0]);
        return 1;
    }
    // TODO: implementar leitura CSV, alocação contígua e fwrite
    fprintf(stderr, "csv2bin: não implementado ainda\n");
    return 1;
}

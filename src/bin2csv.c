/**
 * bin2csv.c - Utilitário de conversão BIN -> CSV
 *
 * Formato BIN (docs/Projeto_Implementacao_Produto_Interno.md:27-37):
 *   Header 16 bytes: uint64_t M + uint64_t N
 *   Payload M*N*4 bytes: floats row-major
 *
 * Formato CSV (docs/Projeto_Implementacao_Produto_Interno.md:20-25):
 *   Linha 1: M,N
 *   Linhas seguintes: N floats com %.6f separados por vírgula
 *
 * Uso: ./bin2csv <entrada.bin> <saida.csv>
 * Requisito: leitura do header 16 bytes + fread do bloco contíguo
 *
 * TODO: implementar - arquivo estrutura criado, lógica pendente
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

int main(int argc, char *argv[]) {
    if (argc != 3) {
        fprintf(stderr, "Uso: %s <entrada.bin> <saida.csv>\n", argv[0]);
        return 1;
    }
    // TODO: implementar leitura BIN e exportação CSV
    fprintf(stderr, "bin2csv: não implementado ainda\n");
    return 1;
}

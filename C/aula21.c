/*
Programa: ESTRUTURA DE CONTROLE CONDICIONAL - Aula 21
if de via única, sem else explícito, com variáveis
Ambiente: Lubuntu / VS Code 
*/
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
int main(void){
    srand((unsigned int)time(NULL));    // cast explícito: time_t -> unsigned int
    const int K = rand() % 9 + 1;
    int palpite;
    int acertou;    
    char buf[32];
    const char *ptr;    // Com const, a escrita no literal apontado (somente leitura), ex.: ptr[0]='X', é barrada pelo compilador

    printf("D E S A F I O \n");
    printf("Adivinhe o valor da constante K (1-9): ");

    if(scanf("%d", &palpite) != 1){ // só com scanf("%d", &palpite); o retorno (itens lidos) não é testado, palpite pode ficar com lixo
        printf("\nEntrada inválida! Considerando palpite = 0.\n");
        palpite = 0;    // evita saída prematura de main com return 1 (ou qualquer valor)
    }

    printf("Seu palpite: %d\n", palpite);

    // ------------------------------------------------------
    printf("\nForma 1: array, sem variável de teste\n");
    snprintf(buf, sizeof buf, "Quase!");
    if(palpite == K){   
        snprintf(buf, sizeof buf, "Acertou!");
    }
    printf("%s Era %d.\n", buf, K);

    printf("\nForma 2: ponteiro, sem variável de teste\n");
    ptr = "Quase!";
    if(palpite == K){
        ptr = "Acertou!";
    }
    printf("%s Era %d.\n", ptr, K);
   
    // ------------------------------------------------------
    printf("\nForma 3: array, teste atribuído dentro de if\n");
    snprintf(buf, sizeof buf, "Quase!");
    if((acertou = (palpite == K))){ // atribuição intencional evita aviso do compilador
        snprintf(buf, sizeof buf, "Acertou!");
    }
    printf("%s Era %d. (palpite == K) = %d\n", buf, K, acertou);

    printf("\nForma 4: ponteiro, teste atribuído dentro de if\n");
    ptr = "Quase!";
    if((acertou = (palpite == K))){ // idem à forma 3
        ptr = "Acertou!";
    }
    printf("%s Era %d. (palpite == K) = %d\n", ptr, K, acertou);

    // ------------------------------------------------------
    printf("\nForma 5: array, teste atribuído antes de if\n");
    acertou = (palpite == K);
    snprintf(buf, sizeof buf, "Quase!");
    if(acertou){
        snprintf(buf, sizeof buf, "Acertou!");
    }
    printf("%s Era %d. (palpite == K) = %d\n", buf, K, acertou);

    printf("\nForma 6: ponteiro, teste atribuído antes de if\n");
    acertou = (palpite == K);
    ptr = "Quase!";
    if(acertou){
        ptr = "Acertou!";
    }
    printf("%s Era %d. (palpite == K) = %d\n", ptr, K, acertou);

    return 0;
}
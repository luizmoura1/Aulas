/*
Programa: ESTRUTURA DE CONTROLE CONDICIONAL - Aula 23
if e switch de via dupla e múltipla, com else e if else, sem variáveis string 
*/
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
int main(void){
    srand((unsigned int)time(NULL));    // cast explícito: time_t -> unsigned int
    const int K = rand() % 9 + 1;
    int palpite;    

    printf("D E S A F I O \n");
    printf("Adivinhe o valor da constante K (1-9): ");

    if(scanf("%d", &palpite) != 1){
        printf("\nEntrada inválida! Considerando palpite = 0.\n");
        palpite = 0;
    }

    printf("Seu palpite: %d\n", palpite);


    // ------------------------------------------------------
    printf("\nForma 1: if de via dupla inline:\n");
    if(palpite == K) printf("Acertou! Era %d.\n", K); else printf("Quase! Era %d.\n", K); 
    
    printf("\nForma 2: if de via dupla:\n");
    if(palpite == K) {
        printf("Acertou! Era %d.\n", K);
    } else {
        printf("Quase! Era %d.\n", K);
    } 
 
    // ------------------------------------------------------
    printf("\nForma 3: if de via múltipla inline:\n");
    if(palpite == K) printf("Acertou! Era %d.\n", K); else if (palpite > K) printf("Passou! Era %d.\n", K); else printf("Faltou! Era %d.\n", K); 
    
    printf("\nForma 4: if de via múltipla:\n");
    if(palpite == K) {
        printf("Acertou! Era %d.\n", K);
    } else if(palpite > K){
        printf("Passou! Era %d.\n", K);
    } else {
        printf("Faltou! Era %d.\n", K);
    }
 
    // ------------------------------------------------------   
    printf("\nForma 5: switch de via dupla:\n");
    switch(palpite == K) { 
        case 1: 
            printf("Acertou! Era %d.\n", K); break; 
        case 0: 
            printf("Quase! Era %d.\n", K);  // default:
    } 
 
    // ------------------------------------------------------ 
    printf("\nForma 6: switch de via múltipla:\n");
    switch(palpite == K) {
        case 1: 
            printf("Acertou! Era %d.\n", K); break;
        case 0: if(palpite > K){             // default:     
                    printf("Passou! Era %d.\n", K); break;
                } 
                printf("Faltou! Era %d.\n", K);
    }
 
    // ------------------------------------------------------   
    printf("\nForma 7: switch de via dupla com default e if interno:\n");
    switch(palpite) { 
        default: if(palpite == K) {
            printf("Acertou! Era %d.\n", K); break;
        } 
        printf("Quase! Era %d.\n", K);
    } 
 
    return 0;
}
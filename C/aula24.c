/*
Programa: Seleção indireta por tabela de consulta - Aula 24
* Observação: não usa estrutura condicional (if/switch) para escolher a mensagem;
*              usa o resultado (0 ou 1) da comparação (palpite == K) para indexar um array (tabela)  
*/
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <stdbool.h>    //para evitar erro de compilação em C99, C11 e C17 (que precisam da definição explícita de true e false)
int main(void){
    srand((unsigned int)time(NULL));
    const int K = rand() % 9 + 1;
    int palpite;
    const char *ptr_seq[] = {"Errou!", "Acertou!"}; //inicializadores sequenciais (índices implícitos)   
    const char *ptr_des[] = {[false]="Errou!", [true]="Acertou!"}; //inicializadores designados (índices explícitos)   

    printf("D E S A F I O \n");
    printf("Adivinhe o valor da constante K (1-9): ");

    if(scanf("%d", &palpite) != 1){
        printf("\nEntrada inválida! Considerando palpite = 0.\n");
        palpite = 0;
    }

    printf("Seu palpite: %d\n", palpite);

    printf("\nForma 1: array nomeado de ponteiros para string\n");
    printf("%s Era %d.\n", ptr_seq[palpite == K], K);

    printf("\nForma 2: array anônimo de ponteiros para string (literal composto)\n");
    printf("%s Era %d.\n", ((const char *[]){"Errou!", "Acertou!"})[palpite == K], K);

    printf("\nForma 3: array nomeado de ponteiros para string com índices designados\n");
    printf("%s Era %d.\n", ptr_des[palpite == K], K);

    printf("\nForma 4: array anônimo de ponteiros para string (literal composto)\n");
    printf("%s Era %d.\n", ((const char *[]){[false]="Errou!", [true]="Acertou!"})[palpite == K], K);

    return 0;
}
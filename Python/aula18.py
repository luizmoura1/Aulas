#!/usr/bin/env python3
#Programa: Explorando match com inteiros - Aula 18 (Python)
#Tabela resumo
#pattern    match       bind    as subpattern   guard       case block
#literal    se ==/is                            True/False  se guard True

print("1) subject e pattern: literal numérico inteiro positivo")

match 1:
    case 2 | 2 | 3:
        print("não casa, não executa") #pass
    case 1 | 1 if False:
        print("casa especificamente, mas guarda impede execução")
    case 1 | 1:
        print("casa especificamente")
    case 1 | 1 if True:
        print("casa especificamente, com guarda")

#!/usr/bin/env python3
#Programa: Explorando match com inteiros - Aula 18 (Python)
#Tabela resumo
#pattern    match       bind    as subpattern   guard       case block
#literal    se ==/is    não     sim             True/False  se guard True
#wildcard   sempre      não     sim             True/False  se guard True     
#variável

print("1) subject e pattern: literal numérico inteiro positivo")
K = 500
match 1:
    case _ as K if False:
        print("casa especificamente, mas guarda impede execução")
    case _ as K if True:
        print("casa especificamente, com guarda")
    case _ as K:
        print("casa")
print(f"K = {K}")    #print("K = ", K)



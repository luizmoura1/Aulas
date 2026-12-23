#!/usr/bin/env python3
#Programa: Explorando match com inteiros - Aula 18 (Python)
#Tabela resumo
#pattern    match       bind    as subpattern   guard       case block
#literal    se ==/is    não     sim             True/False  se guard True
#wildcard
#variável

print("1) subject e pattern: literal numérico inteiro positivo")
value = 500
match 1:
    case 2 | 3 as value:
        print("não casa, não executa") #pass
    case 1 as value if False:
        print("casa especificamente, mas guarda impede execução")
    case 1 as value:
        print("casa especificamente")
    case 1 as value if True:
        print("casa especificamente, com guarda")
print("value = ", value)
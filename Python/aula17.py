#!/usr/bin/env python3
#Programa: Estrutura de controle condicional - Aula 17 (Python)
#if e match de via múltipla, sem decisão baseada em variável string
#Ambiente: Lubuntu / VS Code
import random
K = random.randint(1,9)

print("DESAFIO")
x = input("Adivinhe o valor da constante K (1-9): ")
palpite = int(x) if x.isdecimal() else 0

print(f"Seu palpite: {x}\n")

print("IF")
print("1) if simples:")
if palpite == K:
    print(f"Acertou! Era {K}.")
elif palpite > K:
    print(f"Passou! Era {K}.");
else:
    print(f"Faltou! Era {K}.")

print("\n2) if com walrus:")
if certo := palpite == K:
    print(f"{certo}: Acertou! Era {K}.")
elif palpite > K:
    print(f"{certo}: Passou! Era {K}.");
else:
    print(f"{certo}: Faltou! Era {K}.")

print("\n3) if com variável isolada:")
certo = palpite == K                            #(certo := palpite == K)
if certo:
    print(f"{certo}: Acertou! Era {K}.")
elif palpite > K:
    print(f"{certo}: Passou! Era {K}.");
else:
    print(f"{certo}: Faltou! Era {K}.")

print("\nMATCH")
print("1) match simples, subject booleano:")
match palpite == K:
    case True:
        print(f"Acertou! Era {K}.")
    case _ if palpite > K:
        print(f"Passou! Era {K}.");
    case _:
        print(f"Faltou! Era {K}.")

print("\n2) match com walrus e subject booleano:")
match certo := palpite == K:
    case True:
        print(f"{certo}: Acertou! Era {K}.")
    case _ if palpite > K:
        print(f"{certo}: Passou! Era {K}.");
    case _:
        print(f"{certo}: Faltou! Era {K}.")

print("\n3) match com variável isolada e subject booleano:")
certo = palpite == K                            #(certo := palpite == K)
match certo:
    case True:
        print(f"{certo}: Acertou! Era {K}.")
    case _ if palpite > K:
        print(f"{certo}: Passou! Era {K}.");
    case _:
        print(f"{certo}: Faltou! Era {K}.")

print("\n4) match com subject numérico simples, pattern wildcard e guardas:")
match palpite:
    case _ if palpite == K:
        print(f"Acertou! Era {K}.")
    case _ if palpite > K:
        print(f"Passou! Era {K}.");
    case _:
        print(f"Faltou! Era {K}.")

print("\n5) match com subject numérico simples, pattern wildcard, guardas e walrus:")
match palpite:
    case _ if (certo := palpite == K):
        print(f"{certo}: Acertou! Era {K}.")
    case _ if palpite > K:
        print(f"{certo}: Passou! Era {K}.");
    case _:
        print(f"{certo}: Faltou! Era {K}.")

print("\n6) match com subject numérico simples, pattern wildcard, guardas e variável isolada:")
certo = palpite == K                            #(certo := palpite == K)
match palpite:
    case _ if certo:
        print(f"{certo}: Acertou! Era {K}.")
    case _ if palpite > K:
        print(f"{certo}: Passou! Era {K}.");
    case _:
        print(f"{certo}: Faltou! Era {K}.")

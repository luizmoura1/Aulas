#!/usr/bin/env python3
#Programa: Estrutura de controle condicional - Aula 16 (Python)
#if e match de via dupla, sem decisão baseada em variável string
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
else:
    print(f"Errou! Era {K}.")

print("\n2) if com walrus:")
if certo := palpite == K:
    print(f"{certo}. Acertou! Era {K}.")
else:
    print(f"{certo}. Errou! Era {K}.")

print("\n3) if com variável isolada:")
certo = palpite == K                            #(certo := palpite == K)
if certo:
    print(f"{certo}. Acertou! Era {K}.")
else:
    print(f"{certo}. Errou! Era {K}.")

print("\nMATCH")
print("1) match simples:")
match palpite == K:
    case True:
        print(f"Acertou! Era {K}.")
    case False:
        print(f"Errou! Era {K}.")               #case _:

print("\n2) match com walrus:")
match certo := palpite == K:
    case True:
        print(f"{certo}. Acertou! Era {K}.")
    case False:
        print(f"{certo}. Errou! Era {K}.")      #case _:

print("\n3) match com variável isolada:")
certo = palpite == K                            #(certo := palpite == K)
match certo:
    case True:
        print(f"{certo}. Acertou! Era {K}.")
    case False:
        print(f"{certo}. Errou! Era {K}.")      #case _:

print("\n4) match com subject simples, pattern wildcard e guarda:")
match palpite:
    case _ if palpite == K:
        print(f"Acertou! Era {K}.")
    case _:
        print(f"Errou! Era {K}.")

print("\n5) match com subject simples, pattern wildcard, guarda e walrus:")
match palpite:
    case _ if (certo := palpite == K):
        print(f"{certo}. Acertou! Era {K}.")
    case _:
        print(f"{certo}. Errou! Era {K}.")

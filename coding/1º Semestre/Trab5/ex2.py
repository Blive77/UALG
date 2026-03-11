# Exercício 2
# Implemente um programa que tenha uma função que recebe um número inteiro e
# devolve o maior algarismo contido nesse número.

def maiorDigito(numero):
    numero = abs(numero)
    maior = 0
    for digito in str(numero):
        if int(digito) > maior:
            maior = int(digito)
    return maior

n = int(input("Introduza um número inteiro: "))
digito = maiorDigito(n)
print("O maior digito no numero "+str(n) + " é: "+str(digito))

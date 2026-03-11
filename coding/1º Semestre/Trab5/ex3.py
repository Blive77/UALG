# Exercício 3
# Implemente um programa que tenha uma função que recebe um número inteiro e
# devolve o menor algarismo contido nesse número.

def menorDigito(numero):
    numero = abs(numero)
    menor = 9
    for digito in str(numero):
        if int(digito) < menor:
            menor = int(digito)
    return menor

n = int(input("Introduza um número inteiro: "))
digito = menorDigito(n)
print("O menor digito no numero "+str(n) + " é: " + str(digito))

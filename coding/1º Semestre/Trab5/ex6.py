# Exercício 6
# Implemente um programa que tenha uma função para procurar um número num vetor,
# retornando “True” caso detete o número, “False” caso contrário.
from ex4 import lerValores

def procurarNumero(vetor, numero):
    return numero in vetor


valores = lerValores(5)
num = int(input("Introduza o número a procurar: "))

if procurarNumero(valores, num):
    print("O número "+ str(num)+" foi encontrado no vetor: ", valores)
else:
    print("O número " + str(num)+ " não foi encontrado no vetor: ", valores)

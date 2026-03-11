# Exercício 5
# Implemente um programa que tenha uma função para ordenar um vetor,
# retornando esse vetor ordenado.
from ex4 import lerValores

def ordenarVetor(vetor):
    return sorted(vetor)

vetor = []
n = int(input("Quantos valores quer introduzir? "))

vetorOriginal = lerValores(n)
vetorOrdenado = ordenarVetor(vetorOriginal)
print()
print("Vetor original:", vetorOriginal)
print("Vetor ordenado:", vetorOrdenado)

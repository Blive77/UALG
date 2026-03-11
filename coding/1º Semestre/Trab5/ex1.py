#Exercício 1
#Implemente um programa que tenha uma função de forma a calcular a potência. Leia o
#número e o expoente.

def potencia(base, expoente):
    return base ** expoente

base = float(input("Introduza o número: "))
expoente = float(input("Introduza o expoente: "))

resultado =potencia( base, expoente)

print("o numero " + str(base)+" elevado a " + str(expoente) + " é: "+str(resultado) )

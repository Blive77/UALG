#Exercício 4
#Implemente um programa para fazer a tabuada de um número lido.

print("############################################################")
print("# Programa para mostrar a tabuada de um determinado numero #")
print("############################################################")

numero=int(input("Introduza o numero:"))
for i in range(1,11):
    print(numero, "x", i,"=",numero*i)

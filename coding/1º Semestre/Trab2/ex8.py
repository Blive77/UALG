#Exercício 8
#Implemente um programa para determinar o máximo de 3 valores. Ex. 123, 23 e 4 ->
#retorna máximo é “123”

valor1=float(input("Introduza o 1º valor:" ))
valor2=float(input("Introduza o 2º valor:" ))
valor3=float(input("Introduza o 3º valor:" ))

if valor1> valor2 and valor1>valor3:
    print("O valor maximo é:",valor1)
elif valor2>valor3:
    print("o valor maximo é:", valor2)
else:
    print("o valor maximo é:", valor3)


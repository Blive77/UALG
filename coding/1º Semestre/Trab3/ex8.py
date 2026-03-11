#Exercício 8
#Escreva o algoritmo e o programa para fazer a factoração de um número inteiro
#(fatorar é o mesmo que decompor o número em fatores primos, isto é, escrever um
#número através da multiplicação de números primos. Na fatoração utilizamos os
#números primos obedecendo a uma ordem crescente de acordo com as regras de
#divisibilidade em razão do termo a ser fatorado. Números primos são aqueles que
#podem ser divididos somente por um e por ele mesmo. Observe a decomposição em
#fatores primos dos números a seguir:
#24 = 2 x 2 x 2 x 3
#10 = 2 x 5
#52 = 2 x 2 x 13
#112 = 2 x 2 x 2 x 2 x 7
#600 = 2 x 2 x 2 x 3 x 5 x 5
#Forma prática de factoração: O número a ser fatorado deverá ocupar a coluna da
#esquerda e a coluna da direita será preenchida com os fatores primos. Ao dividir o
#número pelo algarismo primo os resultados deverão ser colocados na coluna da direita.
#As divisões deverão ser efetuadas no intuito de simplificar ao máximo o número, isto é
#reduzi-lo ao número 1).


from math import sqrt
factoresPrimos=[]

print("###################################################")
print("# Programa para mostrar a facturacao de um numero #")
print("###################################################")

numero_original = int(input("Introduza o numero a factorar:"))

#Calcular os primos
primos = []
for num in range(2, numero_original + 1):
    IsPrimo = True
    limite = int(sqrt(num)) + 1
    for divisor in range(2, limite):
        if num % divisor == 0:
            IsPrimo = False
            break
    if IsPrimo:
        primos.append(num)

fatores_primos = []
numero = numero_original

for primo in primos:
    while numero % primo == 0:
        fatores_primos.append(primo)
        numero //= primo
    if numero == 1:
        break


print(f"\n{numero_original} = ", end="")
for i in range(len(fatores_primos) - 1):
    print(f"{fatores_primos[i]} x ", end="")
print(fatores_primos[-1])
#Exercício 1
#Implemente um programa que permita a leitura de 10 valores (inteiros), guardando-os
#numa lista, imprima a diferença entre o maior e o menor valor do vetor, bem como o
#número de valores pares e ímpares do vetor

print("Introduza 10 valores inteiros")
nPares=0
nImpares=0
vMaior=None
vMenor=None

numeros = []
for i in range(10):
  valor=int(input("Introduza" + str(i+1) + "valor:"))
  numeros.append(valor)

  if valor%2==0:
    nPares+=1
  else:
    nImpares+=1

  if vMaior==None:
    vMaior=valor
  elif valor > vMaior:
    vMaior=valor

  if vMenor==None:
    vMenor=valor
  elif valor < vMenor:
    vMenor=valor

print(f"A diferença entre o maior e o menor valor é de {vMaior-vMenor}")
print(f"nº de valores pares:{nPares}")
print(f"nº de valores Impares:{nImpares}")
#Exercício 2
#Implemente um programa para calcular a distância entre dois pontos, sendo que cada
#ponto é definido pelas coordenadas (x,y), utilizando a seguinte fórmula: distância =
#raiz((x2 − x1)^2 + (y2 − y1)^2).

from math import sqrt, pow

print("########################################################")
print("# Programa para calcular a distancia dois pontos       #")
print("# Formula: distância = raiz((x2 − x1)^2 + (y2 − y1)^2) #")
print("########################################################")

print("Introduza os valores X e Y do Ponto A:")
x1=float(input("X:"))
y1=float(input("Y:"))
print("Introduza os valores X e Y do Ponto B:")
x2=float(input("X:"))
y2=float(input("Y:"))

distancia=sqrt(pow(x2 - x1,2) + pow(y2 - y1,2))
print("A distancia entre o ponto A e o Ponto B é de:", distancia)


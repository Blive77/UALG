#Exercício 4
#Implemente um programa para determinar perímetro e área de circunferência.
from math import pi
print("Para poder calcular o perímetro e area de uma circunferência, precisamos saber o raio.")
raio = float(input("Itroduza o raio:"))

print("")

print("O perímetro é:", 2*pi*raio)
print("A area é:",pi*raio*raio)

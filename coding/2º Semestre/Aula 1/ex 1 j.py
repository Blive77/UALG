import math
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(j) Faça um programa para uma loja de tintas. O programa deverá pedir o tamanho em
#metros quadrados da área a ser pintada. Considere que a cobertura da tinta é de 1 litro
#para cada 3 metros quadrados e que a tinta é vendida em latas de 18 litros, que custam
#80 euros. Informe ao utilizador da quantidades de latas de tinta a serem compradas e o
#preço total.

areaApintar= ff.ler(float,"Qual o tamanho da área a pintar em m2:")

#3*18= 54 m2 por lata

nLatas= math.ceil(areaApintar / 54)

print(f"Para pintar {areaApintar} m2 precisa de:")
print(f"          Latas de Tinta: {nLatas} ")
print(f"Área que consegue pintar: {nLatas*54} m2 ")
print(f" Tem um custo de 80 cada: {nLatas*80} Euros ")
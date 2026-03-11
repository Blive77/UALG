import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff

#(f) Faça um programa que calcule a área e o perímetro de um quadrado, pedido o lado.


ladoQuadrado = ff.ler(float, "Qual o valor do lado do quadrado? ")
print(f"Quadrado Lado: {ladoQuadrado}")
print(f"         Area: {ladoQuadrado ** 2} m2")
print(f"    Perimetro: {ladoQuadrado * 4}")


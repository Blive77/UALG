import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(j) Faça um programa que peça 10 números inteiros, calcule e mostre a quantidade de
#números pares e a quantidade de números impares.

nPares=0
print("Introduza 10 numeros inteiros:")
for i in range(10):
    valor= ff.ler(int, f"Numero {i+1}:")
    if valor%2==0:
        nPares+=1

print(f"Quantidade Pares {nPares}")
print(f"Quantidade Impares {10-nPares}")
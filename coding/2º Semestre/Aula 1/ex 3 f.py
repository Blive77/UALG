import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(f) Faça um programa que leia três números e mostre o maior deles.

oMaior=0
for i in range(0,3):
    valor=ff.ler(float, f"Introduza o {i+1}º numero:")
    if valor>oMaior:
        oMaior=valor

print(f"O Maior numero é: {oMaior}")
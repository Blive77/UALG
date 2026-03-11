import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(i) Tendo como dado de entrada a altura (h) de uma pessoa, construa um algoritmo que
#calcule seu peso ideal, utilizando a fórmula para homens 72.7 ×h−58 e para mulheres:
#62.1 ×h −44.7

alt = ff.ler(float, "Qual a Altura? ")
print(f"Peso Ideal para essa altura:")
print(f"   Homem: {72.7 * alt - 58:.2f} kg")
print(f"  Mulher: {62.1 * alt - 44.7:.2f} kg")
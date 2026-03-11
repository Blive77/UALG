import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(i) Desenvolva um gerador de tabuada, capaz de gerar a tabuada de qualquer número inteiro
#entre 1 a 10. O utilizador deve informar qual número de que deseja ver a tabuada.

valor =0
while valor<=0:
    valor= ff.ler(int,"Introduza qual tabuada quer ver 1-10:")
    if valor>10:
        print("O valor tem que ser entre 1-10!")
        valor=0
print(f"Tabuada do {valor}:")
for i in range(1,11):
    print(f"{valor} x {i} = {valor*i}")
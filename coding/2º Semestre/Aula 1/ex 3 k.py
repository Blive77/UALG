import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(k) A série de Fibonacci é formada pela sequência 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, ... Faça um
#programa capaz de gerar a série até ao n-ésimo termo

valor=0
while valor<=0:
    valor = ff.ler(int,"Quantos elementos da serie Fibonacci quer ver?:")
    if valor<=0:
        print(f"Tem que ser um valor maior que 0!")

fibonacci=[1,1]
for _ in range(valor - 2):
    fibonacci.append(fibonacci[-1] + fibonacci[-2])

print(fibonacci[:valor])
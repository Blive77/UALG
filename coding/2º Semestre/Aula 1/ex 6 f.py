import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(f) Dada uma string, conte:
#  (a) quantos espaços em branco existem na frase.
#  (b) quantas vezes aparecem as vogais a, e, i, o, u.
string= ff.ler(str, "Introduza uma string:")

charsAcontar=['a','e','i','o','u']

print("Espaços:",string.lower().count(' '))
for c in charsAcontar:
    print(f"{c}'s:",string.lower().count(c))
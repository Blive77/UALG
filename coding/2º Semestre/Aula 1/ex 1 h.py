import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(h) Faça um programa que peça a temperatura em graus Farenheit, transforme e mostre a temperatura em graus Celsius.
#C = 5 ×(F −32)/9

tempf = ff.ler(float, "Qual a temperatura en graus Farenheit?")
print(f"Em graus Celsius corresponde a { 5*(tempf - 32)/9} graus")

import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(c) Faça um programa que verifique se uma letra digitada é "F" ou "M". Conforme a letra
#escrever: F - Feminino, M - Masculino, Sexo Inválido.

while True:
    valor = ff.ler(str,"Introduza uma Letra:")
    if len(valor) == 1:
        break
    else:
        print("Introduz apenas um carácter.")

match valor.upper():
    case "F":
        print("Feminino")
    case "M":
        print("Masculino")
    case _:
        print("Sexo Inválido")
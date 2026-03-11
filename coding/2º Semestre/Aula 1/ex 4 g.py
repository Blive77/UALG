import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(g) Faça um programa que peça a idade e a altura de 5 pessoas, armazene cada informação
#no seu respetivo vetor. Imprima a idade e a altura na ordem inversa a ordem lida.

pessoas = {}
print("Introduza a idade e altura de 5 pessoas:")
for i in range(1,6):
    idade=ff.ler(int    ,"    Qual a idade:")
    altura=ff.ler(float ,"   Qual a altura:")
    pessoas[i]={"Idade":idade, "Altura":altura}

pessoasInvertido=dict(reversed(pessoas.items()))
for key, dados in pessoasInvertido.items():
    print(f"Pessoa {key}:")
    print(f"   Idade: {dados['Idade']}")
    print(f"  Altura: {dados['Altura']}")
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff
#(e) Faça um programa para a leitura de duas notas parciais de um aluno. O programa deve
#calcular a média alcançada por aluno e apresentar:
#•A mensagem "Aprovado", se a média alcançada for maior ou igual a 9.5 e menor que 19;
#•A mensagem "Reprovado", se a média for menor do que 9.5;
#•A mensagem "Aprovado com Distinção", se a média for pelo menos 19.
 
nota1 = ff.ler(float, "Introduza a 1ª nota do Aluno:" )
nota2 = ff.ler(float, "Introduza a 2ª nota do Aluno:" )
media=(nota1 + nota2)/2
print(f"O aluno tem uma media de {media:.2f}")


if media >= 19:
    print(f"O aluno provado com Distinção")
elif media >=9.5:
    print(f"O aluno APROVADO")
else:
    print(f"O aluno Reprovado")

#Exercício 3
#Implemente um programa para leia as notas de um aluno às disciplinas de Matemática,
#Português, Inglês e Geografia e calcule a média. Em função da média mostra uma
#mensagem com o conteúdo "Aprovado" ou "Reprovado". Consideram-se notas positivas
#as notas iguais ou superiores a 9,5. Garanta que o valor da nota introduzida está
#situado entre 0 e 20.

print("#######################################################################")
print("# Programa para Mostrar se aluno está aprovado em função da sua média #")
print("# Média igual ou superior a 9.5 -> Aprovado                           #")
print("# Média inferior a 9.5 -> Reprovado                                   #")
print("#######################################################################")

disciplinas = [
    {"disciplina": "Matemática", "nota": 0},
    {"disciplina": "Português", "nota": 0},
    {"disciplina": "Inglês", "nota": 0},
    {"disciplina": "Geografia", "nota": 0}
]
somaNotas=0
for disciplina in disciplinas:
    while True:
        nota = input(f"Nota de {disciplina['disciplina']}:")
        if nota.isdigit():
            nota=float(nota)
            if nota>=0 and nota<=20:
                disciplina['nota']=nota
                somaNotas+=nota
                break
        print("Tem de introduzir um valor numerico entre 0 e 20!")


mediaNota=somaNotas/len(disciplinas)
print("A média do aluno é de", mediaNota)
if mediaNota>=9.5:
    print("Aprovado")
else:
    print("Reprovado")

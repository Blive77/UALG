#Exercício 9
#Implemente um programa para calcular:
#(a) a média das idades e das alturas de todos os alunos da turma;
#(b) qual a altura do aluno mais alto
#(c) qual a idade do aluno mais novo

alunosIdade = []
alunosAltura = []
print("########################################")
print("# Programa para calcular:              #")
print("#  a) média das idades e das alturas   #")
print("#  b) altura do aluno mais alto        #")
print("#  c) qual a idade do aluno mais novo  #")
print("########################################")


# input de valores

nAlunos=input("Introduza o numero total de alunos da turma:")
for i in range(int(nAlunos)):
    print("Aluno",i+1,":")
    alturaAluno="NEW"
    idadeAluno="NEW"
    while True:
        alturaAluno = input("  Altura:")
        if not alturaAluno.isdigit():
            print("Tem de introduzir um valor numerico!")
        else:
            alunosAltura.append(alturaAluno)
            break

    while True:
        idadeAluno = input("  Idade:")
        if not idadeAluno.isdigit():
            print("Tem de introduzir um valor numerico!")
        else:
            alunosIdade.append(idadeAluno)
            break

# Calculos
mediaIdades=0
mediaAlturas=0
maiorAltura=alunosAltura[0]
menorIdade=alunosIdade[0]
for i in range(len(alunosIdade)):
    mediaIdades += int(alunosIdade[i])
    mediaAlturas += float(alunosAltura[i])

    if maiorAltura < alunosAltura[i]:
        maiorAltura = alunosAltura[i]
    if menorIdade > alunosIdade[i]:
        menorIdade =  alunosIdade[i]

mediaIdades/=len(alunosIdade)
mediaAlturas/= len(alunosAltura)

#Print de Output

print("Todos os dados foram introduzidos, o resultado dos calculos:")
print(" Média de Idades:",mediaIdades)
print(" Média de Alturas:",mediaAlturas)
print(" Aluno mais novo:",menorIdade)
print(" Aluno mais alto:",maiorAltura)


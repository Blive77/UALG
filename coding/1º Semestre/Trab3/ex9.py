#Exercício 9
print("#######################################################################################")
print("# Escreva o algoritmo e o programa para ler: (a) a idade; (b) o género; e (c) nota de #")
print("# entrada; dos(as) alunos(as) das turmas A e B do CTesP de STI. O programa deve       #")
print("# terminar quando for introduzido a idade do(a) aluno(a) = 999.                       #")
print("# Apresente:                                                                          #")
print("# (i) qual a turma com o(a) aluno(a) mais novo(a)                                     #")
print("# (ii) qual a turma com o(a) aluno(a) mais velho(a)                                   #")
print("# (iii) quantas raparigas existem no CTesP de STI                                     #")
print("# (iv) qual a turma com o(a) aluno(a) com a nota de entrada mais alta                 #")
print("# (v) qual a nota de entrada mais alta e o género da pessoa que teve essa nota        #")
print("#######################################################################################")


Alunos=[]
contador=0
terminar=False
while not terminar:
    contador+=1
    aluno = {}.fromkeys(["Idade","Genero","Turma","Nota"],0) #{"Idade": 0, "Genero": "M", "Turma": "A", "Nota": 0}
    print("Info do Aluno", contador)

    for idField, valor in aluno.items():
        while not terminar:
            aluno[idField] = input(f"    Introduza {idField}:")
            match idField:
                case "Idade":
                    if aluno[idField].isdigit():
                        aluno[idField]=int(aluno[idField])
                        if aluno["Idade"] == 999:
                            terminar=True
                            break
                        break
                    else:
                        print("Idade tem que se um valor numérico, ou 999 para terminar!")

                case "Genero":
                    if aluno[idField].upper()=="M" or aluno[idField].upper()=="F":
                        aluno[idField] = aluno[idField].upper()
                        break
                    else:
                        print("O genero tem de ser (m ou f)!")

                case "Turma":
                    if aluno[idField].upper() == "A" or aluno[idField].upper() == "B":
                        aluno[idField]=aluno[idField].upper()
                        break
                    else:
                        print("A turma pode ser apenas (A ou B)!")

                case "Nota":
                    if aluno[idField].isdigit():
                        aluno[idField]=float(aluno[idField])
                        if aluno[idField] >= 0 or aluno[idField] <=20:
                            break
                        else:
                            print("A nota tem de ser um valor entre 0 e 20!")

       #End do while validacao
    #End do for iteracao dos fields
    if terminar:
        break
    else:
        Alunos.append(aluno)
#End do while fazer lista

print("Calculos:")

AlunoMaisNovo=Alunos[0]
AlunoMaisVelho=Alunos[0]
quantasRaparigas=0
AlunoNotaMaisAlta=Alunos[0]

for alu in Alunos:
    if alu["Idade"] < AlunoMaisNovo["Idade"]:
        AlunoMaisNovo=alu
    if alu["Idade"] > AlunoMaisVelho["Idade"]:
        AlunoMaisVelho=alu

    if alu["Genero"]=="F":
        quantasRaparigas+=1

    if alu["Nota"] > AlunoNotaMaisAlta["Nota"]:
        AlunoNotaMaisAlta=alu


print(f"O aluno mais novo está na turma {AlunoMaisNovo["Turma"]}")
print(f"O aluno mais velho está na turma {AlunoMaisVelho["Turma"]}")
print(f"Há um total de {quantasRaparigas} raparigas, no CTesP de STI")
print(f"A turma que tem o aluno com a melhor nota é da turma {AlunoNotaMaisAlta["Turma"]}")
print(f"A melhor nota é de {AlunoNotaMaisAlta["Nota"]}, e é de um aluno do genero {AlunoNotaMaisAlta["Genero"]}")
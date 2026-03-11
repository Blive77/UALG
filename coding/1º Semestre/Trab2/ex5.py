#Exercício 5
#Implemente um programa para que verifique se o aluno é aprovado (se tem nota maior ou igual a 9,5)

print("Para poder saber se o aluno é aprovado precisamos saber a sua nota.")
nota = float(input("Itroduza a nota :"))
print()
if nota>=9.5:
    print("Aluno aprovado.")
else:
    print("Aluno reprovado.")

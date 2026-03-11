print("#######################################################################################")
print("# Exercício 7                                                                         #")
print("# Implemente um programa para determinar nome e idade da pessoa mais nova de um       #")
print("# grupo. Ler o nome e a idade de uma série de pessoas, e o programa deve terminar     #")
print("# quando for introduzido a idade da pessoa = 999. No final deve ser mostrado o nome e #")
print("# idade da pessoa mais nova.                                                          #")
print("#######################################################################################")

pessoaMaisNova={"nome": "", "idade": 999}
contador=0
while True:
    contador+=1
    print(f"Pessoa {contador}")
    idade = int(input("  Idade:"))
    if idade==999:
        break
    nome = input("  Nome:")
    if pessoaMaisNova['idade']>idade:
        pessoaMaisNova={"nome": nome, "idade": idade}

print(f"A pessoa mais nova encontrada foi o {pessoaMaisNova['nome']}, e tem {pessoaMaisNova['idade']} anos")

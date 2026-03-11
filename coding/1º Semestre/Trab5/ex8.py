#Exercício 8
#Implemente um programa que tenha funções que leiam o nome das disciplinas (UC) do
#presente semestre e a nota esperada para cada uma. Retire as iniciais (sigla) e de cada
#UC (ex. Programação – P; Programação Orientada Objetos – POO), e que coloque no
#ecrã a sigla – nota

def isFloat(valorStr):
    valorStr = valorStr.strip().replace(',', '.')
    numVirgulas = valorStr.count('.')
    if numVirgulas > 1:
        return False
    valorStrValidar = valorStr.replace('.', '')
    if valorStrValidar.isdigit():
        return float(valorStr)

def geraSigla(nomeUc):
    palavras = nomeUc.upper().split()
    sigla=""
    for palavra in palavras:
        sigla+=palavra[0]
    return sigla

def funcaoParaLerDisciplinas():
    disciplinas = []
    contador = 1
    while True:
        nome = input("Introduza o nome da UC " + str(contador) + " (ou escreva 'sair' para terminar): ").strip()
        if nome.lower() == "sair":
            break
        if not nome:
            print("Nome inválido. Tente novamente.")
            continue

        while True:
            notaStr = input("Introduza a nota esperada para '" + nome + "': ")
            notaFloat=isFloat(notaStr)
            if notaFloat==False:
                print("Valor inválido! Tem de ser um número.")
            else:
                break

        disciplinas.append((nome, notaFloat))
        contador += 1
    return disciplinas


disciplinas = funcaoParaLerDisciplinas()
print()
print("Siglas e notas:")
for nome, nota in disciplinas:
    sigla = geraSigla(nome)
    print(sigla + " - " + str(nota))

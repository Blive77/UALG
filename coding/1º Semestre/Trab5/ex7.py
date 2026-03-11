# Exercício 7
#Implemente um programa que tenha uma função que leia o nome do utilizador (ex. João
#Miguel Rodrigues) e coloque o apelido em primeiro lugar seguida de uma virgula (ex.
#Rodrigues, João Miguel)

def nomeComApelidoPrimeiro():
    nomeCompleto = input("Introduza o seu nome completo: ").strip() #para remover espacos no inicio e fim da string. strip(".") para outros chars

    partes = nomeCompleto.split()# parte por " " para um array podese utilizar outros chars .split(",")

    if len(partes)==0:
        print("Nao foi introduzido um nome valido: ", nomeCompleto)
    elif len(partes) < 2:
            return nomeCompleto
    else:
        apelido = partes[-1]
        restantes = " ".join(partes[:-1])
        return apelido + ", "+ restantes

resultado = nomeComApelidoPrimeiro()
print("Nome com apelido em primeiro:", resultado)

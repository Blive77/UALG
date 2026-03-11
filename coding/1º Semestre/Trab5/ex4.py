# Exercício 4
# a) Função que faz a leitura de 10 valores inteiros e guarda num vetor
# b) Função que retorna a diferença entre o maior e o menor valor do vetor
# c) Função que devolve o número de valores pares e ímpares do vetor

def lerValores(nValores):
    vetor = []
    for i in range(nValores):
        while True:
            valor_str = input("Introduza o "+ str(i+1)+ " valor: ")
            if valor_str.lstrip('-').isdigit(): 
                vetor.append(int(valor_str))
                break
            else:
                print("Valor inválido! Tem de ser um número inteiro.")
    return vetor
def diferencaMaiorMenor(vetor):
    return max(vetor) - min(vetor)

def contarParesImpares(vetor):
    pares = 0
    impares = 0
    for valor in vetor:
        if valor % 2 == 0:
            pares += 1
        else:
            impares += 1
    return pares, impares


if __name__ == "__main__":
    valores = lerValores(10)
    dif = diferencaMaiorMenor(valores)
    pares, impares = contarParesImpares(valores)
    print()
    print("Resultados:")
    print("Valores introduzidos:", valores)
    print("Diferença entre o maior e o menor: ", dif)
    print("Números pares: ", pares)
    print("Número ímpares: ",impares)

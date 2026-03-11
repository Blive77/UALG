#Exercício 3
#Implemente um programa que pesquise o número “valor” numa lista de N elementos.

vector = [1,2,3,4,5,6,7,8,9,10]
valorAprocurar=int(input("Introduza o valor a procurar no Vector:"+ str(vector) +" :"))
index=vector.index(valorAprocurar)
print("O valor "+ str(valorAprocurar) + ", está na posição "+ str(index) +" do vector")
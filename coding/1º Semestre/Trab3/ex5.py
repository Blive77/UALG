print("###############################################################################")
print("# Exercício 5                                                                 #")
print("# Implemente um programa para calcular a somatório dos números existentes num #")
print("# intervalo definido por limites inferior e superior.                         #")
print("###############################################################################")

valorInferior=int(input("Introduza Limite Inferior:"))
valorSuperior=int(input("Introduza Limite Superior:"))
mostrarCalculos= input("Quer Visualizar os calculos? (y/n)")

somaValores=0
for i in range(valorInferior,valorSuperior+1):
    if(mostrarCalculos=="y" or mostrarCalculos=="Y"):
        print(f"{somaValores}+{i}={somaValores+i}")
    somaValores+=i

print("A soma dos valores é de:",somaValores)


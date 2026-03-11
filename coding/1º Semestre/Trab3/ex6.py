#Exercício 6
#Implemente um programa para calcular o fatorial de um número

numero= int(input("Introduza o numero:"))
mostrarCalculos= input("Quer Visualizar os calculos? (y/n)")
factorial=1
for i in range(1, numero+1):
    if (mostrarCalculos == "y" or mostrarCalculos == "Y"):
        print(f"{factorial}*{i}={factorial * i}")
    factorial *=i

print(f"O factorial de {numero}, é de {factorial}")
#Implemente um programa para modelar o funcionamento de uma máquina. Sendo que
# quando da inserção das letras: ’L’, ’D’ e ’F’, são apresentadas, respetivamente, as
# mensagens: “Ligar”, “Desligar” e “Furar” (use if…else).


letra = input("Itroduza uma letra ( L / D / F )")
if letra== "L":
    print("Ligar")
elif letra=="D":
    print("Desligar")
elif letra=="F":
    print("Furar")
else:
    print("Operação Invalida!")

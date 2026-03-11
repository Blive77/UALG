#Exercício 6
#Implemente um programa para calcular a área e verifica se é um quadrado ou um retângulo.

print("Para poder calcular a área precisamos multiplicar lado A por lado B")
ladoA = float(input("Itroduza lado A:"))
ladoB = float(input("Itroduza lado B:"))

if ladoA==ladoB:
    print("A área do quadrado é:")
else:
    print("A área do rectangulo é:")

print(ladoA*ladoB)

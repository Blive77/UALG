#Exercício 2
#Escreva o algoritmo e o programa para calcular a fórmula resolvente de equações de 2º grau
#Os valores a, b, e c, devem ser gerados aleatoriamente. O valor de a varia entre [0, 10],
#e os valores b e c variam entre [5, 20]. Se (b^2 - 4ac) < 0, o output deve ser “não
#existem raízes reais”

import random
#A varia entre [0, 10]
a = random.randint(0, 10)
#B e C varia entre [5, 20]
b = random.randint(5, 20)
c = random.randint(5, 20)


print("Valores randomizados:")
print("A:",a)
print("B:",b)
print("C:",c)
print("")

d = b*b - 4.0*a*c
if d>=0 :
    rq = d**0.5
    x1 = (-b + rq) / 2.0*a
    x2 = (-b - rq) / 2.0*a
    print(x1)
    print(x2)
else:
    print("b^2-4ac < 0  <=>  ({}^2-4.{}.{}) = {} ".format(b,a,c,d))
    print("Não existem raízes reais!")



#Exercício 1
#Implemente um programa para determinar se um número é primo (um número é primo
#se for apenas divisível por si próprio e pela unidade).


num = int(input("Enter a number: "))
if num > 1:
    for i in range(2, num):
        if (num % i) == 0:
            print(num, "is not a prime number")
            print(i, "times", num // i, "is", num)
            break
        else:
            print(num, "is a prime number")
else:
    print(num, "is not a prime number")
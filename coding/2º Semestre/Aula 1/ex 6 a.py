#(a) Faça uma função que recebe 2 strings e informe se possuem o mesmo compri-
#mento e são iguais ou diferentes no conteúdo.
#Compara duas strings
#String 1: Portugal é campeão da Europa
#String 2: Portugal! é campeão da Europa!
#Tamanho de "Portugal é campeão da Europa": 28 caracteres
#Tamanho de "Portugal! é campeão da Europa!": 30 caracteres
#As duas strings são de tamanhos diferentes.
#As duas strings possuem conteúdo diferente.

def ComparaStrings(string1="Portugal é campeão da Europa", string2="Portugal! é campeão da Europa!"):
    print(f"Comparacao de '{string1}' com '{string2}':")
    if string1==string2:
        print("   As Duas String Sao Iguais")
        print("   As Duas String Tem o Mesmo Tamanho")
    elif len(string1) == len(string2):
        print("   As Duas String Sao Diferentes")
        print("   As Duas String Tem Tamanho Igual")
    else:
        print("   As Duas String Sao Diferentes")
        print("   As Duas String Tem Tamanho Diferente")

ComparaStrings()
#(h) Considere o vetor
#v = list(range (50)) # v = [0, 1, 2, 3, ... 49]
#Sem utilizar ciclos1, imprima:
#(a) os primeiros 10 elementos
#(b) os últimos 10 elementos
#(c) os valores entre a posição 10 e 20 (inclusive)
#(d) apague o número na posição 5
#(e) apague o número 20
#(f) imprima os números por ordem inversa
#(g) faça a união com o conjunto [′a′,′ b′,′ c′]

v = list(range (50)) 
print("(a) os primeiros 10 elementos")
print(v[:10])
print("(b) os últimos 10 elementos")
print(v[-10:])
print("(c) os valores entre a posição 10 e 20 (inclusive)")
print(v[10:21])
print("(d) apague o número na posição 5")
v.remove(5)
print("v.remove(5)")
print("(e) apague o número 20")
v.remove(20)
print("v.remove(20)")
print("(f) imprima os números por ordem inversa")
print(v[::-1])
print("(g) faça a união com o conjunto ['a','b','c']")
v+=['a','b','c']
print("v+=['a','b','c']")
print(v)
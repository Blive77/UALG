import sys
import os
sys.path.append(os.path.abspath('../Trab4'))

from gloria import MenuLoop
from JogoGalo import JogoGaloLoop
from QuatroEmLinha import QuatroEmLinhaLoop


while True:
    print("Escolha o jogo a abrir:")
    print("1-Gloria")
    print("2-Galo")
    print("3-4 em linha")
    print("4-Sair")

    numero=input("Escolha qual jogo abrir:")
    if numero=="1":
        MenuLoop()
    elif numero=="2":
        JogoGaloLoop()
    elif numero=="3":
        QuatroEmLinhaLoop()
    elif numero=="4":
        break

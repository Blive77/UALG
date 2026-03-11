
def JogoGaloLoop():
    tabuleiro=[1, 2, 3, 4, 5, 6, 7, 8, 9]
    PlayerAjogar=1
    PlayerSimb="\033[34mX\033[0m"

    play=0
    while True:
        print("                                       ┌─────┬─────┬─────┐")
        print("       É a vez do Jogador " + str(PlayerAjogar) +"            │ ", str(tabuleiro[0]) , " │ ", str(tabuleiro[1]), " │ ", tabuleiro[2], " │ ")
        print("                                       ├─────┼─────┼─────┤")
        print(f"            =>  "+str(PlayerSimb) + "  <=                  │ ", tabuleiro[3], " │ ", tabuleiro[4], " │ ", tabuleiro[5], " │ ")
        print("                                       ├─────┼─────┼─────┤")
        print("                                       │ ", tabuleiro[6], " │ ", tabuleiro[7], " │ ", tabuleiro[8], " │")
        print("                                       └─────┴─────┴─────┘")

        #veificar winners
        if tabuleiro[0] == tabuleiro[1] == tabuleiro[2]:
            if tabuleiro[0] == "\033[34mX\033[0m":
                print("\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print("\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break
        if tabuleiro[3] == tabuleiro[4] == tabuleiro[5]:
            if tabuleiro[3] == "\033[34mX\033[0m":
                print("\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print("\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break
        if tabuleiro[6] == tabuleiro[7] == tabuleiro[8]:
            if tabuleiro[6] == "\033[34mX\033[0m":
                print(f"\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print(f"\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break

        if tabuleiro[0] == tabuleiro[3] == tabuleiro[6]:
            if tabuleiro[0] == "\033[34mX\033[0m":
                print(f"\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print(f"\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break
        if tabuleiro[1] == tabuleiro[4] == tabuleiro[7]:
            if tabuleiro[1] == "\033[34mX\033[0m":
                print("\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print("\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break
        if tabuleiro[2] == tabuleiro[5] == tabuleiro[8]:
            if tabuleiro[2] == "\033[34mX\033[0m":
                print(f"\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print(f"\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break

        if tabuleiro[0] == tabuleiro[4] == tabuleiro[8]:
            if tabuleiro[0] == "\033[34mX\033[0m":
                print(f"\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print(f"\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break
        if tabuleiro[2] == tabuleiro[4] == tabuleiro[6]:
            if tabuleiro[2] == "\033[34mX\033[0m":
                print(f"\033[32mPLAYER 1 HAVE WON!!!\033[0m")
            else:
                print(f"\033[32mPLAYER 2 HAVE WON!!!\033[0m")
            break


    # ler input
        while True:
            getValue = input("Em que posição quer jogar?")
            if getValue.isdigit():
                getValue = int(getValue)
                if tabuleiro[getValue - 1] != "\033[34mX\033[0m" and tabuleiro[getValue - 1] != "\033[33mO\033[0m":
                    tabuleiro[getValue - 1] = PlayerSimb
                    if PlayerAjogar == 1:
                        PlayerSimb = "\033[33mO\033[0m"
                        PlayerAjogar = 2
                    else:
                        PlayerSimb = "\033[34mX\033[0m"
                        PlayerAjogar = 1
                    break
                else:
                    print("\033[31mThat's not a valid position!\033[0m")



        play+=1
        if play>=9:
            print(f"\033[32mNobody wins!!!\033[0m")
            GameOver=True

if __name__ == "__main__":
    JogoGaloLoop()

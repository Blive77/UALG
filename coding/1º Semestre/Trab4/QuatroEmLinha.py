
def QuatroEmLinhaLoop():
    tab = [
        [' ', ' ', ' ', ' ', ' ', ' ', ' '],
        [' ', ' ', ' ', ' ', ' ', ' ', ' '],
        [' ', ' ', ' ', ' ', ' ', ' ', ' '],
        [' ', ' ', ' ', ' ', ' ', ' ', ' '],
        [' ', ' ', ' ', ' ', ' ', ' ', ' '],
        [' ', ' ', ' ', ' ', ' ', ' ', ' ']
    ]

    jogador = 1
    simbolo = 'X'
    turno = 0
    jogo_ativo = True

    while jogo_ativo:
        # Mostrar números das colunas
        print("   1   2   3   4   5   6   7")
        # Topo
        print(" ┌───┬───┬───┬───┬───┬───┬───┐")
        # Linhas do tabuleiro
        print(f" │ {tab[0][0]} │ {tab[0][1]} │ {tab[0][2]} │ {tab[0][3]} │ {tab[0][4]} │ {tab[0][5]} │ {tab[0][6]} │")
        print(" ├───┼───┼───┼───┼───┼───┼───┤")
        print(f" │ {tab[1][0]} │ {tab[1][1]} │ {tab[1][2]} │ {tab[1][3]} │ {tab[1][4]} │ {tab[1][5]} │ {tab[1][6]} │")
        print(" ├───┼───┼───┼───┼───┼───┼───┤")
        print(f" │ {tab[2][0]} │ {tab[2][1]} │ {tab[2][2]} │ {tab[2][3]} │ {tab[2][4]} │ {tab[2][5]} │ {tab[2][6]} │")
        print(" ├───┼───┼───┼───┼───┼───┼───┤")
        print(f" │ {tab[3][0]} │ {tab[3][1]} │ {tab[3][2]} │ {tab[3][3]} │ {tab[3][4]} │ {tab[3][5]} │ {tab[3][6]} │")
        print(" ├───┼───┼───┼───┼───┼───┼───┤")
        print(f" │ {tab[4][0]} │ {tab[4][1]} │ {tab[4][2]} │ {tab[4][3]} │ {tab[4][4]} │ {tab[4][5]} │ {tab[4][6]} │")
        print(" ├───┼───┼───┼───┼───┼───┼───┤")
        print(f" │ {tab[5][0]} │ {tab[5][1]} │ {tab[5][2]} │ {tab[5][3]} │ {tab[5][4]} │ {tab[5][5]} │ {tab[5][6]} │")
        print(" └───┴───┴───┴───┴───┴───┴───┘")

        entrada = input("Jogador "+ str(jogador) + " ( " + simbolo +" ) , escolhe coluna (1-7) ou 'q' para sair: ")
        if entrada.lower() == 'q':
            print("Jogo terminado.")
            break
        if not entrada.isdigit():
            print("Entrada inválida.")
            continue

        col = int(entrada) - 1
        if col < 0 or col > 6:
            print("Coluna fora do intervalo.")
            continue

        # Encontrar linha livre (de baixo para cima)
        row_insere = -1
        if tab[5][col] == ' ':
            row_insere = 5
        elif tab[4][col] == ' ':
            row_insere = 4
        elif tab[3][col] == ' ':
            row_insere = 3
        elif tab[2][col] == ' ':
            row_insere = 2
        elif tab[1][col] == ' ':
            row_insere = 1
        elif tab[0][col] == ' ':
            row_insere = 0
        else:
            print("Coluna cheia.")
            continue

        tab[row_insere][col] = simbolo
        turno += 1

        # verificar se alguem ganhou
        venceu = False

        # horizontal
        for l in range(6):
            for c in range(4):
                if tab[l][c] == simbolo and tab[l][c + 1] == simbolo and tab[l][c + 2] == simbolo and tab[l][
                    c + 3] == simbolo:
                    venceu = True

        # vertical
        for l in range(3):
            for c in range(7):
                if tab[l][c] == simbolo and tab[l + 1][c] == simbolo and tab[l + 2][c] == simbolo and tab[l + 3][
                    c] == simbolo:
                    venceu = True

        # diagonal esq pra dir
        for l in range(3):
            for c in range(4):
                if tab[l][c] == simbolo and tab[l + 1][c + 1] == simbolo and tab[l + 2][c + 2] == simbolo and tab[l + 3][
                    c + 3] == simbolo:
                    venceu = True

        # diagonal dir pra esq
        for l in range(3, 6):
            for c in range(4):
                if tab[l][c] == simbolo and tab[l - 1][c + 1] == simbolo and tab[l - 2][c + 2] == simbolo and tab[l - 3][
                    c + 3] == simbolo:
                    venceu = True

        if venceu:
            print("   1   2   3   4   5   6   7")
            print(" ┌───┬───┬───┬───┬───┬───┬───┐")
            print(f" │ {tab[0][0]} │ {tab[0][1]} │ {tab[0][2]} │ {tab[0][3]} │ {tab[0][4]} │ {tab[0][5]} │ {tab[0][6]} │")
            print(" ├───┼───┼───┼───┼───┼───┼───┤")
            print(f" │ {tab[1][0]} │ {tab[1][1]} │ {tab[1][2]} │ {tab[1][3]} │ {tab[1][4]} │ {tab[1][5]} │ {tab[1][6]} │")
            print(" ├───┼───┼───┼───┼───┼───┼───┤")
            print(f" │ {tab[2][0]} │ {tab[2][1]} │ {tab[2][2]} │ {tab[2][3]} │ {tab[2][4]} │ {tab[2][5]} │ {tab[2][6]} │")
            print(" ├───┼───┼───┼───┼───┼───┼───┤")
            print(f" │ {tab[3][0]} │ {tab[3][1]} │ {tab[3][2]} │ {tab[3][3]} │ {tab[3][4]} │ {tab[3][5]} │ {tab[3][6]} │")
            print(" ├───┼───┼───┼───┼───┼───┼───┤")
            print(f" │ {tab[4][0]} │ {tab[4][1]} │ {tab[4][2]} │ {tab[4][3]} │ {tab[4][4]} │ {tab[4][5]} │ {tab[4][6]} │")
            print(" ├───┼───┼───┼───┼───┼───┼───┤")
            print(f" │ {tab[5][0]} │ {tab[5][1]} │ {tab[5][2]} │ {tab[5][3]} │ {tab[5][4]} │ {tab[5][5]} │ {tab[5][6]} │")
            print(" └───┴───┴───┴───┴───┴───┴───┘")
            print("Jogador " + str(jogador) + " " + simbolo + " venceu em " + str(turno) + " jogadas!")
            break

        # se foi empate
        cheio = True
        for c in range(7):
            if tab[0][c] == ' ':
                cheio = False
                break
        if cheio:
            print("Empate! Tabuleiro cheio.")
            break

        # Alternar jogador
        if jogador == 1:
            jogador = 2
            simbolo = 'O'
        else:
            jogador = 1
            simbolo = 'X'

    #fora do loop
    print("Fim do jogo.")

if __name__ == "__main__":
    QuatroEmLinhaLoop()

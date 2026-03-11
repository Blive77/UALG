import os
import shutil
import sys
import random
import time
WINDOWS = os.name == "nt"
if WINDOWS:
    import msvcrt
else:
    import tty, termios

TurnoDoJogador=1
numeroDeJogadores=0
jogadores = {
        1: {"nome": "?", "posicao": 0, "jogaOutraVez":False, "SkipTurn":False},
        2: {"nome": "?", "posicao": 0, "jogaOutraVez":False, "SkipTurn":False},
        3: {"nome": "?", "posicao": 0, "jogaOutraVez":False, "SkipTurn":False},
        4: {"nome": "?", "posicao": 0, "jogaOutraVez":False, "SkipTurn":False}
}
playersInfo=[
    "\033[1;38;5;196mJogador 1:\033[0m " +jogadores[1]["nome"],
    "\033[1;38;5;118mJogador 2:\033[0m " +jogadores[2]["nome"],
    "\033[1;38;5;226mJogador 3:\033[0m " +jogadores[3]["nome"],
    "\033[1;38;5;21mJogador 4:\033[0m " +jogadores[4]["nome"]
]
casasTodas = [
    {"t": " \033[1;33;38;5;114mVento Favorável  \033[0m", "d": "\033[38;5;114m  Avança duas casas  \033[0m", "dl": [" Um vento suave sopra do norte,    ", " empurrando o teu navio com força  ", " e precisão. Ganha velocidade!     "], "Mov": 2, "SkipTurn": False, "jogaOutraVez": False,"reset":False,"p": ""},
    {"t": " \033[1;33;38;5;114mCorrente Forte   \033[0m", "d": "\033[38;5;114m   Avança uma casa   \033[0m", "dl": [" A corrente marítima impulsiona    ", " o casco com energia extra.        ", " Avanças ligeiramente!             "], "Mov": 1, "SkipTurn": False, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;174mTempestade       \033[0m", "d": "\033[38;5;174m  Recua duas casas   \033[0m", "dl": [" O céu escurece,                   ", " relâmpagos caem ao longe.         ", " Recua para fugir da tormenta!     "], "Mov": -2, "SkipTurn": False, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;114mFarol Distante   \033[0m", "d": "\033[38;5;114m  Avança duas casas  \033[0m", "dl": [" O brilho do farol guia-te         ", " pelas ondas escuras.              ", " A rota está segura!               "], "Mov": 2, "SkipTurn": False, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;174mNévoa Densa      \033[0m", "d": "\033[38;5;174m   Perdes um turno   \033[0m", "dl": [" A neblina cobre tudo,             ", " a visibilidade é zero.            ", " Fica parado até ela passar.       "], "Mov": 0, "SkipTurn": True, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;174mSereias          \033[0m", "d": "\033[38;5;174m   Perdes um turno   \033[0m", "dl": [" As sereias cantam docemente,      ", " confundindo a tua tripulação.     ", " Demoras a retomar o rumo!         "], "Mov": 0, "SkipTurn": True, "jogaOutraVez": False, "reset":False,"p": ""},
    {"t": " \033[1;33;38;5;196mTesouro à Vista  \033[0m", "d": "\033[38;5;196m   Volta ao início   \033[0m", "dl": [" O baú brilha tentador nas ondas,  ", " mas era uma armadilha traiçoeira! ", " A ganância custa caro...          "], "Mov": 0, "SkipTurn": False, "jogaOutraVez": False,"reset":True, "p": ""},
    {"t": " \033[1;33;38;5;174mBarco Danificado \033[0m", "d": "\033[38;5;174m  Recua duas casas   \033[0m", "dl": [" O casco rachou nas ondas,         ", " é preciso reparar antes de seguir.", " Perdes algum avanço!              "], "Mov": -2, "SkipTurn": False, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;114mMarinheiro Ágil  \033[0m", "d": "\033[38;5;114m   Joga outra vez    \033[0m", "dl": [" Com reflexos rápidos e firme mão, ", " ajustas as velas ao menor sopro.  ", " A tua perícia impressiona         "], "Mov": 0, "SkipTurn": False, "jogaOutraVez": True, "reset":False,"p": ""},
    {"t": " \033[1;33;38;5;174mBaleia Gigante   \033[0m", "d": "\033[38;5;174m  Recua duas casas   \033[0m", "dl": [" Uma sombra imensa surge,          ", " a baleia sacode as águas!         ", " Tens de recuar para escapar.      "], "Mov": -2, "SkipTurn": False, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;114mPorto Seguro     \033[0m", "d": "\033[38;5;114m   Avança uma casa   \033[0m", "dl": [" Avistas uma enseada calma,        ", " o vento guia-te suavemente.       ", " Ganhas algum terreno!             "], "Mov": 1, "SkipTurn": False, "jogaOutraVez": False, "reset":False,"p": ""},
    {"t": " \033[1;33;38;5;174mVendaval         \033[0m", "d": "\033[38;5;174m  Recua duas casas   \033[0m", "dl": [" Um vendaval repentino!            ", " As velas rasgam-se ao vento.      ", " O navio é arrastado para trás!    "], "Mov": -2, "SkipTurn": False, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;114mEstrela Guia     \033[0m", "d": "\033[38;5;114m  Avança duas casas  \033[0m", "dl": [" A estrela polar brilha no céu,    ", " mostrando o caminho certo.        ", " Segue com confiança!              "], "Mov": 2, "SkipTurn": False, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;196mPiratas!         \033[0m", "d": "\033[38;5;196m   Volta ao início   \033[0m", "dl": [" Os canhões rugem e o mar ferve!   ", " Os piratas tomam o teu navio.     ", " Foste derrotado...                "], "Mov": 0, "SkipTurn": False, "jogaOutraVez": False, "reset":True,"p": ""},
    {"t": " \033[1;33;38;5;174mIlha Deserta     \033[0m", "d": "\033[38;5;174m   Perdes um turno   \033[0m", "dl": [" Ficas preso numa ilha deserta,    ", " sem vento para zarpar.            ", " Esperas por ventos favoráveis.    "], "Mov": 0, "SkipTurn": True, "jogaOutraVez": False,"reset":False, "p": ""},
    {"t": " \033[1;33;38;5;174mMapa Perdido     \033[0m", "d": "\033[38;5;174m   Recua uma casa    \033[0m", "dl": [" O mapa cai ao mar!                ", " A tripulação perde o rumo.        ", " Volta um pouco atrás.             "], "Mov": -1, "SkipTurn": False, "jogaOutraVez": False, "reset":False,"p": ""},
    {"t": "                  ", "d": "                     ", "Mov": 0, "SkipTurn": False, "jogaOutraVez": False,"p":"","dl":["                                   ","                                   ","                                   "],"reset":False},
    {"t": "                  ", "d": "                     ", "Mov": 0, "SkipTurn": False, "jogaOutraVez": False,"p":"","dl":["                                   ","                                   ","                                   "],"reset":False},
    {"t": "                  ", "d": "                     ", "Mov": 0, "SkipTurn": False, "jogaOutraVez": False,"p":"","dl":["                                   ","                                   ","                                   "],"reset":False},
    {"t": "                  ", "d": "                     ", "Mov": 0, "SkipTurn": False, "jogaOutraVez": False,"p":"","dl":["                                   ","                                   ","                                   "],"reset":False},
    {"t": "                  ", "d": "                     ", "Mov": 0, "SkipTurn": False, "jogaOutraVez": False,"p":"","dl":["                                   ","                                   ","                                   "],"reset":False},
    {"t": "                  ", "d": "                     ", "Mov": 0,"SkipTurn": False, "jogaOutraVez": False,"p":"","dl":["                                   ","                                   ","                                   "],"reset":False}
]

casa1 = [
    {"t": "\033[1;31m Porto de Partida \033[0m",         "d": " \033[1;33mInício da aventura \033[0m ", "dl": [" As velas estão içadas,            ", " o vento sopra firme e             ", " parte rumo ao desconhecido!       "], "Mov": 0, "SkipTurn": False, "jogaOutraVez": False, "p": "","reset":False},
    {"t": "                  ", "d": "                     ", "Mov": 0, "SkipTurn": False, "jogaOutraVez": False,"p":"","dl":["                                   ","                                   ","                                   "],"reset":False}
]
casa25 = [
    {"t": "\033[1;31m Ilha Da Gloria   \033[0m", "d": "\033[1;33m       Vitória!      \033[0m", "dl":[ " O mar acalma-se à tua frente.     "," O destino foi alcançado.          "," A glória é tua, capitão!          "], "Mov": 0, "SkipTurn": False, "jogaOutraVez": True, "p": "","reset":False}
]
casa = list(casa1)
random.shuffle(casasTodas)
casa.extend(casasTodas)
casa.extend(casa25)

def ler_tecla():
    """
    Lê uma tecla do teclado e retorna:
    "UP", "DOWN", "ENTER" ou o caracter normal
    Funciona no Windows e Linux/macOS
    """
    if WINDOWS:
        tecla = msvcrt.getch()
        if tecla == b'\xe0':  # setas
            tecla = msvcrt.getch()
            if tecla == b'H':
                return "UP"
            elif tecla == b'P':
                return "DOWN"
        elif tecla == b'\r':
            return "ENTER"
        else:
            return tecla.decode()  # outros caracteres
    else:
        fd = sys.stdin.fileno()
        old_settings = termios.tcgetattr(fd)
        try:
            tty.setraw(fd)
            tecla = sys.stdin.read(1)
            if tecla == '\x1b':  # ESC -> setas
                segundo = sys.stdin.read(1)
                terceiro = sys.stdin.read(1)
                if terceiro == 'A':
                    return "UP"
                elif terceiro == 'B':
                    return "DOWN"
            elif tecla == '\r':
                return "ENTER"
            else:
                return tecla
        finally:
            termios.tcsetattr(fd, termios.TCSADRAIN, old_settings)


def limpar_ecra():
    if os.name == 'nt':  # Windows
        os.system('cls')
    else:  # Linux e macOS
        os.system('clear')

def tamanho_terminal():
    tamanho = shutil.get_terminal_size()
    colunasTerminal = tamanho.columns
    linhasTerminal = tamanho.lines
    return colunasTerminal, linhasTerminal


colunasTerminal, linhasTerminal = tamanho_terminal()
def mostrarRegras():
    limpar_ecra()
    printTitulo()
    print()
    print()
    printCentered("\033[1;33m===== REGRAS DO JOGO DA GLÓRIA =====\033[0m")
    print()
    printCentered("\033[1;33m1\033[0m. O objetivo é chegar à última casa do tabuleiro, chamada 'Ilha da Glória'.        ")
    printCentered("\033[1;33m2\033[0m. Cada jogador lança o dado e avança o número de casas correspondente.             ")
    printCentered("\033[1;33m3\033[0m. O jogo pode ser jogado por um mínimo de 2 e um máximo de 4 jogadores.            ")
    printCentered("\033[1;33m4\033[0m. A sequência inicial dos jogadores é gerada aleatoriamente no início de cada jogo.")
    printCentered("\033[1;33m5\033[0m. As posições das casas são todas randomizadas a cada jogo, garantindo variedade e ")
    printCentered("   surpresa.                                                                        ")
    printCentered("\033[1;33m6\033[0m. As casas têm efeitos especiais que podem fazer:                                  ")
    printCentered("       - Avançar                                                                    ")
    printCentered("       - Recuar                                                                     ")
    printCentered("       - Jogar novamente                                                            ")
    printCentered("       - Pular um turno                                                             ")
    printCentered("       - Voltar ao início do jogo                                                   ")
    printCentered("\033[1;33m7\033[0m. Para ganhar, é necessário chegar exatamente à última casa.                       ")
    printCentered("   Se o dado ultrapassar a última casa, recua o excesso de casas.                   ")
    printCentered("\033[1;33m8\033[0m. Divirta-se e boa sorte!                                                          ")
    input()

def printTitulo():
    printCentered("     _                         _          ____ _   __       _       ",33,True) #33 amarelo, 1 negrito
    printCentered("    | | ___   __ _  ___     __| | __ _   / ___| | /_/  _ __(_) __ _ ",33,True) #33 amarelo, 1 negrito
    printCentered(" _  | |/ _ \ / _` |/ _ \   / _` |/ _` | | |  _| |/ _ \| '__| |/ _` |",33,True) #33 amarelo, 1 negrito
    printCentered("| |_| | (_) | (_| | (_) | | (_| | (_| | | |_| | | (_) | |  | | (_| |",33,True) #33 amarelo, 1 negrito
    printCentered(" \___/ \___/ \__, |\___/   \__,_|\__,_|  \____|_|\___/|_|  |_|\__,_|",33,True) #33 amarelo, 1 negrito
    printCentered("             |___/        v1.0 by Fabio Felgueiras & Ricardo Cabrita",33,True) #33 amarelo, 1 negrito
    printCentered("                                                           UALG-2025",33,True) #33 amarelo, 1 negrito

def removerCodigosCores(texto):
    resultado = ""
    ignorar = False
    for c in texto:
        if c == "\033":
            ignorar = True
        elif ignorar and c == "m":
            ignorar = False
            continue
        if not ignorar:
            resultado += c
    return resultado
# imprime centrado e aplica cor apenas a texto, ignorando molduras ┌ ─ ┐ │ └ ┘
def printCentered(texto, colorCode=None, negrito=False):
    moldura = "┌┐└┘│─"
    texto_colorido = ""
    corAmeter = ""

    #criar o cdg da cor que vier para a funcao
    if colorCode:
        corAmeter = "\033["
        if negrito:
            corAmeter += "1;"
        corAmeter += str(colorCode) + "m"
        texto_colorido=corAmeter #iniciar o texto com a tag

    # fazer reset a cor antes de caracteres da moldura e cor a meter depois
    for c in texto:
        if c in moldura:
            texto_colorido += "\033[0m" + c + corAmeter
        else:
            texto_colorido +=c
    texto_colorido +="\033[0m" # fechar tag para proximos textos virem sem nenhuma config de cor
    tamanhoTexto = len(removerCodigosCores(texto_colorido))#ver o tamanho sem nenhum cdg de cores

    espacosParaCentrar = int((colunasTerminal - tamanhoTexto) / 2)
    espacosAesquerda = " " * espacosParaCentrar
    print(espacosAesquerda + texto_colorido)

def printMenu(indice):
    print()
    print()
    if indice==0:
        printCentered("┌────────────────────┐", 33, True)
        printCentered("│    Iniciar Jogo    │", 33, True)
        printCentered("└────────────────────┘", 33, True)
    else:
        printCentered("┌────────────────────┐")
        printCentered("│    Iniciar Jogo    │")
        printCentered("└────────────────────┘")

    if indice==1:
        printCentered("┌────────────────────┐", 33, True)
        printCentered("│       Regras       │", 33, True)
        printCentered("└────────────────────┘", 33, True)
    else:
        printCentered("┌────────────────────┐")
        printCentered("│       Regras       │")
        printCentered("└────────────────────┘")

    if indice==2:
        printCentered("┌────────────────────┐", 33, True)
        printCentered("│   Sobre o Criador  │", 33, True)
        printCentered("└────────────────────┘", 33, True)
    else:
        printCentered("┌────────────────────┐")
        printCentered("│   Sobre o Criador  │")
        printCentered("└────────────────────┘")

    if indice==3:
        printCentered("┌────────────────────┐", 33, True)
        printCentered("│        Sair        │", 33, True)
        printCentered("└────────────────────┘", 33, True)
    else:
        printCentered("┌────────────────────┐")
        printCentered("│        Sair        │")
        printCentered("└────────────────────┘")
def printCasa(n):
    printCentered("[ Onde estas ]                        ","38;5;250",False)
    printCentered("┌────┬───────────────────────────────┐")
    printCentered("│ "+str(n+1).zfill(2)+" │  " + casa[n]["t"]+"           │",33,True)
    printCentered("├────┘                               │")
    printCentered("│"+ casa[n]["dl"][0] +             " │")
    printCentered("│"+ casa[n]["dl"][1] +             " │")
    printCentered("│"+ casa[n]["dl"][2] +             " │")
    printCentered("│                                    │")
    printCentered("│       " + casa[n]["d"] +  "        │")
    printCentered("└────────────────────────────────────┘")

def printDuasCasasTeste(n1,n2):
    printCentered("[ Onde estavas ]                           [ Para onde navegaste ]               ","38;5;250",False)
    printCentered("┌────┬───────────────────────────────┐     ┌────┬───────────────────────────────┐")
    printCentered("│ "+str(n1+1).zfill(2)+ " │  " + casa[n1]["t"]+"           │     │ "+str(n2+1).zfill(2)+" │  " + casa[n2]["t"]+"           │",33,True)
    printCentered("├────┘                               │     ├────┘                               │")
    printCentered("│"+ casa[n1]["dl"][0] +            " │  >  │"+ casa[n2]["dl"][0] +            " │")
    printCentered("│"+ casa[n1]["dl"][1] +            " │  >  │"+ casa[n2]["dl"][1] +            " │")
    printCentered("│"+ casa[n1]["dl"][2] +            " │  >  │"+ casa[n2]["dl"][2] +            " │")
    printCentered("│                                    │     │                                    │")
    printCentered("│       " + casa[n1]["d"] + "        │     │       " + casa[n2]["d"] + "        │")
    printCentered("└────────────────────────────────────┘     └────────────────────────────────────┘")
def printTresCasasTeste(n1,n2,n3):
    printCentered("[ Onde estavas ]                           [ Para onde navegaste ]                    [ Onde foste parar ]                  ","38;5;250",False)
    printCentered("┌────┬───────────────────────────────┐     ┌────┬───────────────────────────────┐     ┌────┬───────────────────────────────┐")
    printCentered("│ "+str(n1+1).zfill(2)+ " │  " + casa[n1]["t"]+"           │     │ "+str(n2+1).zfill(2)+" │  " + casa[n2]["t"]+"           │     │ "+str(n3+1).zfill(2)+" │  " + casa[n3]["t"]+"           │",33,True)
    printCentered("├────┘                               │     ├────┘                               │     ├────┘                               │")
    printCentered("│"+ casa[n1]["dl"][0] +            " │  >  │"+ casa[n2]["dl"][0] +            " │  >  │"+ casa[n3]["dl"][0] +            " │")
    printCentered("│"+ casa[n1]["dl"][1] +            " │  >  │"+ casa[n2]["dl"][1] +            " │  >  │"+ casa[n3]["dl"][1] +            " │")
    printCentered("│"+ casa[n1]["dl"][2] +            " │  >  │"+ casa[n2]["dl"][2] +            " │  >  │"+ casa[n3]["dl"][2] +            " │")
    printCentered("│                                    │     │                                    │     │                                    │")
    printCentered("│       " + casa[n1]["d"] + "        │     │       " + casa[n2]["d"] + "        │     │       " + casa[n3]["d"] + "        │")
    printCentered("└────────────────────────────────────┘     └────────────────────────────────────┘     └────────────────────────────────────┘")
    if casa[n3]["Mov"]!=0 or casa[n3]["jogaOutraVez"] or casa[n3]["SkipTurn"] or casa[n3]["d"] == "\033[38;5;196m   Volta ao início   \033[0m":
        printCentered("                                                                                                 ( Sem Efeito )             ")

def MenuLoop():
    MenuSelected=0
    while True:
        limpar_ecra()
        printTitulo()
        printMenu(MenuSelected)
        tecla = ler_tecla()
        if tecla == "UP":
            MenuSelected=(MenuSelected-1)%4
        elif tecla == "DOWN":
            MenuSelected=(MenuSelected+1)%4
        elif tecla == "ENTER":
            if MenuSelected==3:
                break
            elif MenuSelected==2:
                about()
            elif MenuSelected==0:
                novoJogo()
            elif MenuSelected==1:
                mostrarRegras()
def showDados(numero):
    match numero:
        case 1:
            printCentered("┌─────────┐")
            printCentered("│         │")
            printCentered("│    O    │",33,True)
            printCentered("│         │")
            printCentered("└─────────┘")
        case 2:
            printCentered("┌─────────┐")
            printCentered("│       O │",33,True)
            printCentered("│         │")
            printCentered("│ O       │",33,True)
            printCentered("└─────────┘")
        case 3:
            printCentered("┌─────────┐")
            printCentered("│       O │",33,True)
            printCentered("│    O    │",33,True)
            printCentered("│ O       │",33,True)
            printCentered("└─────────┘")
        case 4:
            printCentered("┌─────────┐")
            printCentered("│ O     O │",33,True)
            printCentered("│         │")
            printCentered("│ O     O │",33,True)
            printCentered("└─────────┘")
        case 5:
            printCentered("┌─────────┐")
            printCentered("│ O     O │",33,True)
            printCentered("│    O    │",33,True)
            printCentered("│ O     O │",33,True)
            printCentered("└─────────┘")
        case 6:
            printCentered("┌─────────┐")
            printCentered("│ O  O  O │",33,True)
            printCentered("│         │")
            printCentered("│ O  O  O │",33,True)
            printCentered("└─────────┘")

def UI_printPlayersInfo():
        areaParaNome=36
        print("\033[1;38;5;250m─[Jogadores]──────────────────────")
        for i in range (1, numeroDeJogadores):
            linhaAPrintar=" "
            if i == TurnoDoJogador:
                linhaAPrintar+=" \033[1;33m-> \033[0m"

            linhaAPrintar+="["+str(jogadores[i]["posicao"]+1).zfill(2)+"] "
            linhaAPrintar+=playersInfo[i-1]

            if jogadores[i]["SkipTurn"]:
                linhaAPrintar+= "\033[1;33m ( Passa Turno )\033[0m"
            if jogadores[i]["jogaOutraVez"]:
                linhaAPrintar+= " \033[1;33m( Joga de Novo )\033[0m"

            print(linhaAPrintar + (" " * (areaParaNome - len(removerCodigosCores(linhaAPrintar)))))
        print("\033[1;38;5;250m──────────────────────────────────")
def RodarDados():
    limpar_ecra()
    printTitulo()
    UI_printPlayersInfo()
    printCentered(playersInfo[TurnoDoJogador-1], None, True)
    print()
    printCentered("Pressiona qualquer tecla para rodar os dados.",33,True)
    print()
    print()
    printCentered("┌─────────┐")
    printCentered("│         │")
    printCentered("│    ?    │",33,True)
    printCentered("│         │")
    printCentered("└─────────┘")
    print()
    printCasa(jogadores[TurnoDoJogador]["posicao"])
    input()
    for i in range(150):
        limpar_ecra()
        printTitulo()
        for o in range((int(linhasTerminal/2)-5)-7):
            print()
        showDados(i%6+1)
    numero = random.randint(1, 6)
    limpar_ecra()
    printTitulo()
    UI_printPlayersInfo()
    printCentered(playersInfo[TurnoDoJogador-1], None, True)
    print()
    print()
    showDados(numero)
    print()
    print()
    #printCasa(jogadores[TurnoDoJogador]["posicao"])
    printCentered("Navegaste \033[1;33m"+str(numero)+"\033[0m casas..." )
    print()


    posicaoParaOndeNavegou=jogadores[TurnoDoJogador]["posicao"]+numero

    #se passar da casa final tem que recuar as casas a mais
    if posicaoParaOndeNavegou>24:
        posicaoParaOndeNavegou=posicaoParaOndeNavegou - (posicaoParaOndeNavegou-24-1)

    printDuasCasasTeste(jogadores[TurnoDoJogador]["posicao"],posicaoParaOndeNavegou)


    jogadores[TurnoDoJogador]["jogaOutraVez"]=casa[posicaoParaOndeNavegou]["jogaOutraVez"]
    jogadores[TurnoDoJogador]["SkipTurn"]=casa[posicaoParaOndeNavegou]["SkipTurn"]

    if(casa[posicaoParaOndeNavegou]["Mov"]!=0 or casa[posicaoParaOndeNavegou]["reset"] ):
        time.sleep(1.2)  # pausa de 1 segundo
        limpar_ecra()
        printTitulo()
        UI_printPlayersInfo()
        printCentered(playersInfo[TurnoDoJogador-1], None, True)
        print()
        print()
        showDados(numero)
        print()
        print()
        printCentered("Navegaste \033[1;33m"+str(numero)+"\033[0m casas..." )
        print()
        casaOndeFica = posicaoParaOndeNavegou + casa[posicaoParaOndeNavegou]["Mov"]
        if casa[posicaoParaOndeNavegou]["reset"]:
            casaOndeFica=0
        printTresCasasTeste(jogadores[TurnoDoJogador]["posicao"],posicaoParaOndeNavegou,casaOndeFica)
        posicaoParaOndeNavegou=casaOndeFica


    return posicaoParaOndeNavegou
def about():
        limpar_ecra()
        printTitulo()
        print()
        print()
        printCentered("┌─[ Sobre o Criador ]───────────────────────────────────────────────┐")
        printCentered("│ Projeto criado por Fábio Felgueiras e Ricardo Cabrita             │")
        printCentered("│ no âmbito do curso CTESP em Sistemas e Tecnologias de Informação, │")
        printCentered("│ disciplina de Programação.                                        │")
        printCentered("│ Um pequeno jogo da Glória desenvolvido para prática e diversão!   │")
        printCentered("└───────────────────────────────────────────────────────────────────┘")
        printCentered("Pressiona qualquer tecla para sair.", 33,True)
        input()


def actualizarPosicoes():
    global casa
    tamanhoCasa=17
    for i in range(25):
        tamanhoTexto=0
        campo=" "
        if jogadores[1]["posicao"]==i:
            campo+="\033[1;38;5;196m[P1]\033[0m"
            tamanhoTexto+=4
        if jogadores[2]["posicao"]==i:
            campo+="\033[1;38;5;118m[P2]\033[0m"
            tamanhoTexto+=4
        if jogadores[3]["posicao"]==i:
            campo+="\033[1;38;5;226m[P3]\033[0m"
            tamanhoTexto+=4
        if jogadores[4]["posicao"]==i:
            campo+="\033[1;38;5;21m[P4]\033[0m"
            tamanhoTexto+=4
        if campo==" ":
            campo=" " * tamanhoCasa+ " "
        else:
            campo=campo+(tamanhoCasa-tamanhoTexto) * " "
        casa[i]["p"]=campo

def updatePlayerInfo():
    global playersInfo
    playersInfo=[
        "\033[1;38;5;196mJogador 1:\033[0m " +jogadores[1]["nome"],
        "\033[1;38;5;118mJogador 2:\033[0m " +jogadores[2]["nome"],
        "\033[1;38;5;226mJogador 3:\033[0m " +jogadores[3]["nome"],
        "\033[1;38;5;21mJogador 4:\033[0m " +jogadores[4]["nome"]
    ]
def printTabuleiro():
    global TurnoDoJogador
    limpar_ecra()
    printTitulo()
    tamanhoTabuleiro=113
    espacosParaCentrar=int((colunasTerminal-tamanhoTabuleiro)/2)
    espacosAesquerda="";
    for i in range(espacosParaCentrar):
        espacosAesquerda+=" "

    P1 = "\033[1;38;5;196mJogador 1:\033[0m " +jogadores[1]["nome"]
    P2 = "\033[1;38;5;118mJogador 2:\033[0m " +jogadores[2]["nome"]
    P3 = "\033[1;38;5;226mJogador 3:\033[0m " +jogadores[3]["nome"]
    P4 = "\033[1;38;5;21mJogador 4:\033[0m " +jogadores[4]["nome"]
    UI_printPlayersInfo()
    actualizarPosicoes()

    print(espacosAesquerda+"┌──┬──────────────────┐                                                                 ┌──┬──────────────────┐  ")
    print(espacosAesquerda+"│\033[1;33m01\033[0m│"+casa[0]["t"]+"├──┬──────────────────┬──┬──────────────────┬──┬──────────────────┤\033[1;33m05\033[0m│"+casa[4]["t"]+"│  ")
    print(espacosAesquerda+"├──┘       ⚓         │\033[1;33m02\033[0m│"+casa[1]["t"]+  "│\033[1;33m03\033[0m│"+casa[2]["t"]+"│\033[1;33m04\033[0m│"+casa[3]["t"]+"├──┘"+casa[4]["p"]+  "│  ")
    print(espacosAesquerda+"│"+casa[0]["d"]+     "├──┘"+casa[1]["p"]+  "├──┘"+casa[2]["p"]+  "├──┘"+casa[3]["p"]+  "│"+casa[4]["d"]+  "│  ")
    print(espacosAesquerda+"│   "+casa[0]["p"]+  "│"+casa[1]["d"]+     "│"+casa[2]["d"]+     "│"+casa[3]["d"]+     "├─┬──┬────────────────┴─┐")
    print(espacosAesquerda+"└─────────────────────┴─────────────────────┴─────────────────────┴─────────────────────┘ │\033[1;33m06\033[0m│"+casa[5]["t"]+"│")
    print(espacosAesquerda+"  ┌──┬──────────────────┬──┬──────────────────┬──┬──────────────────┬──┬──────────────────┼──┘"+casa[5]["p"]+  "│")
    print(espacosAesquerda+"  │\033[1;33m10\033[0m│"+casa[9]["t"]+"│\033[1;33m09\033[0m│"+casa[8]["t"]+"│\033[1;33m08\033[0m│"+casa[7]["t"]+"│\033[1;33m07\033[0m│"+casa[6]["t"]+"│"+casa[5]["d"]+  "│")
    print(espacosAesquerda+"  ├──┘"+casa[9]["p"]+  "├──┘"+casa[8]["p"]+  "├──┘"+casa[7]["p"]+  "├──┘"+casa[6]["p"]+  "├─────────────────────┘")
    print(espacosAesquerda+"  │"+casa[9]["d"]+     "│"+casa[8]["d"]+     "│"+casa[7]["d"]+     "│"+casa[6]["d"]+     "│")
    print(espacosAesquerda+"┌─┴┬──────────────────┬─┴─────────────────────┴─────────────────────┴─────────────────────┘                      ")
    print(espacosAesquerda+"│\033[1;33m11\033[0m│"+casa[10]["t"]+"├──┬──────────────────┬──┬──────────────────┬──┬──────────────────┬──┬──────────────────┐  ")
    print(espacosAesquerda+"├──┘"+casa[10]["p"]+ "│\033[1;33m12\033[0m│"+casa[11]["t"]+"│\033[1;33m13\033[0m│"+casa[12]["t"]+"│\033[1;33m14\033[0m│"+casa[13]["t"]+"│\033[1;33m15\033[0m│"+casa[14]["t"]+"│  ")
    print(espacosAesquerda+"│"+casa[10]["d"]+    "├──┘"+casa[11]["p"]+ "├──┘"+casa[12]["p"]+ "├──┘"+casa[13]["p"]+ "├──┘"+casa[14]["p"]+ "│  ")
    print(espacosAesquerda+"└─────────────────────┤"+casa[11]["d"]+    "│"+casa[12]["d"]+    "│"+casa[13]["d"]+    "│"+casa[14]["d"]+    "│  ")
    print(espacosAesquerda+"                      └─────────────────────┴─────────────────────┴─────────────────────┴─┬──┬────────────────┴─┐")
    print(espacosAesquerda+"  ┌──┬──────────────────┬──┬──────────────────┬──┬──────────────────┬──┬──────────────────┤\033[1;33m16\033[0m│"+casa[15]["t"]+"│")
    print(espacosAesquerda+"  │\033[1;33m20\033[0m│"+casa[19]["t"]+"│\033[1;33m19\033[0m│"+casa[18]["t"]+"│\033[1;33m18\033[0m│"+casa[17]["t"]+"│\033[1;33m17\033[0m│"+casa[16]["t"]+"├──┘"+casa[15]["p"]+ "│")
    print(espacosAesquerda+"  ├──┘"+casa[19]["p"]+ "├──┘"+casa[18]["p"]+ "├──┘"+casa[17]["p"]+ "├──┘"+casa[16]["p"]+ "│"+casa[15]["d"]+  "│")
    print(espacosAesquerda+"  │"+casa[19]["d"]+    "│"+casa[18]["d"]+    "│"+casa[17]["d"]+    "│"+casa[16]["d"]+    "├─────────────────────┘")
    print(espacosAesquerda+"┌─┴┬──────────────────┬─┴─────────────────────┴─────────────────────┴─────────────────────┘                      ")
    print(espacosAesquerda+"│\033[1;33m21\033[0m│"+casa[20]["t"]+"├──┬──────────────────┬──┬──────────────────┬──┬──────────────────┬──┬──────────────────┐  ")
    print(espacosAesquerda+"├──┘"+casa[20]["p"]+ "│\033[1;33m22\033[0m│"+casa[21]["t"]+"│\033[1;33m23\033[0m│"+casa[22]["t"]+"│\033[1;33m24\033[0m│"+casa[23]["t"]+"│\033[1;33m25\033[0m│"+casa[24]["t"]+"│  ")
    print(espacosAesquerda+"│"+casa[20]["d"]+    "├──┘"+casa[21]["p"]+ "├──┘"+casa[22]["p"]+ "├──┘"+casa[23]["p"]+ "├──┘"+casa[24]["p"]+ "│  ")
    print(espacosAesquerda+"└─────────────────────┤"+casa[21]["d"]+    "│"+casa[22]["d"]+    "│"+casa[23]["d"]+    "│          🏆         │  ")
    print(espacosAesquerda+"                      └─────────────────────┴─────────────────────┴─────────────────────┤"+casa[24]["d"]+    "│  ")
    print(espacosAesquerda+"                                                                                        └─────────────────────┘  ")





def novoJogo():
    global jogadores
    global numeroDeJogadores
    jogadores = {
        1: {"nome": "?", "posicao": -1,"jogaOutraVez":False, "SkipTurn":False},
        2: {"nome": "?", "posicao": -1,"jogaOutraVez":False, "SkipTurn":False},
        3: {"nome": "?", "posicao": -1,"jogaOutraVez":False, "SkipTurn":False},
        4: {"nome": "?", "posicao": -1,"jogaOutraVez":False, "SkipTurn":False}
    }
    nPlayers=1
    while nPlayers<=4:
        limpar_ecra()
        printTitulo()
        print()
        print()
        printCentered("┌─[ Novo Jogo: A Sorte Está Lançada! ]─────────────┐",33,True)
        printCentered("│                                                  │")
        printCentered("│  O destino está prestes a ser decidido...        │")
        printCentered("│  Mas primeiro, precisamos conhecer os jogadores! │")
        printCentered("│                                                  │")
        printCentered("│   \033[1;38;5;196m[P1]\033[0m Nome: " +jogadores[1]["nome"] + (36-len(jogadores[1]["nome"]))*" "+ "│")
        printCentered("│   \033[1;38;5;118m[P2]\033[0m Nome: " +jogadores[2]["nome"] + (36-len(jogadores[2]["nome"]))*" "+ "│")
        printCentered("│   \033[1;38;5;226m[P3]\033[0m Nome: " +jogadores[3]["nome"] + (36-len(jogadores[3]["nome"]))*" "+ "│")
        printCentered("│   \033[1;38;5;21m[P4]\033[0m Nome: " +jogadores[4]["nome"] + (36-len(jogadores[4]["nome"]))*" "+ "│")
        printCentered("│                                                  │")
        printCentered("│   Deixe um nome em branco para o jogo começar!   │",33,True)
        printCentered("└──────────────────────────────────────────────────┘")

        nomePre = input("\033[1;33m[Player " + str(nPlayers) + "] Introduza o nome:\033[0m ")
        nome=""
        #limprar a o input de caracteres manhosos muitos espacos e max size
        ultimoEraEspaco = False
        for c in nomePre:
            if c.isalnum():
                nome += c
                ultimoEraEspaco = False
            elif c.isspace() and not ultimoEraEspaco:
                nome += " "
                ultimoEraEspaco = True
        nome = nome.strip()[:36]

        # ver se o nome ja existe
        nome_existe = False
        for j in jogadores.values():
            if j["nome"].lower() == nome.lower():  # ignorar maiusculas
                nome_existe = True
                break

        #adicionar
        if nome_existe==False:
            if nome=="":
                if nPlayers>2:
                    break
            else:
                jogadores[nPlayers]["nome"]= nome
                jogadores[nPlayers]["posicao"]= 0
                nPlayers+=1


    # Baralhar
    nomesJogadores =[]
    for i in range(1,5):
        if jogadores[i]["nome"] != "?":
            nomesJogadores.append(jogadores[i]["nome"])

    random.shuffle(nomesJogadores)
    for i in range(len(nomesJogadores)):
        jogadores[i+1]["nome"] = nomesJogadores[i]

    limpar_ecra()
    printTitulo()
    print()
    print()
    printCentered("┌─[ Novo Jogo ( Baralhar Sequencia )]──────────────┐",33,True)
    printCentered("│                                                  │")
    printCentered("│  Os ventos do destino baralharam os mapas!       │")
    printCentered("│  A ordem dos navegadores foi escolhida ao acaso. │")
    printCentered("│                                                  │")
    printCentered("│   \033[1;38;5;196m[P1]\033[0m Nome: " +jogadores[1]["nome"] + (36-len(jogadores[1]["nome"]))*" "+ "│")
    printCentered("│   \033[1;38;5;118m[P2]\033[0m Nome: " +jogadores[2]["nome"] + (36-len(jogadores[2]["nome"]))*" "+ "│")
    printCentered("│   \033[1;38;5;226m[P3]\033[0m Nome: " +jogadores[3]["nome"] + (36-len(jogadores[3]["nome"]))*" "+ "│")
    printCentered("│   \033[1;38;5;21m[P4]\033[0m Nome: " +jogadores[4]["nome"] + (36-len(jogadores[4]["nome"]))*" "+ "│")
    printCentered("│                                                  │")
    printCentered("│     Que a sorte e o mar vos sejam favoráveis!    │")
    printCentered("└──────────────────────────────────────────────────┘")
    print()
    printCentered("┌──────────────────────────────────────────────────────────────┐")
    printCentered("│  Pressiona qualquer tecla para levantar âncoras e dar início │",33,True)
    printCentered("│                        a esta jornada!                       │",33,True)
    printCentered("└──────────────────────────────────────────────────────────────┘")

    updatePlayerInfo()
    numeroDeJogadores=nPlayers
    input()
    gameLoop()

def printVitoria():
    limpar_ecra()
    printTitulo()
    UI_printPlayersInfo()
    print()
    print()
    printCentered("🏆 PARABÉNS, AVENTUREIRO! 🏆",33,True)
    print()
    printCentered(playersInfo[TurnoDoJogador-1])
    print()
    printCentered("\033[1;36mConseguiste alcançar a Ilha da Glória!\033[0m")
    printCentered("\033[1;36mApós uma longa e corajosa jornada,\033[0m")
    printCentered("\033[1;36mostentaste a vitória merecida!\033[0m")
    print()
    printCentered("\033[1;33mA tua lenda ficará nos mares!\033[0m")


    print()
    printCentered("┌────────────────────────────────────────────────────────┐")
    printCentered("│  Pressiona qualquer tecla para voltar ao menu inicial. │",33,True)
    printCentered("└────────────────────────────────────────────────────────┘")

    input()
def gameLoop():
    global TurnoDoJogador
    global jogadores

    while True:
        #verificar vitoria
        if jogadores[TurnoDoJogador]["posicao"]==24:
            printVitoria()
            input()
            break;
        limpar_ecra()
        printTabuleiro()
        print("Nobre jogador \"" + playersInfo[TurnoDoJogador-1] + "\", o dado aguarda o teu toque.")
        printCentered("┌────────────────────────────────────────────────────────┐")
        printCentered("│ Pressiona qualquer tecla para pegar no dado da fortuna │",33,True)
        printCentered("└────────────────────────────────────────────────────────┘")

        input()
        novaPosicao=RodarDados()
        jogadores[TurnoDoJogador]["posicao"]=novaPosicao

        #printCasa(jogadores[TurnoDoJogador]["posicao"])
        printCentered("┌────────────────────────────────────────────────────────┐")
        printCentered("│         Pressiona qualquer tecla para continuar        │",33,True)
        printCentered("└────────────────────────────────────────────────────────┘")
        input()
        if jogadores[TurnoDoJogador]["jogaOutraVez"]:
            jogadores[TurnoDoJogador]["jogaOutraVez"]=False
            continue #volta ao inicio do loop

        TurnoDoJogador = (TurnoDoJogador+1) % numeroDeJogadores
        if TurnoDoJogador == 0:
            TurnoDoJogador = 1

        if jogadores[TurnoDoJogador]["SkipTurn"]:
            jogadores[TurnoDoJogador]["SkipTurn"]=False
            TurnoDoJogador = (TurnoDoJogador+1) % numeroDeJogadores

        if TurnoDoJogador == 0:
            TurnoDoJogador = 1
        #print("TurnoDoJogador:"+ str(TurnoDoJogador))
#printVitoria()
#printTabuleiro()
#printTitulo()
#input()
if __name__ == "__main__":
    MenuLoop()
#print(listaCasaDeJogo[1]["Titulo"])
#print(listaCasaDeJogo[1]["Desc"])
#printTabuleiro()

#titulos 18
#Texto 21


#─ (196)  linha horizontal
#│ (179)  linha vertical
#┌ (218)  canto superior esquerdo
#┐ (191)  canto superior direito
#└ (192)  canto inferior esquerdo
#┘ (217)  canto inferior direito
#├ (195)  ligação esquerda
#┤ (180)  ligação direita
#┬ (194)  ligação em cima
#┴ (193)  ligação em baixo
#┼ (197)  cruzamento

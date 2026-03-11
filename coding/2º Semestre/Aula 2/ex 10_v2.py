
# Ex 10. Considere o problema que pretende implementar um sistema de gestão de equipas
# pro-gaming. Faça a implementação do sistema de acordo com a descrição abaixo.
#   (a) Descrição do Domínio
#       Considere um sistema para gestão de equipas de competição eletrónica. O sistema
#       deve ser composto por três entidades: Equipa (Team), Treinador (Coach) e Equipamento (Setup).
#  
#   (b) Diagrama de Classes e Estrutura
#       Implemente o sistema respeitando a seguinte organização de classes. Note que todos os
#       atributos de dados devem ser protegidos (utilizando o prefixo _). O acesso aos mesmos
#       deve ser mediado por decoradores @property (getters) e setters.
#       Classe Coach:
#           •Atributos: _nome, _nickname.
#           •Método: obter_apresentacao(): Retorne uma string que combine o nome e o
#            nickname do treinador.
#       Classe GamingSetup:
#           •Atributos: _cpu, _gpu, _ram (inteiro).
#           •Regra: O setter da RAM deve impedir a atribuição de valores inferiores a 8 (GB).
#       Classe Team:
#           •Atributos: _nome_equipa, _treinador (instância de Coach), _setup (instância de
#            GamingSetup), _pontos.
#           •Métodos:
#             – adicionar_pontos(valor): Incremente o atributo _pontos com o valor recebido.
#             – exibir_perfil(): Imprima um resumo da equipa, incluindo o nickname do
#               treinador e o modelo do processador (CPU) do equipamento associado.
#    (c) Requisitos de Implementação
#       O aluno deve cumprir os seguintes requisitos funcionais:
#          i. Encapsulamento: Utilize o decorador @property para a leitura dos atributos e o res-
#             petivo @setter para a modificação, garantindo a integridade dos dados (ex: impedir
#             nomes vazios ou valores negativos).
#         ii. Composição: Ao criar uma instância de Team, assegure-se de que esta contém ob-
#             jetos válidos das classes Coach e GamingSetup.
#        iii. Persistência (Módulo Pickle):
#                •Implemente uma funcionalidade que permita gravar a lista de equipas num fi-
#                 cheiro binário.
#                •Implemente uma funcionalidade que permita carregar os dados do ficheiro para
#                 a memória ao iniciar a aplicação.
#         iv. Interface Interativa: Crie um menu que permita ao utilizador:
#                •Inserir uma nova equipa (recolhendo também dados do treinador e setup).
#                •Listar todas as equipas registadas.
#                •Guardar e Sair.

import sys, pickle, os
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import fflib.fflib as ff

class Team:

    lista_teams= []
    def __init__(self, nome_equipa, treinador, setup, pontos=0):
        if not isinstance(treinador, Coach):
            raise TypeError("invalid type of data")
        if not isinstance(setup, Setup):
            raise TypeError("invalid type of data")
        self.nome_equipa = nome_equipa
        self.treinador   = treinador #(instância de Coach)
        self.setup       = setup #(instância de GamingSetup)
        self.pontos      = pontos

        Team.lista_teams.append(self)
    
    @staticmethod
    def Save_Teams():
        with open("teams_list.pkl", "wb") as f:
            pickle.dump(Team.lista_teams, f)

    @staticmethod
    def Load_Teams():
        with open("teams_list.pkl", "rb") as f:
            Team.lista_teams = pickle.load(f)

    @property
    def nome_equipa(self):
        return self._nome_equipa

    @nome_equipa.setter
    def nome_equipa(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        self._nome_equipa = novo_valor

    @property
    def treinador(self):
        return self._treinador

    @treinador.setter
    def treinador(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        self._treinador = novo_valor

    @property
    def setup(self):
        return self._setup

    @setup.setter
    def setup(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        self._setup = novo_valor

    @property
    def pontos(self):
        return self._pontos

    @pontos.setter
    def pontos(self, novo_valor):
        if novo_valor is None or novo_valor < 0:
            raise ValueError("we dont accept empty values or bellow 0")
        self._pontos = novo_valor

    def adicionar_pontos(self, valor):
        self._pontos+=valor

    def exibir_perfil(self): 
        resumoTeam=f"Treinador Nickname: {self._treinador._nickname}\nModelo Processador: {self._setup._cpu}"

     
class Coach:
    def __init__(self, nome, nickname):
        self.nome     = nome
        self.nickname = nickname
    
    @property
    def nome(self):
        return self._nome

    @nome.setter
    def nome(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        self._nome = novo_valor
    
    @property
    def nickname(self):
        return self._nickname

    @nickname.setter
    def nickname(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        self._nickname = novo_valor



    def obter_apresentacao(self):
        return f"Nome:{self._nome}\nNickname:{self._nickname}"

class Setup:
    def __init__(self,cpu,gpu,ram):
        self.cpu = cpu
        self.gpu = gpu
        self.ram = ram

    @property
    def ram(self):
        return self._ram

    @ram.setter
    def ram(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        if not isinstance(novo_valor, int):
            raise TypeError("invalid type of data")
        if novo_valor < 8:
            raise ValueError("value must be higher then 8GB")
        self._ram = novo_valor

    @property
    def cpu(self):
        return self._cpu

    @cpu.setter
    def cpu(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        self._cpu = novo_valor

    @property
    def gpu(self):
        return self._gpu

    @gpu.setter
    def gpu(self, novo_valor):
        if novo_valor is None:
            raise ValueError("we dont accept empty values")
        self._gpu = novo_valor

sair=False
if os.path.exists("teams_list.pkl"):
    Team.Load_Teams()

while not sair:
    print("1 - Introduzir Nova Equipa")
    print("2 - Listar Equipas")
    print("3 - Gravar e Sair")
    opcao_menu = ff.ler(int, "")
    match opcao_menu:
        case 1:
            print("Nova Equipa:")
            print("Treinador:")
            nome_treinador=ff.ler(str,"   Nome do Treinador:")
            nickname_treinador=ff.ler(str,"   Nickname do Treinador:")
            treinador = Coach(nome_treinador,nickname_treinador)
            print("Gaming Setup:")
            cpu=ff.ler(str,"   Qual CPU (Processador):")
            gpu=ff.ler(str,"   Qual GPU (Grafica):")
            ram=0
            while ram < 8:
                ram=ff.ler(int,"   Quanto de Ram (em GB):")
                if ram< 8:
                    print("Ram must be 8GB or higher")
            setup_gaming= Setup(cpu,gpu,ram)
            print("Team:")
            nome_equipa=ff.ler(str, "   Nome da Team:")
            pontos_equipa=ff.ler(int, "   Pontos da Team:")
            equipa= Team(nome_equipa, treinador, setup_gaming, pontos_equipa)

        case 2:
            print(f"Lista de Todas As {len(Team.lista_teams)} Equipas:")
            for team in Team.lista_teams:
                print(f"Equipa: {team.nome_equipa}")
                print(f"  Treinador:")
                print(f"    Treinador Nome: {team.treinador.nome}")
                print(f"    Treinador Nickname: {team.treinador.nickname}")
                print(f"  Setup:")
                print(f"    CPU: {team.setup.cpu}")
                print(f"    GPU: {team.setup.gpu}")
                print(f"    RAM: {team.setup.ram}GB")
                print("")
            print("")
        case 3:
            print("Gravar e sair")
            Team.Save_Teams()
            sair=True

    
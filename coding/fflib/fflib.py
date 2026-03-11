

def ler(tipo=int, mensagem="Introduz um valor: "):
    while True:
        try:
            valor=tipo(input(mensagem))
            if tipo==str and not valor.replace(" ", "").isalnum():
                 print(f"Valor inválido. Tens de introduzir um valor do tipo {tipo.__name__}.")
                 continue
            return valor
        except ValueError:
            print(f"Valor inválido. Tens de introduzir um valor do tipo {tipo.__name__}.")

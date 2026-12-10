# =========================================================================
# LISTEX 001 - Questão 8.a: Conversor de Decimal para Binário
# =========================================================================

def decimal_para_binario(decimal: int) -> str:
    if decimal == 0:
        return "0"

    binario = ""
    quociente = decimal

    while quociente > 0:
        resto = quociente % 2          # Equivalente ao 'mod' do VisuAlg
        binario = str(resto) + binario # Adiciona o dígito à esquerda
        quociente //= 2                # Equivalente ao 'div' do VisuAlg

    return binario


def main():
    print("=== CONVERSOR DECIMAL -> BINÁRIO ===")
    while True:
        try:
            numero = int(input("Digite um número inteiro não negativo (>= 0): "))
            if numero >= 0:
                break
            print("[Erro] Digite um valor maior ou igual a zero.")
        except ValueError:
            print("[Erro] Entrada inválida. Digite apenas números inteiros.")

    resultado = decimal_para_binario(numero)
    print(f"\nDecimal: {numero}  -->  Binário: {resultado}")


if __name__ == "__main__":
    main()

# =========================================================================
# LISTEX 001 - Questão 15: Estatísticas de Números (Parada com 0)
# =========================================================================

def main():
    print("=== ANALISADOR ESTATÍSTICO DE NÚMEROS ===")
    print("Digite os números desejados (digite 0 para encerrar):\n")

    numeros = []

    while True:
        try:
            valor = float(input(f"{len(numeros) + 1}º número: "))
            if valor == 0:
                break
            numeros.append(valor)
        except ValueError:
            print("[Erro] Digite um número válido.")

    print("\n" + "=" * 42)
    if not numeros:
        print("Nenhum número válido foi digitado antes do 0.")
    else:
        total = len(numeros)
        soma = sum(numeros)
        media = soma / total
        maior = max(numeros)
        menor = min(numeros)

        print(f"Total de números válidos: {total}")
        print(f"Soma total:               {soma:.2f}")
        print(f"Média aritmética:         {media:.2f}")
        print(f"Maior número digitado:    {maior:.2f}")
        print(f"Menor número digitado:    {menor:.2f}")
    print("=" * 42)


if __name__ == "__main__":
    main()

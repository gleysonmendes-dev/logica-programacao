# =========================================================================
# LISTEX 002 - Exercício 3: N-ésimo Termo de Fibonacci (Lista + Laço)
# =========================================================================

def fibonacci_enesimo(n: int) -> int:
    # Termos iniciais clássicos: 1º = 0, 2º = 1
    if n == 1:
        return 0
    if n == 2:
        return 1

    fib = [0, 1]
    for _ in range(2, n):
        fib.append(fib[-1] + fib[-2])

    return fib[-1]


def main():
    print("=== N-ÉSIMO TERMO DE FIBONACCI (PYTHON) ===")
    while True:
        try:
            n = int(input("Qual posição da sequência deseja consultar (>= 1, ex.: 168)? "))
            if n >= 1:
                break
            print("[Erro] Informe uma posição maior ou igual a 1.")
        except ValueError:
            print("[Erro] Digite um número inteiro válido.")

    termo = fibonacci_enesimo(n)
    print(f"\nO {n}º número da sequência de Fibonacci é:\n{termo}")


if __name__ == "__main__":
    main()

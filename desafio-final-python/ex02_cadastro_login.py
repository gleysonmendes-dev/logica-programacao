# =========================================================================
# LISTEX 001 - Questão 11: Sistema de Cadastro e Login com Validação
# =========================================================================

def main():
    print("=== CADASTRO ===")
    usuario_cad = input("Crie um nome de usuário: ").strip()
    senha_cad = input("Crie uma senha: ").strip()

    print("\n=== LOGIN ===")
    usuario_login = input("Usuário: ").strip()
    senha_login = input("Senha: ").strip()

    user_ok = (usuario_login == usuario_cad)
    senha_ok = (senha_login == senha_cad)

    print()
    if user_ok and senha_ok:
        print("BEM-VINDO À ÁREA RESTRITA.")
    elif user_ok and not senha_ok:
        print("SENHA INCORRETA")
    elif not user_ok and senha_ok:
        print("USUÁRIO INCORRETO")
    else:
        print("DADOS INCORRETOS")


if __name__ == "__main__":
    main()

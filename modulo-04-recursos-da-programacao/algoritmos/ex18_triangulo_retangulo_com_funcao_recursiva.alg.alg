algoritmo "Triangulo_Retangulo_Funcao_Recursiva"

// Disciplina : Lógica de Programação
// Professor  : Marcio Santos
// Descrição  : Triangulo Retangulo Com Função Recursiva

// =========================================================================
// RESUMO DO ALGORITMO:
// Este programa desenha um triângulo retângulo na tela usando uma FUNÇÃO
// RECURSIVA (uma função que chama a si mesma até atingir um caso base).
//
// O QUE ELE FAZ:
// 1. Recebe a `altura` e a `base` (largura) desejadas para o triângulo.
// 2. Valida se altura e base são maiores que zero.
// 3. Executa a função recursiva `desenharLinhaRecursivo(linhaAtual, altura, base)`:
//    - Caso base: quando `linhaAtual > altura`, para a recursão e retorna
//      `verdadeiro`.
//    - Passo recursivo: calcula a quantidade proporcional de `*` da linha
//      atual, imprime na tela e invoca a própria função para `linhaAtual + 1`.
// 4. Mantém o suporte a tamanhos dinâmicos (ex: 10 e 10, ou 10 e 15).
// =========================================================================

var
   alt, larg: inteiro
   executou: logico

// --- FUNÇÃO AUXILIAR RECURSIVA PARA IMPRIMIR '*' NA MESMA LINHA ---
// Em vez de usar `para j de 1 ate estrelas faca`, imprimimos um '*' e
// chamamos a função novamente com `restantes - 1` até chegar a 0.
funcao imprimirEstrelasRecursivo(restantes: inteiro): logico
var
   ok: logico
inicio
   // Caso base: não há mais estrelas para imprimir nesta linha
   se (restantes <= 0) entao
      retorne verdadeiro
   senao
      escreva("* ")
      ok <- imprimirEstrelasRecursivo(restantes - 1)
      retorne ok
   fimse
fimfuncao

// --- FUNÇÃO PRINCIPAL RECURSIVA (PERCORRE AS LINHAS / ALTURA) ---
funcao desenharTrianguloRecursivo(linhaAtual, altura, base: inteiro): logico
var
   estrelasLinha: inteiro
   ok: logico
inicio
   // Validação inicial apenas na primeira chamada (linha 1)
   se (linhaAtual = 1) e ((altura <= 0) ou (base <= 0)) entao
      escreval("[Erro] A altura e a base devem ser maiores que zero.")
      retorne falso
   fimse

   // Caso base da altura: já desenhamos todas as linhas necessárias
   se (linhaAtual > altura) entao
      retorne verdadeiro
   senao
      // Calcula quantos '*' entram nesta linha de forma proporcional à base
      estrelasLinha <- int((linhaAtual * base) / altura)

      // Garante pelo menos 1 '*' na linha atual
      se (estrelasLinha < 1) entao
         estrelasLinha <- 1
      fimse

      // Desenha os '*' da linha atual usando recursão
      ok <- imprimirEstrelasRecursivo(estrelasLinha)

      // Quebra a linha após terminar os '*' da altura atual
      escreval("")

      // Passo recursivo: avança para a próxima linha (linhaAtual + 1)
      retorne desenharTrianguloRecursivo(linhaAtual + 1, altura, base)
   fimse
fimfuncao

// --- BLOCO PRINCIPAL ---
inicio
   escreval("=== DESENHO DE TRIÂNGULO RETÂNGULO (RECURSIVO) ===")
   escreva("Digite a ALTURA do triângulo: ")
   leia(alt)

   escreva("Digite a BASE (largura) do triângulo: ")
   leia(larg)

   escreval("")
   // Começamos sempre na linha 1
   executou <- desenharTrianguloRecursivo(1, alt, larg)

   // Exemplos de chamada direta (se quiser testar sem digitar):
   // executou <- desenharTrianguloRecursivo(1, 10, 10)
   // executou <- desenharTrianguloRecursivo(1, 10, 15)

   se (executou) entao
      escreval("")
      escreval("Triângulo recursivo desenhado com sucesso!")
   fimse
fimalgoritmo
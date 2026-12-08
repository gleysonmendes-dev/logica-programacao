algoritmo "Triangulo_Retangulo_Com_Funcao"

// Disciplina : Lógica de Programação
// Professor  : Marcio Santos
// Descrição  : Triangulo Retangulo Com Função

// =========================================================================

// RESUMO DO ALGORITMO:
// Este programa desenha um triângulo retângulo na tela a partir de uma
// FUNÇÃO que recebe dois parâmetros: altura e base (largura).
//
// O QUE ELE FAZ:
// 1. Define a função `desenharTriangulo(altura, base: inteiro): logico`.
// 2. Valida se altura e base são maiores que zero.
// 3. Usa dois laços `para` (linhas e colunas/estrelas) para montar o
//    triângulo retângulo ajustando a largura de cada linha conforme a
//    proporção entre `altura` e `base`.
// 4. Retorna `verdadeiro` ao terminar o desenho.
// 5. No bloco principal (`inicio`), o usuário pode escolher se quer digitar
//    valores personalizados ou testar direto (ex: 10 e 10, ou 10 e 15).
//
// OBSERVAÇÃO SOBRE O VISUALG:
// No VisuAlg, `funcao` exige um tipo de retorno obrigatório (aqui usei
// `logico`), mesmo quando o foco principal é imprimir o desenho na tela.
// =========================================================================

var
   alt, larg: inteiro
   executou: logico

// --- DEFINIÇÃO DA FUNÇÃO ---
funcao desenharTriangulo(altura, base: inteiro): logico
var
   i, j, estrelasLinha: inteiro
inicio
   // Garante valores mínimos válidos
   se (altura <= 0) ou (base <= 0) entao
      escreval("[Erro] A altura e a base devem ser maiores que zero.")
      retorne falso
   fimse

   escreval("")
   escreval("=== TRIÂNGULO RETÂNGULO (", altura, " de altura x ", base, " de base) ===")
   escreval("")

   // Laço externo (i): controla cada LINHA (altura do triângulo)
   para i de 1 ate altura faca
      // Calcula quantos '*' entram na linha 'i' de forma proporcional à base
      estrelasLinha <- int((i * base) / altura)

      // Garante que a linha 1 tenha ao menos 1 '*'
      se (estrelasLinha < 1) entao
         estrelasLinha <- 1
      fimse

      // Laço interno (j): imprime os '*' da linha atual lado a lado
      para j de 1 ate estrelasLinha faca
         escreva("* ")
      fimpara

      // Quebra a linha ao terminar de imprimir os '*' dessa altura
      escreval("")
   fimpara

   escreval("")
   retorne verdadeiro
fimfuncao

// --- BLOCO PRINCIPAL ---
inicio
   escreval("Digite a ALTURA do triângulo: ")
   leia(alt)

   escreva("Digite a BASE (largura) do triângulo: ")
   leia(larg)

   // Chamada/invocação da função com os argumentos escolhidos
   executou <- desenharTriangulo(alt, larg)

   // Exemplo fixo de invocação direta (descomente se quiser testar):
   // executou <- desenharTriangulo(10, 10)
   // executou <- desenharTriangulo(10, 15)

   se (executou) entao
      escreval("Desenho concluído com sucesso!")
   fimse

fimalgoritmo
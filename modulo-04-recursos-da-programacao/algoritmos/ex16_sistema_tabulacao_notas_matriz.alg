algoritmo "Sistema_Tabulacao_Notas_Matriz"

// Disciplina : Lógica de Programação
// Professor  : Marcio Santos
// Descrição  : Sistema Tabulacao Notas Matriz



// =========================================================================
// RESUMO DO ALGORITMO (Documentação para colegas e GitHub):
// Este programa simula um sistema dinâmico de lançamento de notas escolares.
//
// O QUE ELE FAZ:
// 1. Permite definir livremente a quantidade de alunos e meses/avaliações.
// 2. Valida todas as entradas (não permite nome vazio nem notas < 0 ou > 10).
// 3. Armazena os nomes, notas mensais, notas de reavaliação, médias e status
//    em vetores e matrizes sincronizados pelo índice do aluno.
// 4. Regra de Aprovação e Recuperação (cálculo adotado para este exercício):
//    - Média inicial >= 6.0: APROVADO direto.
//    - Média inicial < 6.0: O aluno realiza uma Reavaliação. A média final
//      é recalculada pela média aritmética simples entre a média inicial e
//      a nota da reavaliação: (MediaInicial + NotaReavaliacao) / 2.
//      (Nota: Esta fórmula é uma regra didática adotada neste exercício,
//      podendo variar conforme o regimento de cada instituição de ensino).
// 5. Exibe um boletim completo e tabulado na tela, incluindo a nota da
//    reavaliação para os alunos que precisaram fazer recuperação.
//
// COMPATIBILIDADE VISUALG:
// A declaração `vetor[1..50, 1..12] de real` é a sintaxe nativa padrão
// suportada tanto no VisuAlg 2.5 quanto no VisuAlg 3.0 para matrizes 2D.
// =========================================================================

var
   // Estruturas de armazenamento (capacidade máxima de 50 alunos e 12 meses)
   nomes: vetor[1..50] de caractere
   notas: vetor[1..50, 1..12] de real
   notaReavaliacao: vetor[1..50] de real
   medias: vetor[1..50] de real
   situacao: vetor[1..50] de caractere

   qtdAlunos, qtdMeses: inteiro
   i, j: inteiro
   soma: real

inicio
   escreval("=======================================================")
   escreval("       SISTEMA DE GESTÃO DE NOTAS (TABULAÇÃO)          ")
   escreval("=======================================================")
   escreval("")

   // --- ETAPA 1: CONFIGURAÇÃO DINÂMICA ---
   repita
      escreva("Quantos alunos deseja cadastrar (1 a 50)? ")
      leia(qtdAlunos)
   ate (qtdAlunos >= 1) e (qtdAlunos <= 50)

   repita
      escreva("Quantos meses/avaliações por aluno (2 a 12)? ")
      leia(qtdMeses)
      se (qtdMeses < 2) entao
         escreval("Aviso: Informe pelo menos 2 avaliações para o cálculo da média.")
      fimse
   ate (qtdMeses >= 2) e (qtdMeses <= 12)

   // --- ETAPA 2: CADASTRO, VALIDAÇÃO E LANÇAMENTO NA MATRIZ ---
   para i de 1 ate qtdAlunos faca
      escreval("")
      escreval("-------------------------------------------------------")

      // [MELHORIA 1] Validação de nome obrigatório (não aceita vazio)
      repita
         escreva("Digite o nome do ", i, "º aluno: ")
         leia(nomes[i])
         se (nomes[i] = "") entao
            escreval("  [Erro] O nome do aluno não pode ficar em branco!")
         fimse
      ate (nomes[i] <> "")

      soma <- 0
      // Inicializa a nota de reavaliação com -1 para indicar que não foi usada
      notaReavaliacao[i] <- -1

      // Laço interno (j) preenche as colunas (meses) da linha (aluno i)
      para j de 1 ate qtdMeses faca
         repita
            escreva("  -> Digite a nota do ", j, "º mês de ", nomes[i], " (0 a 10): ")
            leia(notas[i, j])
            se (notas[i, j] < 0) ou (notas[i, j] > 10) entao
               escreval("  [Erro] A nota deve estar entre 0 e 10.")
            fimse
         ate (notas[i, j] >= 0) e (notas[i, j] <= 10)

         soma <- soma + notas[i, j]
      fimpara

      // Calcula a média parcial do aluno
      medias[i] <- soma / qtdMeses

      // --- ETAPA 3: VERIFICAÇÃO DE MÉDIA E REAVALIAÇÃO ---
      se (medias[i] >= 6.0) entao
         situacao[i] <- "APROVADO"
      senao
         escreval("")
         escreval("  [!] ", nomes[i], " obteve média inicial ", medias[i]:1:2, " (inferior a 6.0).")
         escreval("  [!] Encaminhado para REAVALIAÇÃO (regra didática do exercício).")

         // [MELHORIA 2] Armazena a nota no vetor notaReavaliacao[i]
         repita
            escreva("  -> Digite a nota da Reavaliação de ", nomes[i], " (0 a 10): ")
            leia(notaReavaliacao[i])
            se (notaReavaliacao[i] < 0) ou (notaReavaliacao[i] > 10) entao
               escreval("  [Erro] A nota deve estar entre 0 e 10.")
            fimse
         ate (notaReavaliacao[i] >= 0) e (notaReavaliacao[i] <= 10)

         // Recalcula a média final (média aritmética entre média inicial e reavaliação)
         medias[i] <- (medias[i] + notaReavaliacao[i]) / 2

         se (medias[i] >= 6.0) entao
            situacao[i] <- "APROVADO (Após Reavaliação)"
         senao
            situacao[i] <- "REPROVADO"
         fimse
      fimse
   fimpara

   // --- ETAPA 4: BOLETIM FINAL TABULADO ---
   limpatela
   escreval("=========================================================================")
   escreval("                       BOLETIM FINAL TABULADO                            ")
   escreval("=========================================================================")

   para i de 1 ate qtdAlunos faca
      escreva("ALUNO: ", nomes[i]:15, " | NOTAS: ")

      para j de 1 ate qtdMeses faca
         escreva("[M", j, ": ", notas[i, j]:4:1, "] ")
      fimpara

      escreval("")

      // Exibe a nota da reavaliação apenas se o aluno precisou fazer (valor >= 0)
      se (notaReavaliacao[i] >= 0) entao
         escreval("   >>> REAVALIAÇÃO: ", notaReavaliacao[i]:4:1, "  |  MÉDIA FINAL: ", medias[i]:4:2, "  |  SITUAÇÃO: ", situacao[i])
      senao
         escreval("   >>> REAVALIAÇÃO: N/A   |  MÉDIA FINAL: ", medias[i]:4:2, "  |  SITUAÇÃO: ", situacao[i])
      fimse

      escreval("-------------------------------------------------------------------------")
   fimpara

   escreval("Processamento concluído com sucesso.")

fimalgoritmo
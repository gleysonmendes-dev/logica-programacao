algoritmo "Ex15_Vetor_Notas_Media"

// Disciplina : Lógica de Programação
// Professor  : Marcio Santos
// Descrição  : Vetor Notas e Média

var

   notas: vetor[1..4] de real
   soma, media: real
   i: inteiro

inicio

   soma <- 0
   escreval("BOLETIM ESCOLAR")

   // 1. Leitura e soma das notas
   para i de 1 ate 4 faca
      escreva("Digite a ", i, "ª nota: ")
      leia(notas[i])
      soma <- soma + notas[i]
   fimpara

   media <- soma / 4
   escreval("")
   escreval("Média final da turma: ", media:1:2)
   escreval("Notas acima da média:")

   // 2. Percorre o vetor novamente para comparar cada nota com a média
   para i de 1 ate 4 faca
      se (notas[i] > media) entao
         escreval("- ", i, "ª Prova: ", notas[i]:1:2)
      fimse
   fimpara

fimalgoritmo
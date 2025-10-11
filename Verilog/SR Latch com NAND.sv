// SR latch with negated inputs (gate model)
// Esse circuito implementa um SR Latch assíncrono com portas NAND,
// onde as entradas são ativas em nível baixo (negadas).
module sr_neg_latch(
  input ns, nr,         // Entradas negadas: ns = ~Set, nr = ~Reset
  output q, nq          // Saídas: q (estado atual), nq (complemento de q)
);

  // Porta NAND 1: gera q com base em ns e nq
  // Quando ns = 0 (Set ativo), força q = 1
  // Quando ns = 1, q depende do valor atual de nq
  nand g1(q, ns, nq);   // q = ~(ns & nq)

  // Porta NAND 2: gera nq com base em nr e q
  // Quando nr = 0 (Reset ativo), força nq = 1
  // Quando nr = 1, nq depende do valor atual de q
  nand g2(nq, nr, q);   // nq = ~(nr & q)

endmodule

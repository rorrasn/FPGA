// SR latch (gate model)
module sr_latch(
  input s, r,         // Entradas: S (Set) e R (Reset)
  output q, nq        // Saídas: Q (estado atual) e nQ (complemento de Q)
);

  // Porta NOR 1: produz saída Q com base em R e nQ
  nor g1(q, r, nq);   // q = ~(r | nq)

  // Porta NOR 2: produz saída nQ com base em S e Q
  nor g2(nq, s, q);   // nq = ~(s | q)

endmodule

// Meio somador (Half Adder)
// Soma dois bits (a e b) e gera soma (o) e carry (c)
module halfadder(
  input a, 
  input b,
  output o,   // Saída da soma (bit menos significativo)
  output c    // Saída do carry (vai para o próximo bit)
);
  assign o = a ^ b; // XOR para a soma
  assign c = a & b; // AND para o carry

endmodule
// Somador completo (Full Adder)
// Soma três bits: a, b e d (carry-in), e gera soma (o) e carry-out (c)
module fulladder(
  input a,
  input b,
  input d,        // d = carry-in (entrada de transporte)
  output o,       // o = soma
  output c        // c = carry-out
);

  logic t, c1, c2;       // t = soma parcial, c1 e c2 = carries parciais

  halfadder ha1(a, b, t, c1); // Primeiro meio somador: a + b → t (soma parcial), c1
  halfadder ha2(t, d, o, c2); // Segundo meio somador: t + d → o (soma final), c2

  assign c = c1 | c2;         // Carry final: c1 OU c2

endmodule

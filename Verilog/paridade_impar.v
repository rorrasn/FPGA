// ========================================
// Módulo: paridade_impar
// Descrição: Implementa a função F(A,B,C) = Σ(1,3,5,7)
// ========================================
module paridade_impar (
    input wire A,
    input wire B,
    input wire C,
    output wire F
);

    // A função é verdadeira quando o número formado por ABC está nas posições 1,3,5,7
    assign F = ( ~A & ~B &  C) | 
                    ( ~A &  B &  C) |
                    (  A & ~B &  C) |
                    (  A &  B &  C);

endmodule
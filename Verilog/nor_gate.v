// ========================================
// Módulo: nor_gate
// Descrição: Cria uma porta-lógica NOR
// ========================================

module nor_gate (a,b,s);
 input a, b;
 output s;
assign s = ~(a | b);
endmodule      
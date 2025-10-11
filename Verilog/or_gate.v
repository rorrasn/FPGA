// ========================================
// Módulo: or_gate
// Descrição: Cria uma porta-lógica OR
// ========================================
module or_gate (a,b,s);
 input a, b;
 output s;
 assign s = a | b;
endmodule
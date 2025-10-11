// ========================================
// Módulo: and_gate
// Descrição: Cria uma porta-lógica AND
// ========================================

module and_gate (a,b,s);
 input a, b;
 output s;
 assign s = a & b;
endmodule       
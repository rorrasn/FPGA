// ========================================
// Módulo: nand_gate
// Descrição: Cria uma porta-lógica NAND
// ========================================

module nand_gate (a,b,s);
 input a, b;
 output s;
 assign s = ~(a & b);

endmodule      
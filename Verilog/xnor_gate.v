// ========================================
// Módulo: xnor_gate
// Descrição: Cria uma porta-lógica XNOR
// ========================================
module xnor_gate (a,b,s);
    input a, b;
    output s;
    assign s = ~(a ^ b);
endmodule
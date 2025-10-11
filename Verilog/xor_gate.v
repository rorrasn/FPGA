// ========================================
// Módulo: xor_gate
// Descrição: Cria uma porta-lógica XOR
// ========================================

module xor_gate (a,b,s);
    input a, b;
    output s;
    assign s = a ^ b;
endmodule
module porta_xnor (       // Declaração do módulo chamado "porta_xnor"
    input A,              // Entrada lógica A
    input B,              // Entrada lógica B
    output Y              // Saída lógica Y (resultado da operação XNOR)
);
    assign Y = ~(A ^ B);  // Atribuição contínua: Y recebe o valor da negação da operação XOR entre A e B
                          // XNOR = NOT(XOR): retorna 1 se A e B forem iguais, caso contrário retorna 0
endmodule                // Fim do módulo

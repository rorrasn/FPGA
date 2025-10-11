// ========================================
// Testbench: paridade_impar_tb
// Descrição: Testa todas as combinações de entrada para o módulo exemplo3
// Gera arquivo .vcd para visualização no GTKWave
// ========================================

`include "paridade_impar.v"
`timescale 1ns / 1ps

module paridade_impar_tb;

    // Sinais de entrada (registradores)
    reg A, B, C;

    // Sinal de saída (fio)
    wire F;

    // Instanciação do módulo a ser testado
    paridade_impar uut (
        .A(A),
        .B(B),
        .C(C),
        .F(F)
    );

    initial begin
        // Comandos para gerar o arquivo .vcd
        $dumpfile("paridade_impar.vcd");       // Nome do arquivo gerado
        $dumpvars(0, paridade_impar_tb);     // Dump de todas as variáveis do escopo

        // Exibição no terminal (opcional)
        $display("A B C | F");
        $display("-------------");

        // Testa todas as 8 combinações possíveis de 3 bits
        A=0; B=0; C=0; #10; $display("%b %b %b | %b", A, B, C, F);
        A=0; B=0; C=1; #10; $display("%b %b %b | %b", A, B, C, F);
        A=0; B=1; C=0; #10; $display("%b %b %b | %b", A, B, C, F);
        A=0; B=1; C=1; #10; $display("%b %b %b | %b", A, B, C, F);
        A=1; B=0; C=0; #10; $display("%b %b %b | %b", A, B, C, F);
        A=1; B=0; C=1; #10; $display("%b %b %b | %b", A, B, C, F);
        A=1; B=1; C=0; #10; $display("%b %b %b | %b", A, B, C, F);
        A=1; B=1; C=1; #10; $display("%b %b %b | %b", A, B, C, F);

        $finish; // Encerra a simulação
    end

endmodule
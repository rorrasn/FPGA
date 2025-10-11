// =============================================
// Testbench para o módulo dec_bcd.v
// =============================================

`include "dec_bcd.v"
`timescale 1ns/1ps

module dec_bcd_tb;

    reg [9:1] D;
    wire [3:0] A;

    // Instanciação do módulo
    dec_bcd uut (
        .D(D),
        .A(A)
    );

    initial begin
        $dumpfile("dec_bcd.vcd");
        $dumpvars(0, dec_bcd_tb);

        // Testes: ativar cada entrada decimal individualmente
        D = 9'b000000001; #10; // D[1]
        D = 9'b000000010; #10; // D[2]
        D = 9'b000000100; #10; // D[3]
        D = 9'b000001000; #10; // D[4]
        D = 9'b000010000; #10; // D[5]
        D = 9'b000100000; #10; // D[6]
        D = 9'b001000000; #10; // D[7]
        D = 9'b010000000; #10; // D[8]
        D = 9'b100000000; #10; // D[9]

        // Caso inválido (nenhuma entrada ativa)
        D = 9'b000000000; #10;

        $finish;
    end

endmodule
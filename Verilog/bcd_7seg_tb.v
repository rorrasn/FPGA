// =========================================
// Testbench para o módulo bcd_7seg
// =========================================

`include "bcd_7seg.v"
`timescale 1ns/1ps
module bcd_7seg_tb;
    reg  [3:0] bcd;
    wire [6:0] seg;

    // Instancia o módulo testado
    bcd_7seg uut (
        .bcd(bcd),
        .seg(seg)
    );

    // Geração de formas de onda
    initial begin
        $dumpfile("bcd_7seg.vcd");
        $dumpvars(0, bcd_7seg_tb);

        // Testa entradas de 0 a 9
        bcd = 0;  #10;
        bcd = 1;  #10;
        bcd = 2;  #10;
        bcd = 3;  #10;
        bcd = 4;  #10;
        bcd = 5;  #10;
        bcd = 6;  #10;
        bcd = 7;  #10;
        bcd = 8;  #10;
        bcd = 9;  #10;
        // Testa entradas inválidas (ex: 10 a 15)
        bcd = 10; #10;
        bcd = 15; #10;
        $finish;
    end

endmodule
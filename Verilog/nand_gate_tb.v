// ========================================
// Testbench: nand_gate_tb
// Descrição: Testa todas as combinações da porta-lógica NAND
// Gera arquivo .vcd para visualização no GTKWave
// ========================================
`include "nand_gate.v"
    `timescale 1ns/1ps

    module nand_gate_tb;
 
        reg  a0, b0;
        wire s;
        nand_gate uut (
            .a(a0),
            .b(b0),
            .s(s)
        );

        initial begin
        $dumpfile("nand_gate.vcd");
        $dumpvars(0, nand_gate_tb);

                 a0 = 0;
                 b0 = 0;
            #10  a0 = 0; b0 = 0;
            #10  a0 = 0; b0 = 1;
            #10  a0 = 1; b0 = 0;
            #10  a0 = 1; b0 = 1;
            #10  $finish; 
        end
    endmodule      
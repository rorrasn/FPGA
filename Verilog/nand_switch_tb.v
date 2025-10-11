// ========================================
// Testbench: nand_switch_tb
// Descrição: Testa todas as combinações da porta-lógica NAND
// Gera arquivo .vcd para visualização no GTKWave
// ========================================

`include "nand_switch.v"
`timescale 1ns/100ps

module nand_switch_tb ;
reg x,y;
wire f;
integer i;
nand_switch G0 (x,y,f);
initial begin
x=0; y=0;
#20 $finish;
end
initial begin
$dumpfile("nand_switch.vcd");
$dumpvars(0,nand_switch_tb);
$monitor($time, " x = %b, y = %b, f = %b",x,y,f );
for (i=0; i<4; i=i+1)
begin
{x,y}=i;
#5;
end
end
endmodule
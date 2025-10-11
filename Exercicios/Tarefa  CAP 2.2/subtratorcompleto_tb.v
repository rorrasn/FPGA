`include "subtratorcompleto.v"
`timescale 1ns/100ps

module subtratorcompleto_tb;

// Sinais de entrada (registradores)
reg A, B, cin;

// Sinal de saída (fio)
wire s, cout;

// Instanciação do módulo a ser testado
subtratorcompleto uut (
     .A(A),.B(B),.cin(cin),.s(s),.cout(cout)
     );

initial begin
$dumpfile("subtratorcompleto.vcd");
$dumpvars(0, subtratorcompleto_tb);

// Exibição no terminal (opcional)
        $display("A B cin | s cout");
        $display("-------------");

        
// Testa todas as combinações possíveis
     A=0; B=0; cin=0; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
     A=0; B=0; cin=1; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
     A=0; B=1; cin=0; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
     A=0; B=1; cin=1; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
     A=1; B=0; cin=0; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
     A=1; B=0; cin=1; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
     A=1; B=1; cin=0; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
     A=1; B=1; cin=1; #10; $display("%b %b %b | %b %b", A, B, cin, s, cout);
end
endmodule
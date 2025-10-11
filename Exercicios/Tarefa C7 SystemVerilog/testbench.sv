// Code your testbench here
module tb_somador_subtrator;

  reg a, b, m, te;   // Entradas
  wire s, ts;        // Saídas

  // Instancia o módulo principal (ajuste o nome do módulo se for diferente)
  somador_subtrator uut (
    .a(a),
    .b(b),
    .m(m),
    .te(te),
    .s(s),
    .ts(ts)
  );

  initial begin
    $display("a b m te | s ts");
    $display("----------------");

    // percorre todas as combinações (0..15)
    m = 0; a = 0; b = 0; te = 0;
    repeat (16) begin
      #10;
      $display("%b %b %b  %b | %b  %b", a, b, m, te, s, ts);
      // incrementa as entradas como contador binário
      {m,a,b,te} = {m,a,b,te} + 1;  
    end
  $finish;
  end
  initial begin
    $dumpfile("onda.vcd");
    $dumpvars(0, tb_somador_subtrator);
  end
endmodule

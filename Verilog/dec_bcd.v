// =============================================
// Módulo: Codificador Decimal para BCD
// =============================================
// Entradas:
//   – 1, 2, 3, 4, 5, 6, 7, 8, 9
// Saída:
     //   – A (A3, A2, A1, A0)
     //  O zero não foi considerado na entrada pois quando nenhuma entrada
     //   estiver em nível alto, a saída será 0.
  //============================================
module dec_bcd (
    input  [9:1] D,          // Entradas decimais de 1 a 9
    output reg [3:0] A       // Saída BCD: A = {A3,A2,A1,A0}
);

always @(*) begin
    case (1'b1)
        D[1]: A = 4'd1;
        D[2]: A = 4'd2;
        D[3]: A = 4'd3;
        D[4]: A = 4'd4;
        D[5]: A = 4'd5;
        D[6]: A = 4'd6;
        D[7]: A = 4'd7;
        D[8]: A = 4'd8;
        D[9]: A = 4'd9;
        default: A = 4'd0; // Nenhuma entrada ativa (ou erro)
    endcase
end

endmodule
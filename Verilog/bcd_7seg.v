// =========================================
// Módulo: Conversor BCD para Display 7 Segmentos
// =========================================
// Entrada: BCD de 4 bits (0 a 9)
// Saída: 7 bits correspondentes aos segmentos [a-g] do display
// Display com lógica ativa-alta (1 acende o segmento)
// =========================================

module bcd_7seg (
    input  [3:0] bcd,     // Entrada BCD (0000 a 1001)
    output reg [6:0] seg  // Segmentos: a,b,c,d,e,f,g (ativa-alta)
);

always @(*) begin  // Executa o bloco sempre que qualquer sinal usado dentro dele mudar

// Compara o valor da variável bcd com vários casos específicos (de 0 a 9) e, para //cada valor, atribui à variável seg o padrão de bits correspondente ao número que //deve aparecer no display de 7 segmentos.
//4’d0 representa o valor decimal 0 em 4 bits
//7'b1111110 acende os segmentos a, b, c, d, e, f (todos, menos o g), formando o //número 0 no display.

    case (bcd)
        4'd0: seg = 7'b1111110; // representa o valor decimal 0 em 4 bits
        4'd1: seg = 7'b0110000; // representa o valor decimal 1 em 4 bits
        4'd2: seg = 7'b1101101;
        4'd3: seg = 7'b1111001;
        4'd4: seg = 7'b0110011;
        4'd5: seg = 7'b1011011;
        4'd6: seg = 7'b1011111;
        4'd7: seg = 7'b1110000;
        4'd8: seg = 7'b1111111;
        4'd9: seg = 7'b1111011; // representa o valor decimal 9 em 4 bits
        default: seg = 7'b0000000; // valor inválido
    endcase
end

endmodule
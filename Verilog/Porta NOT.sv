module porta_not (
    input A,        // Declara a entrada A
    output Y        // Declara a saída Y
);
    assign Y = ~A;  // Atribui a Y o valor inverso (complemento lógico) de A
endmodule

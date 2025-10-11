module porta_xor (
    input A,        // Declara a entrada A
    input B,        // Declara a entrada B
    output Y        // Declara a saída Y
);
    assign Y = A ^ B; // Atribui a Y o resultado da operação lógica XOR entre A e B
endmodule

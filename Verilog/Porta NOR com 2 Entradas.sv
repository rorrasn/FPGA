module combinacao_logica (
    input A,          // Declara a entrada A
    input B,          // Declara a entrada B
    output NOR_OUT    // Declara a saída para a operação NOR
);
    
    assign NOR_OUT = ~(A | B);  // Realiza a operação NOR: saída é 1 apenas se A e B forem 0
    
endmodule

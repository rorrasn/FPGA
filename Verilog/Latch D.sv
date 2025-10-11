module d_latch_portas (
    input D,        // Entrada de dado
    input CLK,      // Sinal de controle (habilitação)
    output Q,       // Saída principal
    output QN       // Saída complementar
);

    wire Dn, S, R;  // Fios internos: inverso de D, sinais S e R

    // Inversor: Dn = ~D
    nand (Dn, D, D);       // Dn = ~(D & D) = ~D

    // Geração dos sinais de controle S e R
    nand (S, D, CLK);      // S = ~(D & CLK)
    nand (R, Dn, CLK);     // R = ~(~D & CLK)

    // Latch SR com portas NAND cruzadas
    nand (Q, S, QN);       // Q depende de S e QN
    nand (QN, R, Q);       // QN depende de R e Q

endmodule


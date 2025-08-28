module hs(
    input a, b,
    output dif, bor
);
    wire nota;             // declare first

    xor (dif, a, b);       // Difference = A XOR B
    not (nota, a);         // nota = NOT A
    and (bor, nota, b);    // Borrow = NOT(A) AND B

endmodule
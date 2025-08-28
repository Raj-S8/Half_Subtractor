module sub_tb;
    reg a,b;
    wire sub,bor;

    hs dut(.a(a), .b(b), .dif(sub), .bor(bor));

    initial begin

        $dumpfile("subwaves.vcd");
        $dumpvars(0, dut);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end
endmodule


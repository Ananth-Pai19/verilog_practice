`timescale 1ns / 1ps
module program_tb;
    reg a;
    reg b;
    reg sel;
    wire y;

    mux2to1 dut(
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    initial begin 
        $dumpfile("dump.vcd");
        $dumpvars(0, program_tb);

        // Test case 1
        a = 0; b = 1; sel = 0;
        #10;
        a = 1; b = 0; sel = 0;
        #10;

        // Test case 2
        a = 0; b = 1; sel = 1;
        #10;
        a = 1; b = 0; sel = 1;
        #10;

        $finish;
    end
endmodule

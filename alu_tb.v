`timescale 1ns / 1ps

module alu_tb;
    reg [3:0] a;
    reg [3:0] b;
    reg [1:0] op;
    wire [3:0] result;

    alu dut(
        .a(a),
        .b(b),
        .op(op),
        .result(result)
    );

    initial begin
        $dumpfile("aludump.vcd");
        $dumpvars(0, alu_tb);

        // Test cases 
        a = 4'b0011;
        b = 4'b0100;

        op = 2'b00;
        #10;
        op = 2'b01;
        #10;
        op = 2'b10;
        #10;
        op = 2'b11;
        #10;
        $finish;
    end
endmodule
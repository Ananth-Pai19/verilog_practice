`timescale 1ns / 1ps
module mux4to1_tb;
    reg [3:0] d;
    reg [1:0] sel;
    wire y;

    mux4to1 dut( 
        .d(d),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("mux4dump.vcd");
        $dumpvars(0, mux4to1_tb);

        // Test cases
        d = 4'b0110; sel = 2'b00;
        #10;
        d = 4'b0110; sel = 2'b01;
        #10;
        d = 4'b0110; sel = 2'b10;
        #10;
        d = 4'b0110; sel = 2'b11;
        #10;

        $finish;

    end
endmodule
`timescale 1ns / 1ps
module counter4_tb;
    reg rst;
    reg up_down;
    reg clk;
    wire [3:0] count;

    counter4 dut(
        .clk(clk),
        .rst(rst),
        .up_down(up_down),
        .count(count)
    );

    initial begin
        clk = 1'b0;
    end

    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter_dump.vcd");
        $dumpvars(0, counter4_tb);

        rst = 1'b1;
        up_down = 1'b1;
        #10;

        rst = 1'b0;
        #40;

        up_down = 1'b0;
        #30;

        $finish;
    end
endmodule
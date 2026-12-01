`timescale 1ns / 1ps

module sequence_detector_tb;
    reg  clk;
    reg  rst;
    reg  din;
    wire detected;

    // Instantiate the Design Under Test (DUT)
    sequence_detector dut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .detected(detected)
    );

    // 10 ns period clock (rising edges at 5, 15, 25, 35... ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Stimulus: feed bitstream 1 -> 1 -> 0 -> 1 -> 0 -> 1 -> 0 -> 0
    initial begin
        $dumpfile("seq_detect.vcd");
        $dumpvars(0, sequence_detector_tb);

        // 1. Reset the FSM across the first rising clock edge (at 5 ns)
        rst = 1'b1;
        din = 1'b0;
        #10; // t = 10 ns

        // 2. Release reset and drive bits on falling edges (10, 20, 30... ns)
        rst = 1'b0;

        din = 1'b1; #10; // Sampled at 15 ns -> state = S1   (detected = 0)
        din = 1'b1; #10; // Sampled at 25 ns -> state = S1   (detected = 0, tests consecutive 1s)
        din = 1'b0; #10; // Sampled at 35 ns -> state = S10  (detected = 0)
        din = 1'b1; #10; // Sampled at 45 ns -> state = S101 (detected = 1! First 101 match)
        din = 1'b0; #10; // Sampled at 55 ns -> state = S10  (detected = 0)
        din = 1'b1; #10; // Sampled at 65 ns -> state = S101 (detected = 1! Overlapping 101 match)
        din = 1'b0; #10; // Sampled at 75 ns -> state = S10  (detected = 0)
        din = 1'b0; #10; // Sampled at 85 ns -> state = IDLE (detected = 0)

        #10;
        $finish;
    end
endmodule
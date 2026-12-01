module sequence_detector(
    input wire clk,
    input wire rst,
    input wire din, 
    output wire detected
);

localparam [1:0] IDLE = 2'b00,
                 S1   = 2'b01,
                 S10  = 2'b10,
                 S101 = 2'b11;
                
reg [1:0] state = IDLE;

always @(posedge clk) begin
    if(rst == 1'b1)
        state <= IDLE;
    else begin
        case (state)
            IDLE: state <= din ? S1 : IDLE;
            S1: state <= din ? S1 : S10;
            S10: state <= din ? S101 : IDLE;
            S101: state <= din ? S1 : S10;
            default: state <= IDLE;
        endcase
    end
end

assign detected = (state == S101);

endmodule
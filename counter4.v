module counter4(
    input wire clk,
    input wire rst,
    input wire up_down,
    output reg [3:0] count
);

always @ (posedge clk)
begin
    if(rst == 1'b1)
        count <= 1'b0;
    else
        count <= up_down ? (count + 4'b1) : (count - 4'b1);
end

endmodule
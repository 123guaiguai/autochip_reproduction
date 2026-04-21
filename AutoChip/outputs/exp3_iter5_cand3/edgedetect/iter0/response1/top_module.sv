module top_module(
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);

reg [7:0] in_d; // Previous value of input

always @(posedge clk) begin
    in_d <= in; // Store current input value to previous input value
    pedge <= (in & (~in_d)); // Detect positive edge
end

endmodule

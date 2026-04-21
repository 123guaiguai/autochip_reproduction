module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] pedge);

reg [7:0] in_d; // Delayed version of the input

always @(posedge clk) begin
	in_d <= in; // Delay the input
	pedge <= (in & ~in_d); // Detect positive edges
end

endmodule

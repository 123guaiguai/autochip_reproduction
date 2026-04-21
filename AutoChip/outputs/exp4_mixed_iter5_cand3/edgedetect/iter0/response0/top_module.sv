module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] pedge
);

reg [7:0] in_dff; // Register to hold the previous value of input

always @(posedge clk) begin
	in_dff <= in; // Shift the previous input value to in_dff
	pedge <= (in & ~in_dff); // Detect positive edge for each bit
end

endmodule

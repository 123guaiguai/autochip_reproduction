module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] anyedge
);

reg [7:0] in_prev;

always @(posedge clk) begin
	// Detect rising edge and store in anyedge
	anyedge <= in & (~in_prev);
	// Update the previous input value
	in_prev <= in;
end

endmodule

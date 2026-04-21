module top_module(
	input clk,
	input [7:0] in,
	output reg [7:0] pedge
);

reg [7:0] in_prev;

always @(posedge clk) begin
	in_prev <= in; // Store the current value of 'in' to compare with the next value.
	// Compare the previous value of 'in' with the current value to detect 0 to 1 transition.
	pedge <= (in & ~in_prev);
end

endmodule

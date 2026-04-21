module top_module(
	input clk,
	input reset,
	output reg [31:0] q);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 32'h1;
	end else begin
		reg feedback;
		// XOR taps at bit positions 32, 22, 2, and 1 (indices 0, 20, 30, 31 in 0-indexed)
		feedback = q[31] ^ q[21] ^ q[1] ^ q[0];
		q <= {q[30:0], feedback};
	end
end

endmodule

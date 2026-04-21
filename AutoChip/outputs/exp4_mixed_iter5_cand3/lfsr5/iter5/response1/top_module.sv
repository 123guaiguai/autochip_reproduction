module top_module(
	input clk,
	input reset,
	output reg [4:0] q
);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 5'b00001; // Reset to 1 (binary 00001)
	end else begin
		// Galois LFSR feedback: XOR tapped bits with feedback (lsb)
		q <= {q[0] ^ q[4], q[4], q[3] ^ q[0], q[2], q[1]};
	end
end

endmodule

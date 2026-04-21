module top_module(
	input clk,
	input reset,
	output reg [4:0] q
);

always @(posedge clk) begin
	if (reset) begin
		q <= 5'b00001; // Reset to 1 (00001)
	end else begin
		// Calculate the XOR of bits at position 5 (q[4]) and position 3 (q[2])
		// Note: position 5 is q[4] (MSB), position 3 is q[2]
		reg next_bit;
		next_bit = q[4] ^ q[2];
		
		// Shift the bits to the right and insert the new bit at the most significant position
		q <= {next_bit, q[4:1]};
	end
end

endmodule

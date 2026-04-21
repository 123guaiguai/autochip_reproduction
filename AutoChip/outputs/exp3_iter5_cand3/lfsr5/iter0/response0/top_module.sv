module top_module(
	input clk,
	input reset,
	output reg [4:0] q);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 5'b00001; // Reset to 1 (00001 in 5-bit binary)
	end else begin
		// Calculate the new bit to be shifted in
		// XOR of the current bit 5 and bit 3 (q[4] and q[2])
		reg new_bit = q[4] ^ q[2];
		
		// Shift all bits left and assign the new bit to the least significant bit
		q <= {q[3:0], new_bit};
	end
end

endmodule

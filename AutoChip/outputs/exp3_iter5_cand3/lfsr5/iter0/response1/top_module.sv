module top_module(
	input clk,
	input reset,
	output reg [4:0] q);

always @(posedge clk or posedge reset) begin
	if (reset)
		q <= 5'b00001; // Reset the LFSR to 1 (00001 in 5-bit representation)
	else begin
		// Calculate the next state of the LFSR
		// Taps are at bit positions 5 and 3 (MSB and 3rd bit in 5-bit)
		// XOR the bits at positions 5 and 3, and shift the register left
		// The result of the XOR is fed into the LSB (position 0)
		reg new_bit;
		new_bit = q[4] ^ q[2]; // XOR of taps
		q <= {new_bit, q[4:1]}; // Shift left and insert the new bit at LSB
	end
end

endmodule

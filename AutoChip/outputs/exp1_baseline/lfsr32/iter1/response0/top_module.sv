module top_module(
	input clk,
	input reset,
	output var reg [31:0] q);

always @(posedge clk) begin
	if (reset)
		q <= 32'h1; // Reset the LFSR to 32'h1
	else begin
		// Calculate the new bit to be shifted in (XOR of tapped bits)
		reg new_bit = q[31] ^ q[21] ^ q[1] ^ q[0];
		// Shift register and insert the new bit at the least significant bit position
		q <= {q[30:0], new_bit};
	end
end

endmodule
module top_module(
	input clk,
	input reset,
	output reg [31:0] q);

always @(posedge clk) begin
	if (reset)
		q <= 32'h1; // Reset the LFSR to 32'h1
	else begin
		// Calculate the new bit to be shifted in (XOR of tapped bits)
		reg new_bit = q[31] ^ q[21] ^ q[1] ^ q[0];
		// Shift register and insert the new bit at the least significant bit position
		q <= {q[30:0], new_bit};
	end
end

endmodule

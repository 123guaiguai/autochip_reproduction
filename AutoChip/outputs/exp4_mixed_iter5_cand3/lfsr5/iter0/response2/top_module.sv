module top_module(
	input clk,
	input reset,
	output reg [4:0] q);

always @(posedge clk or posedge reset) begin
	if (reset)
		q <= 5'b00001; // Reset to 1 at bit position 0
	else begin
		reg feedback;
		feedback = q[4] ^ q[2]; // XOR taps at bit positions 5 and 3 (q[4] and q[2])
		q <= {feedback, q[4:1]}; // Shift left and insert feedback at the least significant bit
	end
end

endmodule

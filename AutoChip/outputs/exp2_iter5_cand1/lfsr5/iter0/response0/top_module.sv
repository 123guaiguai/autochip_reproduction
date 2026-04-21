module top_module(
	input clk,
	input reset,
	output reg [4:0] q);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 5'b00001; // Set the LFSR to 1 (binary 00001) on reset
	end else begin
		// Calculate the next state of the LFSR
		q[0] <= q[4] ^ q[2]; // XOR the 5th and 3rd bit (q[4] and q[2])
		q[1] <= q[0];
		q[2] <= q[1];
		q[3] <= q[2];
		q[4] <= q[3];
	end
end

endmodule

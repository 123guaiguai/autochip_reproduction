module top_module(
	input clk,
	input reset,
	output reg [4:0] q);

always @(posedge clk or posedge reset) begin
	if (reset)
		q <= 5'b00001; // Reset to 1 as a 5-bit value
	else begin
		q <= {q[3], q[2], q[1] ^ q[0], q[4], q[3] ^ q[1]}; // Correctly apply XOR taps
	end
end

endmodule

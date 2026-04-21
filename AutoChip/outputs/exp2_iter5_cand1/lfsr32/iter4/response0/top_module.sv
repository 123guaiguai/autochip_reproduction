module top_module(
	input clk,
	input reset,
	output reg [31:0] q);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 32'h1;
	end else begin
		reg xor_result;
		xor_result = q[31] ^ q[21] ^ q[1] ^ q[0]; // Corrected indices: 32 -> 31, 22 -> 21
		q <= {q[30:0], xor_result};
	end
end

endmodule

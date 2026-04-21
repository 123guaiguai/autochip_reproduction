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
		q <= {xor_result, q[31:1]}; // Shift left and insert the xor_result at the MSB
	end
end

endmodule

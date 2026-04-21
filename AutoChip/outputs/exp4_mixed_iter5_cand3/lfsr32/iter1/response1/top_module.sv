module top_module(
	input clk,
	input reset,
	output reg [31:0] q);

always @(posedge clk) begin
	if (reset) begin
		q <= 32'h1;
	end else begin
		reg feedback;
		feedback = q[31] ^ q[21] ^ q[1] ^ q[0];
		q <= {q[30:0], feedback};
	end
end

endmodule

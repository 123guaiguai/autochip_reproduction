module top_module(
	input clk,
	input reset,
	output reg [31:0] q
);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 32'h1;
	end else begin
		// Calculate the new value for the LFSR
		reg feedback;
		feedback = q[0] ^ q[21] ^ q[30] ^ q[31];
		q <= {q[30:0], feedback};
	end
end

endmodule

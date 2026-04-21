module top_module(
	input clk,
	input reset,
	output reg [31:0] q
);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 32'h1;
	end else begin
		// XOR the taps: positions 32 (31 in Verilog), 22 (21 in Verilog), 2 (1 in Verilog), and 1 (0 in Verilog)
		q <= {q[30:0], q[31] ^ q[21] ^ q[1] ^ q[0]};
	end
end

endmodule

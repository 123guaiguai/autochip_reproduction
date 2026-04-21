module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
	always @(*) begin
		out = (~a & ~b & ~c) | (~a & ~b & c) | (~a & b) | (~a & c) | (a & c);
	end
endmodule

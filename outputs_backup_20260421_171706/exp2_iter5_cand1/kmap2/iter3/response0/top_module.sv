module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
always @(*) begin
	out = (~a & ~c) | (~b & ~c) | (~a & ~d) | (b & ~d) | (c & d);
end
endmodule

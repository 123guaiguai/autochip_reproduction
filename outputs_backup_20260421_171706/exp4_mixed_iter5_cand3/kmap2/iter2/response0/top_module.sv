module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~a & ~d) | (~a & c) | (a & ~b & d) | (a & ~b) | (a & b & ~c & ~d);
endmodule

module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);

assign out = (~c & ~d) | (~c & b) | (c & b & d) | (c & ~b & ~d) | (~a & d);

endmodule

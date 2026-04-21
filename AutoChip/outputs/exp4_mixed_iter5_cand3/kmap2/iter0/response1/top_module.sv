module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~c & ~d) | (~c & ~b & d) | (~c & b) | (c & d) | (c & ~b & d) | (c & ~a & ~b & ~d);
endmodule

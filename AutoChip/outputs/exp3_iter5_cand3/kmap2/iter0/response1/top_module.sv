module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~c & ~d) | (~c & d) | (~a & b & c) | (a & ~b & c) | (a & b) | (a & ~b & ~d);
endmodule

module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~c & ~d) | (~b & ~d & ~c) | (a & ~b & d) | (a & c & d);
endmodule
module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~c & ~d) | (~b & ~d & ~c) | (a & ~b & d) | (a & c & d);
endmodule

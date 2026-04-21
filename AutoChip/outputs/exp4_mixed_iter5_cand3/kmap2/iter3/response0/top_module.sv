module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~a & ~b & ~c & ~d) | (~a & ~b & ~c & d) | (~a & ~b & c & c) | (~a & ~b & c & ~d) |
             (~a & b & ~c & d) | (a & ~c & b & d) | (a & ~c & ~b & d) | (a & b & ~c & ~d) |
             (a & b & ~c & d) | (a & b & c & ~d) | (a & b & c & d);
endmodule
module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~a & ~d) | (~a & ~b & c) | (a & d) | (a & ~b) | (a & b & ~c & ~d);
endmodule
module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~a & ~d) | (~a & ~b & c) | (a & ~b) | (a & d);
endmodule
module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~a & ~d) | (~a & c) | (a & ~b) | (a & d);
endmodule
module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (~a & ~d) | (~a & c) | (a & ~b) | (a & d);
endmodule

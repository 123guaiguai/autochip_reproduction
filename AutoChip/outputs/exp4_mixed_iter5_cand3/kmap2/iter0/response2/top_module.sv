module top_module (
	input a, 
	input b,
	input c,
	input d,
	output out
);
assign out = (c & ~d) | (a & ~c) | (~b &~c) | (~b & ~d) | (a & ~b);
endmodule

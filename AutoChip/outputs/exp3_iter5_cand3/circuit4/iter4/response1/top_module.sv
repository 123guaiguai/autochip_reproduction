module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output q
);
assign q = a | (~a & (c | d));
endmodule
module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output q
);
assign q = a | (~a & (c | d));
endmodule

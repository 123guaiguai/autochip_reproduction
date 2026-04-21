module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output q
);
assign q = (~a & ~b & ~c & ~d) | 
           (~a & ~b & c & d) | 
           (~a & b & ~c) | 
           (~a & b & d) | 
           (a & ~b & ~c) | 
           (a & ~b & d) | 
           (a & b & ~c & ~d) | 
           (a & b & c & c);
endmodule
module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output q
);
assign q = (~a & ~d) | (~b & ~c) | (a & ~c & ~d) | (a & b);
endmodule

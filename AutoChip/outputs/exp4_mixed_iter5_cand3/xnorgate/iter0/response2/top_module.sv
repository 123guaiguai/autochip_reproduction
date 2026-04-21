module top_module(
	input a, 
	input b,
	output out
);
assign out = a == b; // XNOR can be implemented using the equality operator
endmodule

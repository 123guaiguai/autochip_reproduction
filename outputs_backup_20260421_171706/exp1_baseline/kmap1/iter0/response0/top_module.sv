module top_module(
	input a, 
	input b,
	input c,
	output reg out
);
always @(*) begin
	// Based on the Karnaugh map provided
	// out = !b + c
	out = ~b | c;
end
endmodule

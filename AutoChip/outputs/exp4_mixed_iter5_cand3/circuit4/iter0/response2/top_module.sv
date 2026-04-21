module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
always @(*) begin
	// From the waveform, it can be observed that q is 1 if a is 0 and any of b, c, or d is 1
	// or if a is 1.
	// Therefore, the logic can be derived as:
	q = a | (~a & (b | c | d));
end
endmodule

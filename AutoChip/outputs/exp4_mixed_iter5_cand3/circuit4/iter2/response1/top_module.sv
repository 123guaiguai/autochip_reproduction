module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
always @(*) begin
	q = c | b;
end
endmodule

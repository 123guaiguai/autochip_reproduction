module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
	always @(*) begin
		q = d | (~d & (a | b | c));
	end
endmodule
module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
	always @(*) begin
		q = d | (a | b | c);
	end
endmodule

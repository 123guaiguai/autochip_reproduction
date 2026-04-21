module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);

always @(*) begin
	q = (a & d) | (b & c) | (b & d & ~c) | (a & ~b & c);
end

endmodule

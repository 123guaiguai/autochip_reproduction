module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);

always @(*) begin
	q = (a & b) | (b & d & ~a) | (a & d & ~b);
end

endmodule

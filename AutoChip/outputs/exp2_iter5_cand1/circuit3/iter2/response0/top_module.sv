module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
always @(*) begin
    q = (a & b) | (a & c) | (a & d) | (b & c) | (b & d) | (c & d);
end
endmodule

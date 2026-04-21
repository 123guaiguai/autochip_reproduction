module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
always @(*) begin
    q = b | (~a & c) | (~a & d) | (a & c & d);
end
endmodule

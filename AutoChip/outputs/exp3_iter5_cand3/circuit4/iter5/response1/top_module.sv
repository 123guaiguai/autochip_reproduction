module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output q
);
assign q = a | (b | c | d);
endmodule
module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output q
);
assign q = a | (b | c | d);
endmodule
module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
always @(*) begin
    q = a | b | c | d;
end
endmodule
module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output q
);
assign q = a | b | c | d;
endmodule

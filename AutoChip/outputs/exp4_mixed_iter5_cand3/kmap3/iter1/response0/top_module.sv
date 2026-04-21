module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
always @(*) begin
    if (c & (b | a) || ~c & (a | b)) begin
        out = 1;
    end else begin
        out = 0;
    end
end
endmodule
module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
always @(*) begin
    if (c & (b | a) || ~c & (a | b)) begin
        out = 1;
    end else begin
        out = 0;
    end
end
endmodule

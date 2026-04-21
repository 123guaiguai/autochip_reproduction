module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
	always @(*) begin
		if (c) begin
			out = 1;
		end else begin
			out = (~a & b);
		end
	end
endmodule

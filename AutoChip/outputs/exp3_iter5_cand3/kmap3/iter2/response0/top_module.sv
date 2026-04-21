module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
	always @(*) begin
		if (c == 1 || (c == 0 && d == 0)) begin
			out = 1;
		end else begin
			out = 0;
		end
	end
endmodule

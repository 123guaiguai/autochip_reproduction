module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);

always @(*) begin
	case ({c, d, a, b})
		4'b0000: out = 1'b1; // cdab = 0000, out = 1
		4'b0001: out = 1'b0; // cdab = 0001, out = 0
		4'b0010: out = 1'b1; // cdab = 0010, out = 1
		4'b0011: out = 1'b1; // cdab = 0011, out = 1
		4'b0100: out = 1'b0; // cdab = 0100, out = 0
		4'b0101: out = 1'b0; // cdab = 0101, out = 0
		4'b0110: out = 1'bx; // cdab = 0110, out = d (x)
		4'b0111: out = 1'bx; // cdab = 0111, out = d (x)
		4'b1100: out = 1'b0; // cdab = 1100, out = 0
		4'b1101: out = 1'b1; // cdab = 1101, out = 1
		4'b1110: out = 1'b1; // cdab = 1110, out = 1
		4'b1111: out = 1'b1; // cdab = 1111, out = 1
		4'b1000: out = 1'b0; // cdab = 1000, out = 0
		4'b1001: out = 1'b1; // cdab = 1001, out = 1
		4'b1010: out = 1'b1; // cdab = 1010, out = 1
		4'b1011: out = 1'b1; // cdab = 1011, out = 1
		default: out = 1'bx; // default case
	endcase
end

endmodule

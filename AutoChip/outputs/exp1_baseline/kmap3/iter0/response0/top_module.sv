module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);

always @(*) begin
	case ({c, d, b, a}) // Using all inputs to determine the output
		4'b0000, 4'b0001, 4'b0010, 4'b0100, 4'b1000, 4'b1001, 4'b1010, 4'b1011, 4'b1100, 4'b1101, 4'b1110, 4'b1111:
			out = (~c & b & a) | (c & ~d & a) | (c & b); // Simplified based on the Karnaugh map
		default:
			out = 1'b0; // Default case, though all cases are covered by the above
	endcase
end

endmodule

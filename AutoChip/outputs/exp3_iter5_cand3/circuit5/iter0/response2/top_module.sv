module top_module (
	input [3:0] a, 
	input [3:0] b, 
	input [3:0] c, 
	input [3:0] d,
	input [3:0] e,
	output reg [3:0] q
);
always @(*) begin
	case (c)
		4'h0: q = b;
		4'h1: q = e;
		4'h2: q = a;
		4'h3: q = d;
		default: q = 4'hf; // For c values 4'h4 to 4'hf, q should be 4'hf
	endcase
end
endmodule

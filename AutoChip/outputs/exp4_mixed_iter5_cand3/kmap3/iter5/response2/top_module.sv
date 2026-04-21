module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
    always @(*) begin
        out = (~a & ~b & d) | (a & ~d) | (a & b);
    end
endmodule

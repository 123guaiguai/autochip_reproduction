module top_module (
	input a, 
	input b,
	input c,
	input d,
	output reg out
);
always @(*) begin
	out = (~a & ~b & ~d & ~c) ? 1'b0 :
	      (~a & ~b & ~d & c) ? 1'b1 :
	      (~a & ~b & d & ~c) ? 1'b0 :
	      (~a & ~b & d & c) ? 1'b0 :
	      (~a & b & ~d & ~c) ? 1'b1 :
	      (~a & b & ~d & c) ? 1'b1 :
	      (~a & b & d & ~c) ? 1'b1 :
	      (~a & b & d & c) ? 1'b1 :
	      (a & ~b & ~d & ~c) ? 1'b0 :
	      (a & ~b & ~d & c) ? 1'b1 :
	      (a & ~b & d & ~c) ? 1'b0 :
	      (a & ~b & d & c) ? 1'b1 :
	      (a & b & ~d & ~c) ? 1'b1 :
	      (a & b & ~d & c) ? 1'b1 :
	      (a & b & d & ~c) ? 1'b1 :
	      (a & b & d & c) ? 1'b1 :
	      1'b0;
end
endmodule

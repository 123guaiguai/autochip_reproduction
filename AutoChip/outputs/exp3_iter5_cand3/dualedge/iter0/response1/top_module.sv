module top_module(
	input clk,
	input d,
	output reg q);

reg q_posedge, q_negedge;
reg clk_prev;

always @(posedge clk) begin
	clk_prev <= clk;
	q_posedge <= d;
end

always @(negedge clk) begin
	q_negedge <= d;
end

always @(posedge clk or negedge clk) begin
	if (clk_prev != clk) begin
		q <= (clk) ? q_posedge : q_negedge;
	end
end

endmodule

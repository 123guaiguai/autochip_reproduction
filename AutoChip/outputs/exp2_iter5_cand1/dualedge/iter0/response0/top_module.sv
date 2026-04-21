module top_module(
	input clk,
	input d,
	output reg q);

reg q_pos, q_neg;

always @(posedge clk) begin
	q_pos <= d;
end

always @(negedge clk) begin
	q_neg <= d;
end

always @(posedge clk or negedge clk) begin
	if (clk) // Check if posedge
		q <= q_pos;
	else // otherwise it is negedge
		q <= q_neg;
end

endmodule

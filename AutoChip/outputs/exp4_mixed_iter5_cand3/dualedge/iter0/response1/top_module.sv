module top_module(
	input clk,
	input d,
	output reg q
);

reg q_posedge, q_negedge;
reg clk_d, clk_d1;

// Detect rising edge
always @(posedge clk) begin
	clk_d <= clk;
end

// Detect falling edge
always @(negedge clk) begin
	clk_d1 <= clk;
end

// Flip-flops for rising edge
always @(posedge clk) begin
	if (clk_d)
		q_posedge <= d;
end

// Flip-flops for falling edge
always @(negedge clk) begin
	if (!clk_d1)
		q_negedge <= d;
end

// Combine results from both edges
always @(posedge clk or negedge clk) begin
	q <= clk ? q_posedge : q_negedge;
end

endmodule

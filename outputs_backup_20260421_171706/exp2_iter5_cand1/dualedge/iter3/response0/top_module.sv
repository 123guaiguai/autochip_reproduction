module top_module(
	input clk,
	input d,
	output reg q
);

reg d_pos, d_neg;
reg clk_prev;

always @(posedge clk) begin
	clk_prev <= clk;
	d_pos <= d;
end

always @(negedge clk) begin
	d_neg <= d;
end

always @(posedge clk) begin
	if (clk_prev != clk) begin  // Detect transition from negedge to posedge
		q <= d_neg;  // Use value sampled on negedge
	end else begin
		q <= d_pos;  // Use value sampled on posedge
	end
end

endmodule
module top_module(
	input clk,
	input d,
	output reg q
);

reg d_last;
reg d_pos, d_neg;

always @(posedge clk) begin
	d_last <= d;
	d_pos <= d;
end

always @(negedge clk) begin
	d_last <= d;
	d_neg <= d;
end

always @(posedge clk) begin
	q <= d_last;
end

always @(negedge clk) begin
	q <= d_last;
end

endmodule

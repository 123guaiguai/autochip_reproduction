module top_module(
	input clk,
	input d,
	output reg q);

reg d_pos, d_neg;

always @(posedge clk) begin
	d_pos <= d;
end

always @(negedge clk) begin
	d_neg <= d;
end

always @(posedge clk or negedge clk) begin
	if (clk) // Check if posedge
		q <= d_neg; // Update q with value sampled on negedge
	else // otherwise it is negedge
		q <= d_pos; // Update q with value sampled on posedge
end

endmodule

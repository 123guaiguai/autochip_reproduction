module top_module(
	input clk,
	input d,
	output reg q);

reg last_clk;

always @(posedge clk or negedge clk) begin
	if (clk != last_clk) begin
		q <= d;
	end
	last_clk <= clk;
end

endmodule

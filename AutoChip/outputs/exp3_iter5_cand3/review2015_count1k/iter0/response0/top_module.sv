module top_module(
	input clk,
	input reset,
	output reg [9:0] q);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 10'b0; // Reset the counter to 0
	end else begin
		if (q == 10'b1111100111) begin // Check if the counter has reached 999 (binary for 999 is 1111100111)
			q <= 10'b0; // Wrap around to 0
		end else begin
			q <= q + 1'b1; // Increment the counter by 1
		end
	end
end

endmodule

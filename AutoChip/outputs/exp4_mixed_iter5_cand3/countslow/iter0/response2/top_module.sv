module top_module(
	input clk,
	input slowena,
	input reset,
	output reg [3:0] q);

always @(posedge clk or posedge reset) begin
	if (reset)
		q <= 4'b0000; // Synchronous reset to 0
	else if (slowena)
		q <= (q == 4'b1001) ? 4'b0000 : q + 1; // Increment counter if slowena is high, reset to 0 if it reaches 10
end

endmodule

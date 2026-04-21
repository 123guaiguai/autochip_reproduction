module top_module(
	input clk,
	input load,
	input [511:0] data,
	output reg [511:0] q
);

always @(posedge clk) begin
	if (load) begin
		q <= data;
	end else begin
		// Boundary conditions
		q[0] <= (q[1] & ~q[2]) | (~q[1] & q[2]); // Rule 110 logic for q[0] (leftmost cell)
		q[511] <= (~q[510] & q[509]); // Rule 110 logic for q[511] (rightmost cell)
		
		// Internal cells
		for (int i = 1; i < 511; i = i + 1) begin
			q[i] <= (q[i-1] & q[i] & ~q[i+1]) | (q[i-1] & ~q[i] & q[i+1]) | (~q[i-1] & q[i] & q[i+1]) | (~q[i-1] & ~q[i] & ~q[i+1]);
		end
	end
end

endmodule

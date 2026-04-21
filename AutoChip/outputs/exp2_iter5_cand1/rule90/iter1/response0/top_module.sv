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
		// Updating the cells
		q[0] <= q[1] ^ q[2]; // Boundary condition for leftmost cell
		q[511] <= q[510] ^ q[509]; // Boundary condition for rightmost cell
		for (integer i = 1; i < 511; i = i + 1) begin
			q[i] <= q[i-1] ^ q[i+1]; // Middle cells
		end
	end
end

endmodule

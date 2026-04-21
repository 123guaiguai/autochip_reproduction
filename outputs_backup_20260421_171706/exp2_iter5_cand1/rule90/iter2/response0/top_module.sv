module top_module(
	input clk,
	input load,
	input [511:0] data,
	output reg [511:0] q
);

reg [511:0] q_next;

always @(posedge clk) begin
	if (load) begin
		q <= data;
	end else begin
		// Update q to q_next
		q <= q_next;
	end
end

always @(*) begin
	q_next = q; // Default assign to itself to avoid latches
	// Updating the cells simultaneously
	q_next[0] = q[1] ^ q[2]; // Boundary condition for leftmost cell
	q_next[511] = q[510] ^ q[509]; // Boundary condition for rightmost cell
	for (integer i = 1; i < 511; i = i + 1) begin
		q_next[i] = q[i-1] ^ q[i+1]; // Middle cells
	end
end

endmodule

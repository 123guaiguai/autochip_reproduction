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
		q <= q_next;
	end
end

always @(*) begin
	// Initialize q_next to zero for all cells to avoid any undefined values
	q_next = 0;

	// Boundary condition for leftmost cell (q[0])
	q_next[0] = q[1]; // XOR with q[-1] is equivalent to q[1] since q[-1] is 0

	// Boundary condition for rightmost cell (q[511])
	q_next[511] = q[510]; // XOR with q[512] is equivalent to q[510] since q[512] is 0

	// Middle cells (q[1] to q[510])
	for (integer i = 1; i < 511; i = i + 1) begin
		q_next[i] = q[i-1] ^ q[i+1];
	end
end

endmodule

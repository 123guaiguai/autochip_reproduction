module top_module(
	input clk,
	input load,
	input [255:0] data,
	output reg [255:0] q);

reg [255:0] q_next; // Internal register to hold the next state

// Function to calculate the number of neighbors
function integer count_neighbors;
	input [255:0] grid;
	input integer i;
begin
	integer count;
	count = 0;

	// Get row and column of the current cell
	integer row, col;
	row = i / 16;
	col = i % 16;

	// Check all 8 neighbors
	count += grid[(row == 0 ? 15 : row - 1) * 16 + (col == 0 ? 15 : col - 1)]; // top-left
	count += grid[(row == 0 ? 15 : row - 1) * 16 + col]; // top
	count += grid[(row == 0 ? 15 : row - 1) * 16 + (col == 15 ? 0 : col + 1)]; // top-right
	count += grid[row * 16 + (col == 0 ? 15 : col - 1)]; // left
	count += grid[row * 16 + (col == 15 ? 0 : col + 1)]; // right
	count += grid[(row == 15 ? 0 : row + 1) * 16 + (col == 0 ? 15 : col - 1)]; // bottom-left
	count += grid[(row == 15 ? 0 : row + 1) * 16 + col]; // bottom
	count += grid[(row == 15 ? 0 : row + 1) * 16 + (col == 15 ? 0 : col + 1)]; // bottom-right

	count_neighbors = count;
end
endfunction

always @(posedge clk) begin
	if (load) begin
		q <= data; // Load data into q if load is active
	end else begin
		// Update q to q_next
		q <= q_next;
	end
end

always @(*) begin
	integer i;
	for (i = 0; i < 256; i = i + 1) begin
		integer neighbors;
		neighbors = count_neighbors(q, i);

		// Determine the next state based on the number of neighbors
		if (neighbors <= 1 || neighbors >= 4) begin
			q_next[i] = 1'b0; // Cell dies
		end else if (neighbors == 3) begin
			q_next[i] = 1'b1; // Cell becomes alive
		end else begin
			q_next[i] = q[i]; // Cell state remains the same
		end
	end
end

endmodule

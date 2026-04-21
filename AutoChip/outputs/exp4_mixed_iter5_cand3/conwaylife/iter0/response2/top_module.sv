module top_module(
	input clk,
	input load,
	input [255:0] data,
	output reg [255:0] q);

reg [255:0] q_next;

// Function to count the number of neighbors
function integer count_neighbors;
	input [255:0] grid;
	input integer x;
	input integer y;
	integer count;
	integer nx, ny;
begin
	count = 0;
	for (nx = x-1; nx <= x+1; nx = nx + 1) begin
		for (ny = y-1; ny <= y+1; ny = ny + 1) begin
			if (nx == x && ny == y) continue; // Skip the cell itself
			count = count + grid[(((nx + 16) % 16) * 16) + ((ny + 16) % 16)];
		end
	end
	count_neighbors = count;
end
endfunction

// Logic to compute the next state
always @(posedge clk) begin
	if (load) begin
		q <= data; // Load initial state
	end else begin
		// Compute next state for each cell
		for (integer i = 0; i < 16; i = i + 1) begin
			for (integer j = 0; j < 16; j = j + 1) begin
				integer neighbors;
				neighbors = count_neighbors(q, i, j);
				if (neighbors == 3) begin
					q_next[i*16 + j] = 1; // Cell becomes alive with 3 neighbors
				end else if (neighbors == 2) begin
					q_next[i*16 + j] = q[i*16 + j]; // Cell state remains the same with 2 neighbors
				end else begin
					q_next[i*16 + j] = 0; // Cell becomes dead otherwise
				end
			end
		end
		q <= q_next;
	end
end

endmodule

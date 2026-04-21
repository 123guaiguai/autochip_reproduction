module top_module(
	input clk,
	input load,
	input [255:0] data,
	output reg [255:0] q);

	// Temporary register to store the next state
	reg [255:0] next_q;

	// Function to count neighbors
	function integer count_neighbors;
		input [255:0] grid;
		input integer row, col;
		integer count;
		integer r, c;

		count = 0;
		for (r = row - 1; r <= row + 1; r = r + 1) begin
			for (c = col - 1; c <= col + 1; c = c + 1) begin
				// Wrap around the edges to create a toroid
				integer wrapped_r = (r + 16) % 16;
				integer wrapped_c = (c + 16) % 16;
				if (grid[wrapped_r * 16 + wrapped_c] == 1 && !(r == row && c == col)) begin
					count = count + 1;
				end
			end
		end
		count_neighbors = count;
	endfunction

	always @(posedge clk) begin
		if (load) begin
			// Load initial state
			q <= data;
		end else begin
			// Calculate next state
			for (integer r = 0; r < 16; r = r + 1) begin
				for (integer c = 0; c < 16; c = c + 1) begin
					integer neighbors = count_neighbors(q, r, c);
					case (neighbors)
						0, 1: next_q[r * 16 + c] <= 0;
						2: next_q[r * 16 + c] <= q[r * 16 + c];
						3: next_q[r * 16 + c] <= 1;
						default: next_q[r * 16 + c] <= 0;
					endcase
				end
			end
			q <= next_q;
		end
	end
endmodule

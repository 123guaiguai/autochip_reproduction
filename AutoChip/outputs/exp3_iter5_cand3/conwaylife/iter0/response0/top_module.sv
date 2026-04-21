module top_module(
	input clk,
	input load,
	input [255:0] data,
	output reg [255:0] q);

	// Internal register to hold the grid state
	reg [255:0] next_q;

	// Function to count neighbors
	function integer count_neighbors;
		input [255:0] grid;
		input integer x, y;
		integer count;
		integer i, j;
	begin
		count = 0;
		for (i = -1; i <= 1; i = i + 1) begin
			for (j = -1; j <= 1; j = j + 1) begin
				if (!(i == 0 && j == 0)) begin
					count = count + grid[(((y + i + 16) % 16) * 16) + ((x + j + 16) % 16)];
				end
			end
		end
		count_neighbors = count;
	end
	endfunction

	always @(posedge clk) begin
		if (load) begin
			q <= data;
		end else begin
			// Calculate the next state of the board
			for (integer y = 0; y < 16; y = y + 1) begin
				for (integer x = 0; x < 16; x = x + 1) begin
					integer neighbors;
					neighbors = count_neighbors(q, x, y);
					if (neighbors == 3) begin
						next_q[(y * 16) + x] = 1'b1;
					end else if (neighbors == 2) begin
						next_q[(y * 16) + x] = q[(y * 16) + x];
					end else begin
						next_q[(y * 16) + x] = 1'b0;
					end
				end
			end
			q <= next_q;
		end
	end
endmodule

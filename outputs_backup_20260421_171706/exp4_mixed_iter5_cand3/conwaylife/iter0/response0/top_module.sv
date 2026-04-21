module top_module(
	input clk,
	input load,
	input [255:0] data,
	output reg [255:0] q);

reg [255:0] next_q;

// Function to calculate the number of neighbors for a cell in a 16x16 toroidal grid
function integer count_neighbors;
	input [255:0] grid;
	input integer x, y; // x: column index, y: row index
	integer i, j;
	integer count;
begin
	count = 0;
	for (i = -1; i <= 1; i = i + 1) begin
		for (j = -1; j <= 1; j = j + 1) begin
			if (i == 0 && j == 0) continue; // Skip the cell itself
			count = count + grid[(((y + j + 16) % 16) * 16) + ((x + i + 16) % 16)];
		end
	end
	count_neighbors = count;
end
endfunction

always @(posedge clk) begin
	if (load) begin
		q <= data;
	end else begin
		q <= next_q;
	end
end

always @(*) begin
	integer x, y;
	integer neighbors;
	for (y = 0; y < 16; y = y + 1) begin
		for (x = 0; x < 16; x = x + 1) begin
			neighbors = count_neighbors(q, x, y);
			case (neighbors)
				0, 1: next_q[y*16 + x] = 1'b0;
				2: next_q[y*16 + x] = q[y*16 + x];
				3: next_q[y*16 + x] = 1'b1;
				default: next_q[y*16 + x] = 1'b0;
			endcase
		end
	end
end

endmodule

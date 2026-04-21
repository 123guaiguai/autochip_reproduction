module top_module(
	input clk,
	input load,
	input [255:0] data,
	output reg [255:0] q);

reg [255:0] q_next;
integer i;

always @(posedge clk) begin
	if (load)
		q <= data;
	else
		q <= q_next;
end

always @(*) begin
	for (i = 0; i < 256; i = i + 1) begin
		integer row = i / 16;
		integer col = i % 16;
		integer count;

		count = 0; // Explicit initialization of count to avoid warning

		// Count the neighbors
		count = count + q[16 * ((row - 1 + 16) % 16) + (col - 1 + 16) % 16]; // top-left
		count = count + q[16 * ((row - 1 + 16) % 16) + col]; // top
		count = count + q[16 * ((row - 1 + 16) % 16) + (col + 1) % 16]; // top-right
		count = count + q[16 * row + (col - 1 + 16) % 16]; // left
		count = count + q[16 * row + (col + 1) % 16]; // right
		count = count + q[16 * ((row + 1) % 16) + (col - 1 + 16) % 16]; // bottom-left
		count = count + q[16 * ((row + 1) % 16) + col]; // bottom
		count = count + q[16 * ((row + 1) % 16) + (col + 1) % 16]; // bottom-right

		// Determine the next state based on the rules
		if (count == 3)
			q_next[i] = 1;
		else if (count == 2)
			q_next[i] = q[i];
		else
			q_next[i] = 0;
	end
end

endmodule

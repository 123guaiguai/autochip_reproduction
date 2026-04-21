module top_module(
	input clk,
	input load,
	input [511:0] data,
	output reg [511:0] q
);

// Temporary variable to hold the next state
reg [511:0] next_q;

always @(posedge clk) begin
	if (load) begin
		q <= data;
	end else begin
		q <= next_q;
	end
end

always @(*) begin
	// Initialize next_q to avoid latches
	next_q = q;
	// Main cells computation
	for (int i = 0; i < 512; i = i + 1) begin
		int left = (i == 0) ? 1'b0 : q[i-1];
		int center = q[i];
		int right = (i == 511) ? 1'b0 : q[i+1];
		
		// Apply Rule 110 logic
		if (left == 1'b1 && center == 1'b1 && right == 1'b1) begin
			next_q[i] = 1'b0;
		end else if (left == 1'b1 && center == 1'b1 && right == 1'b0) begin
			next_q[i] = 1'b1;
		end else if (left == 1'b1 && center == 1'b0 && right == 1'b1) begin
			next_q[i] = 1'b1;
		end else if (left == 1'b1 && center == 1'b0 && right == 1'b0) begin
			next_q[i] = 1'b0;
		end else if (left == 1'b0 && center == 1'b1 && right == 1'b1) begin
			next_q[i] = 1'b1;
		end else if (left == 1'b0 && center == 1'b1 && right == 1'b0) begin
			next_q[i] = 1'b1;
		end else if (left == 1'b0 && center == 1'b0 && right == 1'b1) begin
			next_q[i] = 1'b1;
		end else if (left == 1'b0 && center == 1'b0 && right == 1'b0) begin
			next_q[i] = 1'b0;
		end
	end
end

endmodule

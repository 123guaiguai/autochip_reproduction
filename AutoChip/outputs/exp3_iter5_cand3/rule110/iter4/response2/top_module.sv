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
	next_q = 512'b0;
	
	// Main cells computation
	for (int i = 0; i < 512; i = i + 1) begin
		int left, center, right;
		// Handle boundary conditions: treat q[-1] and q[512] as 0
		left = (i == 0) ? 0 : q[i-1];
		right = (i == 511) ? 0 : q[i+1];
		center = q[i];
		
		// Apply Rule 110
		case ({left, center, right})
			3'b111: next_q[i] = 1'b0;
			3'b110: next_q[i] = 1'b1;
			3'b101: next_q[i] = 1'b1;
			3'b100: next_q[i] = 1'b0;
			3'b011: next_q[i] = 1'b1;
			3'b010: next_q[i] = 1'b1;
			3'b001: next_q[i] = 1'b1;
			3'b000: next_q[i] = 1'b0;
			default: next_q[i] = 1'b0; // Default case just to avoid any latches
		endcase
	end
end

endmodule

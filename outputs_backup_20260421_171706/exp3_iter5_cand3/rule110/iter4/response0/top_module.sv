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
	// Boundary conditions: treat q[-1] and q[512] as 0
	next_q[0] = (~q[1] & q[2]) | (q[1] & ~q[2]); // Corrected based on rule 110
	next_q[511] = (q[510] & ~q[509]) | (~q[510] & q[509]); // Corrected based on rule 110
	// Main cells computation
	for (int i = 1; i < 511; i = i + 1) begin
		case ({q[i-1], q[i], q[i+1]})
			3'b111: next_q[i] = 1'b0;
			3'b110: next_q[i] = 1'b1;
			3'b101: next_q[i] = 1'b1;
			3'b100: next_q[i] = 1'b0;
			3'b011: next_q[i] = 1'b1;
			3'b010: next_q[i] = 1'b1;
			3'b001: next_q[i] = 1'b1;
			3'b000: next_q[i] = 1'b0;
		endcase
	end
end

endmodule

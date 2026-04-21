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
	
	// Boundary conditions: q[-1] and q[512] are considered as 0
	next_q[0]   = (0 & q[1] & q[2]) | (0 & ~q[1] & q[2]) | (0 & ~q[1] & ~q[2]) | (q[1] & q[2]) | (q[1] & ~q[2]); // q[0] depends on q[1] and q[2]
	next_q[511] = (q[510] & q[509] & 0) | (q[510] & ~q[509] & 0) | (q[510] & ~q[509] & 0) | (~q[510] & q[509] & 0) | (~q[510] & ~q[509] & 0) | (~q[510] & q[509]); // q[511] depends on q[510] and q[509]
	
	// Apply rule 110 for inner cells
	for (int i = 1; i < 511; i = i + 1) begin
		next_q[i] = (q[i-1] & q[i] & q[i+1]) |
					(q[i-1] & ~q[i] & ~q[i+1]) |
					(~q[i-1] & q[i] & ~q[i+1]) |
					(~q[i-1] & ~q[i] & q[i+1]);
	end
end

endmodule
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
	
	// Boundary conditions
	next_q[0]   = (q[1] & q[2]) | (q[1] & ~q[2]); // q[0] depends on q[1] and q[2]
	next_q[511] = (~q[509] & q[510]); // q[511] depends on q[510] and q[509]
	
	// Apply rule 110 for inner cells
	for (int i = 1; i < 511; i = i + 1) begin
		next_q[i] = (q[i-1] & q[i] & q[i+1]) |
					(q[i-1] & ~q[i] & ~q[i+1]) |
					(~q[i-1] & q[i] & ~q[i+1]) |
					(~q[i-1] & ~q[i] & q[i+1]);
	end
end

endmodule

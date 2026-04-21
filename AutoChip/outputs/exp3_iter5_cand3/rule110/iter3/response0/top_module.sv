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
	// Calculate next state for each cell based on Rule 110
	for (int i = 0; i < 512; i = i + 1) begin
		if (i == 0) begin
			// Left boundary condition (q[-1] and q[512] are 0)
			case ({1'b0, q[i], q[i+1]})
				3'b111: next_q[i] = 1'b0;
				3'b110: next_q[i] = 1'b1;
				3'b101: next_q[i] = 1'b1;
				3'b100: next_q[i] = 1'b0;
				3'b011: next_q[i] = 1'b1;
				3'b010: next_q[i] = 1'b1;
				3'b001: next_q[i] = 1'b1;
				3'b000: next_q[i] = 1'b0;
			endcase
		end else if (i == 511) begin
			// Right boundary condition (q[-1] and q[512] are 0)
			case ({q[i-1], q[i], 1'b0})
				3'b111: next_q[i] = 1'b0;
				3'b110: next_q[i] = 1'b1;
				3'b101: next_q[i] = 1'b1;
				3'b100: next_q[i] = 1'b0;
				3'b011: next_q[i] = 1'b1;
				3'b010: next_q[i] = 1'b1;
				3'b001: next_q[i] = 1'b1;
				3'b000: next_q[i] = 1'b0;
			endcase
		end else begin
			// Normal cells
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
end

endmodule

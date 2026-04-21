module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

	// Define the states
	typedef enum reg [1:0] {A, B, C, D} state_t;

	// Declare the current and next state variables
	state_t state, next_state;

	// State transition logic
	always_ff @(posedge clk, posedge areset) begin
		if (areset)
			state <= A; // Asynchronous reset to state A
		else
			state <= next_state;
	end

	// Next state and output logic
	always_comb begin
		case (state)
			A: begin
				if (in == 0)
					next_state = A;
				else
					next_state = B;
				out = 0;
			end
			B: begin
				if (in == 0)
					next_state = C;
				else
					next_state = B;
				out = 0;
			end
			C: begin
				if (in == 0)
					next_state = A;
				else
					next_state = D;
				out = 0;
			end
			D: begin
				if (in == 0)
					next_state = C;
				else
					next_state = B;
				out = 1;
			end
			default: begin
				next_state = A;
				out = 0;
			end
		endcase
	end

endmodule

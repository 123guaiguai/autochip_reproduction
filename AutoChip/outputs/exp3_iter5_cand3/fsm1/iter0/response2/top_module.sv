module top_module (
	input clk,
	input in,
	input areset,
	output out
);

	// Define the states
	typedef enum logic {
		A = 1'b0,
		B = 1'b1
	} state_t;

	// Declare the state variables
	state_t state, next_state;

	// State register
	always_ff @(posedge clk or posedge areset) begin
		if (areset) 
			state <= B;
		else 
			state <= next_state;
	end

	// Next state logic
	always_comb begin
		case (state)
			A: begin
				if (in == 0)
					next_state = B;
				else
					next_state = A;
			end
			B: begin
				if (in == 0)
					next_state = A;
				else
					next_state = B;
			end
			default: 
				next_state = B; // Default case to ensure we don't get an unknown state
		endcase
	end

	// Output logic (Moore machine - output depends on current state)
	always_comb begin
		case (state)
			A: out = 1'b1;
			B: out = 1'b0;
			default: out = 1'b0; // Default case to ensure we don't get an unknown output
		endcase
	end

endmodule

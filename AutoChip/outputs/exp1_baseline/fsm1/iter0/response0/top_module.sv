module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

	// Define the states
	typedef enum reg { STATE_B, STATE_A } state_t;
	state_t current_state, next_state;

	// State machine's next state logic
	always @(*) begin
		case (current_state)
			STATE_B: begin
				if (in == 0)
					next_state = STATE_A;
				else
					next_state = STATE_B;
			end
			STATE_A: begin
				if (in == 0)
					next_state = STATE_B;
				else
					next_state = STATE_A;
			end
			default: next_state = STATE_B; // default case for safety
		endcase
	end

	// State machine's state register with async reset
	always @(posedge clk or posedge areset) begin
		if (areset)
			current_state <= STATE_B;
		else
			current_state <= next_state;
	end

	// Output logic (assuming out is high when in state A)
	always @(current_state) begin
		case (current_state)
			STATE_A: out = 1'b1;
			STATE_B: out = 1'b0;
			default: out = 1'b0; // default case for safety
		endcase
	end

endmodule

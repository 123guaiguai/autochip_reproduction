module top_module (
	input clk,
	input j,
	input k,
	input areset,
	output reg out
);
	// Define the states
	typedef enum reg { OFF, ON } state_t;

	// Declare current and next state
	state_t current_state, next_state;

	// State register with asynchronous reset
	always @(posedge clk or posedge areset) begin
		if (areset)
			current_state <= OFF;
		else
			current_state <= next_state;
	end

	// Next state logic
	always @(*) begin
		case (current_state)
			OFF: begin
				if (j)
					next_state = ON;
				else
					next_state = OFF;
			end
			ON: begin
				if (k)
					next_state = OFF;
				else
					next_state = ON;
			end
			default: next_state = OFF; // Default case
		endcase
	end

	// Output logic
	always @(current_state) begin
		case (current_state)
			OFF: out = 0;
			ON: out = 1;
			default: out = 0; // Default case
		endcase
	end
endmodule

module top_module (
	input clk,
	input j,
	input k,
	input areset,
	output reg out
);

// Define states
typedef enum logic { OFF, ON } state_t;

// Declare the current and next state
state_t current_state, next_state;

// State transition and output logic
always_ff @(posedge clk or posedge areset) begin
	if (areset)
		current_state <= OFF;
	else
		current_state <= next_state;
end

always_comb begin
	case (current_state)
		OFF: begin
			if (j)
				next_state = ON;
			else
				next_state = OFF;
			out = 0;
		end
		ON: begin
			if (k)
				next_state = OFF;
			else
				next_state = ON;
			out = 1;
		end
	endcase
end

endmodule

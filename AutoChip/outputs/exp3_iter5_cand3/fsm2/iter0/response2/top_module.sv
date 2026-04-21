module top_module (
	input clk,
	input j,
	input k,
	input areset,
	output out
);

	// Define the states
	typedef enum reg { OFF, ON } state_t;
	
	// Declare the current and next state variables
	reg state, next_state;
	
	// Asynchronous reset and state register
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= OFF;
		else
			state <= next_state;
	end
	
	// Next state logic
	always_comb begin
		case (state)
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
			default: next_state = OFF; // Default case is necessary for proper synthesis
		endcase
	end
	
	// Output logic
	assign out = (state == ON);
	
endmodule

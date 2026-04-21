module top_module (
	input clk,
	input j,
	input k,
	input areset,
	output reg out
);
	// Define the states
	typedef enum reg { OFF, ON } state_t;
	state_t current_state, next_state;

	// State register with asynchronous reset
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			current_state <= OFF;
			out           <= 0;
		end else begin
			current_state <= next_state;
		end
	end

	// Next state logic and output logic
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
			default: begin
				next_state = OFF;
				out = 0;
			end
		endcase
	end

endmodule

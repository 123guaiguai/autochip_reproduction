module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

	reg currentState, nextState;

	// Define states
	parameter state_A = 1'b0;
	parameter state_B = 1'b1;

	// State transition logic
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			currentState <= state_B;
		end else begin
			currentState <= nextState;
		end
	end

	always @(*) begin
		case (currentState)
			state_A: begin
				if (in == 0)
					nextState = state_B;
				else
					nextState = state_A;
			end
			state_B: begin
				if (in == 0)
					nextState = state_A;
				else
					nextState = state_B;
			end
			default: nextState = state_B; // Default to state_B
		endcase
	end

	// Output logic
	assign out = currentState; // Output is high when in state_A (1) and low when in state_B (0)

endmodule

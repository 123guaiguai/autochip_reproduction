module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

	// Define the states
	typedef enum reg { STATE_B, STATE_A } state_t;
	state_t state, next_state;

	// State register with async reset
	always @(posedge clk or posedge areset) begin
		if (areset)
			state <= STATE_B;
		else
			state <= next_state;
	end

	// Next state logic
	always @(*) begin
		case (state)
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
			default: next_state = STATE_B;
		endcase
	end

	// Output logic
	always @(*) begin
		case (state)
			STATE_B: out = 1;
			STATE_A: out = 0;
			default: out = 1;
		endcase
	end

endmodule

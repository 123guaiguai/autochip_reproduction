module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

	typedef enum reg {STATE_B, STATE_A} state_t;
	state_t state, next_state;

	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= STATE_B;
		else
			state <= next_state;
	end

	always_comb begin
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
			default: next_state = STATE_B; // Ensure default case for safety
		endcase
	end

	always_comb begin
		out = (state == STATE_A) ? 1 : 0;
	end

endmodule

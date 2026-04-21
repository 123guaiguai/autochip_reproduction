module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	output walk_left,
	output walk_right,
	output aaah
);

	// Define states
	typedef enum logic [2:0] {FALLING, WALK_LEFT, WALK_RIGHT} state_t;

	// State registers
	state_t state_reg, state_next;

	// State transition logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state_reg <= WALK_LEFT;
		else
			state_reg <= state_next;
	end

	// Next state and output logic
	always_comb begin
		state_next = state_reg;
		walk_left = 0;
		walk_right = 0;
		aaah = 0;

		case (state_reg)
			FALLING: begin
				if (ground)
					state_next = (bump_left) ? WALK_RIGHT : WALK_LEFT;
				else
					aaah = 1;
			end
			WALK_LEFT: begin
				if (!ground)
					state_next = FALLING;
				else if (bump_left)
					state_next = WALK_RIGHT;
				else
					walk_left = 1;
			end
			WALK_RIGHT: begin
				if (!ground)
					state_next = FALLING;
				else if (bump_right)
					state_next = WALK_LEFT;
				else
					walk_right = 1;
			end
			default: state_next = WALK_LEFT; // Default case, reset state
		endcase
	end

endmodule

module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	output walk_left,
	output walk_right
);

	// Define states
	typedef enum logic { WALK_LEFT, WALK_RIGHT } state_t;
	state_t state, next_state;

	// State register
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= WALK_LEFT;
		else
			state <= next_state;
	end

	// Next state logic
	always_comb begin
		case (state)
			WALK_LEFT: begin
				if (bump_left | (bump_left & bump_right))
					next_state = WALK_RIGHT;
				else
					next_state = WALK_LEFT;
			end
			WALK_RIGHT: begin
				if (bump_right | (bump_left & bump_right))
					next_state = WALK_LEFT;
				else
					next_state = WALK_RIGHT;
			end
		endcase
	end

	// Output logic
	assign walk_left = (state == WALK_LEFT);
	assign walk_right = (state == WALK_RIGHT);

endmodule

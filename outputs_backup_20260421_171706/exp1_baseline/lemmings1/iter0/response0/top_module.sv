module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	output reg walk_left,
	output reg walk_right
);
	
	// Define states
	typedef enum reg { WALK_LEFT, WALK_RIGHT } state_t;
	state_t state, next_state;

	// State register
	always @(posedge clk or posedge areset) begin
		if (areset)
			state <= WALK_LEFT;
		else
			state <= next_state;
	end

	// Next state logic
	always @(*) begin
		next_state = state;
		case (state)
			WALK_LEFT: begin
				if (bump_left | (bump_left & bump_right))
					next_state = WALK_RIGHT;
			end
			WALK_RIGHT: begin
				if (bump_right | (bump_left & bump_right))
					next_state = WALK_LEFT;
			end
		endcase
	end

	// Output logic
	always @(state) begin
		case (state)
			WALK_LEFT: begin
				walk_left = 1;
				walk_right = 0;
			end
			WALK_RIGHT: begin
				walk_left = 0;
				walk_right = 1;
			end
		endcase
	end

endmodule

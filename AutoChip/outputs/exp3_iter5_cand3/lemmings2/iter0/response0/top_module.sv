module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	output reg walk_left,
	output reg walk_right,
	output reg aaah
);

	// Define states
	typedef enum reg [1:0] {IDLE, WALK_LEFT, WALK_RIGHT, FALL} state_t;
	state_t state, next_state;

	// State transition logic
	always @(posedge clk or posedge areset) begin
		if (areset)
			state <= IDLE;
		else
			state <= next_state;
	end

	// Next state decoding
	always @(*) begin
		next_state = state;
		case (state)
			IDLE: begin
				// Reset condition, start walking left
				next_state = WALK_LEFT;
			end
			WALK_LEFT: begin
				if (!ground)
					next_state = FALL;
				else if (bump_left)
					next_state = WALK_RIGHT;
			end
			WALK_RIGHT: begin
				if (!ground)
					next_state = FALL;
				else if (bump_right)
					next_state = WALK_LEFT;
			end
			FALL: begin
				if (ground)
					next_state = (walk_left) ? WALK_LEFT : WALK_RIGHT;
			end
		endcase
	end

	// Output decoding
	always @(state) begin
		walk_left = 0;
		walk_right = 0;
		aaah = 0;
		case (state)
			WALK_LEFT: begin
				walk_left = 1;
			end
			WALK_RIGHT: begin
				walk_right = 1;
			end
			FALL: begin
				aaah = 1;
			end
		endcase
	end

endmodule

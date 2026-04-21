module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	input dig,
	output walk_left,
	output walk_right,
	output aaah,
	output digging
);

	// Define states
	typedef enum logic [2:0] {
		WALK_LEFT = 3'b001,
		WALK_RIGHT = 3'b010,
		FALL = 3'b100,
		DIG_LEFT = 3'b011,
		DIG_RIGHT = 3'b101
	} state_t;

	state_t state, next_state;

	// State transition logic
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
				if (!ground) begin
					next_state = FALL;
				end else if (bump_right) begin
					next_state = WALK_RIGHT;
				end else if (dig) begin
					next_state = DIG_LEFT;
				end else begin
					next_state = WALK_LEFT;
				end
			end
			WALK_RIGHT: begin
				if (!ground) begin
					next_state = FALL;
				end else if (bump_left) begin
					next_state = WALK_LEFT;
				end else if (dig) begin
					next_state = DIG_RIGHT;
				end else begin
					next_state = WALK_RIGHT;
				end
			end
			FALL: begin
				if (ground) begin
					if (state == WALK_LEFT)
						next_state = WALK_LEFT;
					else
						next_state = WALK_RIGHT;
				end else begin
					next_state = FALL;
				end
			end
			DIG_LEFT: begin
				if (!ground) begin
					next_state = FALL;
				end else begin
					next_state = DIG_LEFT;
				end
			end
			DIG_RIGHT: begin
				if (!ground) begin
					next_state = FALL;
				end else begin
					next_state = DIG_RIGHT;
				end
			end
			default: begin
				next_state = WALK_LEFT;
			end
		endcase
	end

	// Output logic
	always_comb begin
		walk_left = (state == WALK_LEFT);
		walk_right = (state == WALK_RIGHT);
		aaah = (state == FALL);
		digging = (state == DIG_LEFT) || (state == DIG_RIGHT);
	end

endmodule

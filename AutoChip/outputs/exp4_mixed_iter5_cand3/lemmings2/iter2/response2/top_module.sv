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
	typedef enum logic [1:0] {
		WALK_LEFT = 2'b00,
		WALK_RIGHT = 2'b01,
		FALLING = 2'b10
	} state_t;

	state_t state, next_state;

	// State register
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= WALK_LEFT;
		else
			state <= next_state;
	end

	// Internal state to track the direction before falling
	state_t direction_before_fall;

	// Next state logic
	always_comb begin
		case (state)
			WALK_LEFT: begin
				if (!ground)
					next_state = FALLING;
				else if (bump_left || (bump_left && bump_right))
					next_state = WALK_RIGHT;
				else
					next_state = WALK_LEFT;
			end

			WALK_RIGHT: begin
				if (!ground)
					next_state = FALLING;
				else if (bump_right || (bump_left && bump_right))
					next_state = WALK_LEFT;
				else
					next_state = WALK_RIGHT;
			end

			FALLING: begin
				if (ground) begin
					next_state = direction_before_fall; // Resume walking in the same direction
				end else
					next_state = FALLING;
			end

			default:
				next_state = WALK_LEFT;
		endcase
	end

	// Update the direction_before_fall register
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			direction_before_fall <= WALK_LEFT;
		else if (state == WALK_LEFT && next_state == FALLING)
			direction_before_fall <= WALK_LEFT;
		else if (state == WALK_RIGHT && next_state == FALLING)
			direction_before_fall <= WALK_RIGHT;
	end

	// Output logic
	always_comb begin
		case (state)
			WALK_LEFT: begin
				walk_left = 1;
				walk_right = 0;
				aaah = 0;
			end

			WALK_RIGHT: begin
				walk_left = 0;
				walk_right = 1;
				aaah = 0;
			end

			FALLING: begin
				walk_left = 0;
				walk_right = 0;
				aaah = 1;
			end

			default: begin
				walk_left = 1;
				walk_right = 0;
				aaah = 0;
			end
		endcase
	end

endmodule

module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	input dig,
	output reg walk_left,
	output reg walk_right,
	output reg aaah,
	output reg digging
);

	// Define states
	typedef enum logic [2:0] {
		IDLE          = 3'b000,
		WALK_LEFT     = 3'b001,
		WALK_RIGHT    = 3'b010,
		FALLING       = 3'b011,
		DIGGING_LEFT  = 3'b100,
		DIGGING_RIGHT = 3'b101
	} state_t;

	// State registers
	state_t current_state, next_state;

	// State machine logic
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			current_state <= WALK_LEFT;
		end else begin
			current_state <= next_state;
		end
	end

	// Next state logic
	always @(*) begin
		case (current_state)
			IDLE: begin
				if (ground)
					next_state = WALK_LEFT;
				else
					next_state = IDLE;
			end

			WALK_LEFT: begin
				if (!ground)
					next_state = FALLING;
				else if (dig)
					next_state = DIGGING_LEFT;
				else if (bump_left)
					next_state = WALK_RIGHT;
				else
					next_state = WALK_LEFT;
			end

			WALK_RIGHT: begin
				if (!ground)
					next_state = FALLING;
				else if (dig)
					next_state = DIGGING_RIGHT;
				else if (bump_right)
					next_state = WALK_LEFT;
				else
					next_state = WALK_RIGHT;
			end

			FALLING: begin
				if (ground)
					next_state = (current_state == WALK_LEFT) ? WALK_LEFT : WALK_RIGHT;
				else
					next_state = FALLING;
			end

			DIGGING_LEFT: begin
				if (!ground)
					next_state = FALLING;
				else
					next_state = DIGGING_LEFT;
			end

			DIGGING_RIGHT: begin
				if (!ground)
					next_state = FALLING;
				else
					next_state = DIGGING_RIGHT;
			end

			default:
				next_state = IDLE;
		endcase
	end

	// Output logic
	always @(current_state) begin
		case (current_state)
			WALK_LEFT: begin
				walk_left = 1;
				walk_right = 0;
				aaah = 0;
				digging = 0;
			end

			WALK_RIGHT: begin
				walk_left = 0;
				walk_right = 1;
				aaah = 0;
				digging = 0;
			end

			FALLING: begin
				walk_left = 0;
				walk_right = 0;
				aaah = 1;
				digging = 0;
			end

			DIGGING_LEFT: begin
				walk_left = 0;
				walk_right = 0;
				aaah = 0;
				digging = 1;
			end

			DIGGING_RIGHT: begin
				walk_left = 0;
				walk_right = 0;
				aaah = 0;
				digging = 1;
			end

			default: begin
				walk_left = 1;
				walk_right = 0;
				aaah = 0;
				digging = 0;
			end
		endcase
	end

endmodule

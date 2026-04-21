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
		WALK_LEFT = 3'b000,  // Walking left
		WALK_RIGHT = 3'b001, // Walking right
		FALLING = 3'b010,    // Falling
		DIGGING = 3'b011     // Digging
	} state_t;

	state_t state, next_state;
	state_t prev_walk_state; // Save the walking state before falling

	// Outputs
	assign walk_left = (state == WALK_LEFT);
	assign walk_right = (state == WALK_RIGHT);
	assign aaah = (state == FALLING);
	assign digging = (state == DIGGING);

	// State transition logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= WALK_LEFT;
			prev_walk_state <= WALK_LEFT;
		end else begin
			state <= next_state;
			if (state == WALK_LEFT || state == WALK_RIGHT) begin
				prev_walk_state <= state;
			end
		end
	end

	always_comb begin
		next_state = state; // Default to no change

		case (state)
			WALK_LEFT: begin
				if (!ground) begin
					next_state = FALLING;
				end else if (dig) begin
					next_state = DIGGING;
				end else if (bump_left) begin
					next_state = WALK_RIGHT;
				end else if (bump_right) begin
					next_state = WALK_RIGHT;
				end
			end

			WALK_RIGHT: begin
				if (!ground) begin
					next_state = FALLING;
				end else if (dig) begin
					next_state = DIGGING;
				end else if (bump_right) begin
					next_state = WALK_LEFT;
				end else if (bump_left) begin
					next_state = WALK_LEFT;
				end
			end

			FALLING: begin
				if (ground) begin
					next_state = prev_walk_state;
				end
			end

			DIGGING: begin
				if (!ground) begin
					next_state = FALLING;
				end
			end

			default: next_state = WALK_LEFT; // Should never hit
		endcase
	end

endmodule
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
		WALK_LEFT = 3'b000,  // Walking left
		WALK_RIGHT = 3'b001, // Walking right
		FALLING = 3'b010,    // Falling
		DIGGING = 3'b011     // Digging
	} state_t;

	state_t state, next_state;
	state_t prev_walk_state; // Save the walking state before falling

	// Outputs
	assign walk_left = (state == WALK_LEFT);
	assign walk_right = (state == WALK_RIGHT);
	assign aaah = (state == FALLING);
	assign digging = (state == DIGGING);

	// State transition logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= WALK_LEFT;
			prev_walk_state <= WALK_LEFT;
		end else begin
			state <= next_state;
			if (state == WALK_LEFT || state == WALK_RIGHT) begin
				prev_walk_state <= state;
			end
		end
	end

	always_comb begin
		next_state = state; // Default to no change

		case (state)
			WALK_LEFT: begin
				if (!ground) begin
					next_state = FALLING;
				end else if (dig) begin
					next_state = DIGGING;
				end else if (bump_left | bump_right) begin
					next_state = WALK_RIGHT;
				end
			end

			WALK_RIGHT: begin
				if (!ground) begin
					next_state = FALLING;
				end else if (dig) begin
					next_state = DIGGING;
				end else if (bump_left | bump_right) begin
					next_state = WALK_LEFT;
				end
			end

			FALLING: begin
				if (ground) begin
					next_state = prev_walk_state;
				end
			end

			DIGGING: begin
				if (!ground) begin
					next_state = FALLING;
				end
			end

			default: next_state = WALK_LEFT; // Should never hit
		endcase
	end

endmodule

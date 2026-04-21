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
	typedef enum logic [1:0] {FALLING, WALK_LEFT, WALK_RIGHT} state_t;

	// State registers
	state_t state_reg, state_next;

	// Output wire assignments
	assign walk_left = (state_reg == WALK_LEFT) ? 1'b1 : 1'b0;
	assign walk_right = (state_reg == WALK_RIGHT) ? 1'b1 : 1'b0;
	assign aaah = (state_reg == FALLING) ? 1'b1 : 1'b0;

	// State transition logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			state_reg <= WALK_LEFT;
		end else begin
			state_reg <= state_next;
		end
	end

	always_comb begin
		case (state_reg)
			FALLING: begin
				if (ground) begin
					if (bump_left)
						state_next = WALK_RIGHT;
					else if (bump_right)
						state_next = WALK_LEFT;
					else
						state_next = WALK_LEFT; // Default walking direction upon regaining ground
				end else begin
					state_next = FALLING;
				end
			end
			WALK_LEFT: begin
				if (!ground)
					state_next = FALLING;
				else if (bump_left)
					state_next = WALK_RIGHT;
				else if (bump_right)
					state_next = WALK_RIGHT;
				else
					state_next = WALK_LEFT;
			end
			WALK_RIGHT: begin
				if (!ground)
					state_next = FALLING;
				else if (bump_left)
					state_next = WALK_LEFT;
				else if (bump_right)
					state_next = WALK_LEFT;
				else
					state_next = WALK_RIGHT;
			end
			default: begin
				state_next = WALK_LEFT;
			end // Default case, reset state
		endcase
	end
endmodule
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
	typedef enum logic [1:0] {FALLING, WALK_LEFT, WALK_RIGHT} state_t;

	// State registers
	state_t state_reg, state_next;
	logic last_walk_left, last_walk_right;

	// Output wire assignments
	assign walk_left = (state_reg == WALK_LEFT) ? 1'b1 : 1'b0;
	assign walk_right = (state_reg == WALK_RIGHT) ? 1'b1 : 1'b0;
	assign aaah = (state_reg == FALLING) ? 1'b1 : 1'b0;

	// State transition logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			state_reg <= WALK_LEFT;
			last_walk_left <= 1'b1;
			last_walk_right <= 1'b0;
		end else begin
			state_reg <= state_next;
			if (state_reg != FALLING && state_next == FALLING) begin
				last_walk_left <= walk_left;
				last_walk_right <= walk_right;
			end
		end
	end

	always_comb begin
		state_next = state_reg;
		case (state_reg)
			FALLING: begin
				if (ground) begin
					if (last_walk_left)
						state_next = WALK_LEFT;
					else if (last_walk_right)
						state_next = WALK_RIGHT;
				end else begin
					state_next = FALLING;
				end
			end
			WALK_LEFT: begin
				if (!ground)
					state_next = FALLING;
				else if (bump_left)
					state_next = WALK_RIGHT;
				else if (bump_right)
					state_next = WALK_RIGHT;
				else
					state_next = WALK_LEFT;
			end
			WALK_RIGHT: begin
				if (!ground)
					state_next = FALLING;
				else if (bump_left)
					state_next = WALK_LEFT;
				else if (bump_right)
					state_next = WALK_LEFT;
				else
					state_next = WALK_RIGHT;
			end
			default: begin
				state_next = WALK_LEFT;
			end // Default case, reset state
		endcase
	end
endmodule

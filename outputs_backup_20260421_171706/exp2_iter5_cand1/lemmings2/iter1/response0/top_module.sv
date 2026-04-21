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

	// Declare internal registers for outputs
	reg walk_left_reg;
	reg walk_right_reg;
	reg aaah_reg;

	// Output wire assignments
	assign walk_left = walk_left_reg;
	assign walk_right = walk_right_reg;
	assign aaah = aaah_reg;

	// State transition logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			state_reg <= WALK_LEFT;
			walk_left_reg <= 1;
			walk_right_reg <= 0;
			aaah_reg <= 0;
		end else begin
			state_reg <= state_next;
			walk_left_reg <= 0;
			walk_right_reg <= 0;
			aaah_reg <= 0;
			
			case (state_reg)
				FALLING: begin
					if (ground) begin
						if (bump_left)
							state_next = WALK_RIGHT;
						else
							state_next = WALK_LEFT;
					end else begin
						aaah_reg <= 1;
						state_next = FALLING;
					end
				end
				WALK_LEFT: begin
					if (!ground)
						state_next = FALLING;
					else begin
						if (bump_left)
							state_next = WALK_RIGHT;
						else begin
							state_next = WALK_LEFT;
							walk_left_reg <= 1;
						end
					end
				end
				WALK_RIGHT: begin
					if (!ground)
						state_next = FALLING;
					else begin
						if (bump_right)
							state_next = WALK_LEFT;
						else begin
							state_next = WALK_RIGHT;
							walk_right_reg <= 1;
						end
					end
				end
				default: begin
					state_next = WALK_LEFT;
					walk_left_reg <= 1;
				end // Default case, reset state
			endcase
		end
	end
endmodule

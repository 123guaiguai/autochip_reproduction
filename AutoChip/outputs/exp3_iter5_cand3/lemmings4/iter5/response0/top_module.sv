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
	typedef enum reg [2:0] { WALK_LEFT, WALK_RIGHT, FALLING, DIGGING_L, DIGGING_R, SPLATTERED } state_t;
	state_t state, next_state;
	reg [4:0] fall_counter;

	always @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= WALK_LEFT;
			fall_counter <= 5'b0;
			walk_left <= 1;
			walk_right <= 0;
			aaah <= 0;
			digging <= 0;
		end else begin
			state <= next_state;
			
			if (state == FALLING) begin
				if (fall_counter < 20)
					fall_counter <= fall_counter + 1;
				else if (ground)
					state <= SPLATTERED;
			end else begin
				fall_counter <= 5'b0; // Reset fall counter if not falling
			end

			// Determine outputs based on the next state
			case (next_state)
				WALK_LEFT: begin
					walk_left <= 1;
					walk_right <= 0;
					aaah <= 0;
					digging <= 0;
				end
				WALK_RIGHT: begin
					walk_left <= 0;
					walk_right <= 1;
					aaah <= 0;
					digging <= 0;
				end
				FALLING: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 1;
					digging <= 0;
				end
				DIGGING_L: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 1;
				end
				DIGGING_R: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 1;
				end
				SPLATTERED: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 0;
				end
			endcase
		end
	end

	always @(*) begin
		next_state = state;

		case (state)
			WALK_LEFT: begin
				if (!ground)
					next_state = FALLING;
				else if (bump_right)
					next_state = WALK_RIGHT;
				else if (dig)
					next_state = DIGGING_L;
			end
			WALK_RIGHT: begin
				if (!ground)
					next_state = FALLING;
				else if (bump_left)
					next_state = WALK_LEFT;
				else if (dig)
					next_state = DIGGING_R;
			end
			FALLING: begin
				if (ground) begin
					if (fall_counter >= 20)
						next_state = SPLATTERED;
					else if (walk_left) // Resume walking in the original direction
						next_state = WALK_LEFT;
					else if (walk_right)
						next_state = WALK_RIGHT;
				end
			end
			DIGGING_L: begin
				if (!ground)
					next_state = FALLING;
				else if (walk_right)
					next_state = WALK_RIGHT; // After finishing digging, resume walking right
			end
			DIGGING_R: begin
				if (!ground)
					next_state = FALLING;
				else if (walk_left)
					next_state = WALK_LEFT; // After finishing digging, resume walking left
			end
			SPLATTERED: begin
				// Stay splattered, no transition
			end
		endcase
	end

endmodule

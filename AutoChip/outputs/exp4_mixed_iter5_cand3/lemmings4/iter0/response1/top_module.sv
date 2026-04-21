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

	typedef enum reg [2:0] {
		IDLE,
		WALK_LEFT,
		WALK_RIGHT,
		FALL,
		DIG_LEFT,
		DIG_RIGHT,
		SPLATTER
	} state_t;

	state_t state, next_state;
	reg [4:0] fall_timer;

	always @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= WALK_LEFT;
			fall_timer <= 0;
			walk_left <= 1;
			walk_right <= 0;
			aaah <= 0;
			digging <= 0;
		end else begin
			state <= next_state;
			case (next_state)
				FALL: begin
					if (fall_timer < 20)
						fall_timer <= fall_timer + 1;
					else
						fall_timer <= 20;
				end
				default: fall_timer <= 0;
			endcase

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
				FALL: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 1;
					digging <= 0;
				end
				DIG_LEFT: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 1;
				end
				DIG_RIGHT: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 1;
				end
				SPLATTER: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 0;
				end
				default: begin
					walk_left <= 1;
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
					next_state = FALL;
				else if (dig)
					next_state = DIG_LEFT;
				else if (bump_left || bump_right)
					next_state = WALK_RIGHT;
			end
			WALK_RIGHT: begin
				if (!ground)
					next_state = FALL;
				else if (dig)
					next_state = DIG_RIGHT;
				else if (bump_left || bump_right)
					next_state = WALK_LEFT;
			end
			FALL: begin
				if (ground) begin
					if (fall_timer >= 20)
						next_state = SPLATTER;
					else if (state == WALK_LEFT)
						next_state = WALK_LEFT;
					else if (state == WALK_RIGHT)
						next_state = WALK_RIGHT;
				end
			end
			DIG_LEFT: begin
				if (!ground)
					next_state = FALL;
			end
			DIG_RIGHT: begin
				if (!ground)
					next_state = FALL;
			end
			SPLATTER: begin
				// Stay in SPLATTER state
			end
			default: begin
				next_state = WALK_LEFT;
			end
		endcase
	end

endmodule

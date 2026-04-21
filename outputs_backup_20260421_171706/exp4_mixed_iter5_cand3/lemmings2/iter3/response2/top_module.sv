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

typedef enum {WALK_LEFT, WALK_RIGHT, FALL} state_t;

state_t state, next_state;

always_ff @(posedge clk or posedge areset) begin
	if (areset)
		state <= WALK_LEFT;
	else
		state <= next_state;
end

always_comb begin
	case (state)
		WALK_LEFT: begin
			if (ground == 0)
				next_state = FALL;
			else if (bump_left)
				next_state = WALK_RIGHT;
			else
				next_state = WALK_LEFT;
		end
		WALK_RIGHT: begin
			if (ground == 0)
				next_state = FALL;
			else if (bump_right)
				next_state = WALK_LEFT;
			else
				next_state = WALK_RIGHT;
		end
		FALL: begin
			if (ground == 1)
				next_state = (state == WALK_LEFT) ? WALK_LEFT : WALK_RIGHT;
			else
				next_state = FALL;
		end
	endcase
end

always_ff @(posedge clk or posedge areset) begin
	if (areset) begin
		walk_left <= 1;
		walk_right <= 0;
		aaah <= 0;
	end else begin
		case (state)
			WALK_LEFT: begin
				walk_left <= ground;
				walk_right <= 0;
				aaah <= 0;
			end
			WALK_RIGHT: begin
				walk_left <= 0;
				walk_right <= ground;
				aaah <= 0;
			end
			FALL: begin
				walk_left <= 0;
				walk_right <= 0;
				aaah <= 1;
			end
		endcase
	end
end

endmodule

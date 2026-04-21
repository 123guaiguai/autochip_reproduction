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

typedef enum logic [1:0] {STATE_WALK_LEFT, STATE_WALK_RIGHT, STATE_FALL} state_t;

state_t state, next_state;

always_ff @(posedge clk or posedge areset) begin
	if (areset)
		state <= STATE_WALK_LEFT;
	else
		state <= next_state;
end

always_comb begin
	unique case (state)
		STATE_WALK_LEFT: begin
			if (!ground)
				next_state = STATE_FALL;
			else if (bump_left)
				next_state = STATE_WALK_RIGHT;
			else
				next_state = STATE_WALK_LEFT;
		end
		STATE_WALK_RIGHT: begin
			if (!ground)
				next_state = STATE_FALL;
			else if (bump_right)
				next_state = STATE_WALK_LEFT;
			else
				next_state = STATE_WALK_RIGHT;
		end
		STATE_FALL: begin
			if (ground)
				next_state = (state == STATE_WALK_LEFT) ? STATE_WALK_LEFT : STATE_WALK_RIGHT;
			else
				next_state = STATE_FALL;
		end
		default:
			next_state = STATE_WALK_LEFT;
	endcase
end

always_ff @(posedge clk) begin
	walk_left <= (state == STATE_WALK_LEFT);
	walk_right <= (state == STATE_WALK_RIGHT);
	aaah <= (state == STATE_FALL);
end

endmodule

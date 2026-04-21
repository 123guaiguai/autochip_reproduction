module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	output wire walk_left,
	output wire walk_right,
	output wire aaah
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

assign walk_left  = (state == STATE_WALK_LEFT) ? 1'b1 : 1'b0;
assign walk_right = (state == STATE_WALK_RIGHT) ? 1'b1 : 1'b0;
assign aaah = (state == STATE_FALL) ? 1'b1 : 1'b0;

endmodule

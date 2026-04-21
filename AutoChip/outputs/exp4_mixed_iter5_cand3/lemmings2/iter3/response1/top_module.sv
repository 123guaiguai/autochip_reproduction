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

assign walk_left = (state == WALK_LEFT) & ground;
assign walk_right = (state == WALK_RIGHT) & ground;
assign aaah = (state == FALL);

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

assign walk_left = (state == WALK_LEFT) & ground;
assign walk_right = (state == WALK_RIGHT) & ground;
assign aaah = (state == FALL);

endmodule

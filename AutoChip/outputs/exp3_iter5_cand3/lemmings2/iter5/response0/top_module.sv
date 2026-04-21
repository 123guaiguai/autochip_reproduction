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

// Define states using numeric constants
parameter STATE_WALK_LEFT = 2'b00;
parameter STATE_WALK_RIGHT = 2'b01;
parameter STATE_FALL = 2'b10;

// reg to hold the current state
reg [1:0] state, next_state;
reg prev_walk_left, prev_walk_right;

// State transition logic
always_ff @(posedge clk or posedge areset) begin
	if (areset) begin
		state <= STATE_WALK_LEFT;
		walk_left <= 1;
		walk_right <= 0;
		aaah <= 0;
		prev_walk_left <= 1;
		prev_walk_right <= 0;
	end else begin
		state <= next_state;
		walk_left <= prev_walk_left;
		walk_right <= prev_walk_right;
		aaah <= (state == STATE_FALL);

		if (state == STATE_FALL && ground) begin
			walk_left <= prev_walk_left;
			walk_right <= prev_walk_right;
		end else if (next_state == STATE_WALK_LEFT) begin
			walk_left <= 1;
			walk_right <= 0;
			prev_walk_left <= 1;
			prev_walk_right <= 0;
		end else if (next_state == STATE_WALK_RIGHT) begin
			walk_left <= 0;
			walk_right <= 1;
			prev_walk_left <= 0;
			prev_walk_right <= 1;
		end
	end
end

always_comb begin
	next_state = state; // Default to current state

	case (state)
		STATE_WALK_LEFT: begin
			if (!ground)
				next_state = STATE_FALL;
			else if (bump_left)
				next_state = STATE_WALK_RIGHT;
		end
		STATE_WALK_RIGHT: begin
			if (!ground)
				next_state = STATE_FALL;
			else if (bump_right)
				next_state = STATE_WALK_LEFT;
		end
		STATE_FALL: begin
			if (ground)
				next_state = prev_walk_left ? STATE_WALK_LEFT : STATE_WALK_RIGHT;
		end
		default:
			next_state = STATE_WALK_LEFT;
	endcase
end

endmodule

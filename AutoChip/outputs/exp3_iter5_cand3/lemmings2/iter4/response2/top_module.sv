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

// Define states using numeric constants
parameter STATE_WALK_LEFT = 2'b00;
parameter STATE_WALK_RIGHT = 2'b01;
parameter STATE_FALL = 2'b10;

// reg to hold the current state and direction
reg [1:0] state, next_state;
reg prev_walk_left, next_walk_left;
reg prev_walk_right, next_walk_right;

// State transition logic
always_ff @(posedge clk or posedge areset) begin
	if (areset) begin
		state <= STATE_WALK_LEFT;
		prev_walk_left <= 1;
		prev_walk_right <= 0;
	end else begin
		state <= next_state;
		prev_walk_left <= next_walk_left;
		prev_walk_right <= next_walk_right;
	end
end

always_comb begin
	next_state = state; // Default to current state
	next_walk_left = prev_walk_left;
	next_walk_right = prev_walk_right;

	case (state)
		STATE_WALK_LEFT: begin
			if (!ground)
				next_state = STATE_FALL;
			else if (bump_left)
				next_state = STATE_WALK_RIGHT;
			else begin
				next_state = STATE_WALK_LEFT;
				next_walk_left = 1;
				next_walk_right = 0;
			end
		end
		STATE_WALK_RIGHT: begin
			if (!ground)
				next_state = STATE_FALL;
			else if (bump_right)
				next_state = STATE_WALK_LEFT;
			else begin
				next_state = STATE_WALK_RIGHT;
				next_walk_left = 0;
				next_walk_right = 1;
			end
		end
		STATE_FALL: begin
			if (ground) begin
				next_state = prev_walk_left ? STATE_WALK_LEFT : STATE_WALK_RIGHT;
				next_walk_left = prev_walk_left;
				next_walk_right = prev_walk_right;
			end else
				next_state = STATE_FALL;
		end
		default:
			next_state = STATE_WALK_LEFT;
			next_walk_left = 1;
			next_walk_right = 0;
	endcase
end

// Output assignments
assign walk_left = prev_walk_left & ground;
assign walk_right = prev_walk_right & ground;
assign aaah = (state == STATE_FALL);

endmodule

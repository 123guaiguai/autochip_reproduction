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

// State transition logic
always_ff @(posedge clk or posedge areset) begin
	if (areset)
		state <= STATE_WALK_LEFT;
	else
		state <= next_state;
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
				next_state = (state == STATE_WALK_LEFT) ? STATE_WALK_LEFT : STATE_WALK_RIGHT;
		end
		default:
			next_state = STATE_WALK_LEFT;
	endcase
end

// Output assignments
always_ff @(posedge clk) begin
	case (state)
		STATE_WALK_LEFT: begin
			walk_left  <= 1;
			walk_right <= 0;
			aaah <= 0;
		end
		STATE_WALK_RIGHT: begin
			walk_left  <= 0;
			walk_right <= 1;
			aaah <= 0;
		end
		STATE_FALL: begin
			walk_left  <= 0;
			walk_right <= 0;
			aaah <= 1;
		end
		default: begin
			walk_left  <= 1;
			walk_right <= 0;
			aaah <= 0;
		end
	endcase
end

endmodule

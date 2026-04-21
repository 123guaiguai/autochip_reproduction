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

// Define states
typedef enum reg [1:0] {LEFT = 2'b01, RIGHT = 2'b10, FALLING = 2'b00} state_t;
state_t state, next_state;

always @(posedge clk or posedge areset) begin
	if (areset) begin
		state <= LEFT;
		walk_left <= 1;
		walk_right <= 0;
	(aaah <= 0;
	end else begin
		state <= next_state;
		case (next_state)
			LEFT: begin
				walk_left <= 1;
				walk_right <= 0;
				aaah <= 0;
			end
			RIGHT: begin
				walk_left <= 0;
				walk_right <= 1;
				aaah <= 0;
			end
			FALLING: begin
				walk_left <= 0;
				walk_right <= 0;
				aaah <= 1;
			end
		endcase
	end
end

always @(*) begin
	next_state = state;
	case (state)
		LEFT: begin
			if (bump_left || bump_right) begin
				next_state = RIGHT;
			end else if (!ground) begin
				next_state = FALLING;
			end
		end
		RIGHT: begin
			if (bump_left || bump_right) begin
				next_state = LEFT;
			end else if (!ground) begin
				next_state = FALLING;
			end
		end
		FALLING: begin
			if (ground) begin
				next_state = (walk_left) ? LEFT : RIGHT;
			end
		end
	endcase
end

endmodule

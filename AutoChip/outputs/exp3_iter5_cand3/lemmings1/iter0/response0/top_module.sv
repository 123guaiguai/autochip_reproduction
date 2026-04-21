module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	output reg walk_left,
	output reg walk_right
);

reg [1:0] state, next_state;

// Define the states
parameter WALK_LEFT = 2'b01;
parameter WALK_RIGHT = 2'b10;

always @(posedge clk or posedge areset) begin
	if (areset)
		state <= WALK_LEFT;
	else
		state <= next_state;
end

always @(*) begin
	// Default outputs
	walk_left = 1'b0;
	walk_right = 1'b0;

	// State transition logic
	case (state)
		WALK_LEFT: begin
			if (bump_left || (bump_left && bump_right))
				next_state = WALK_RIGHT;
			else
				next_state = WALK_LEFT;
			walk_left = 1'b1;
		end
		WALK_RIGHT: begin
			if (bump_right || (bump_left && bump_right))
				next_state = WALK_LEFT;
			else
				next_state = WALK_RIGHT;
			walk_right = 1'b1;
		end
		default: begin
			next_state = WALK_LEFT;
			walk_left = 1'b1;
		end
	endcase
end

endmodule

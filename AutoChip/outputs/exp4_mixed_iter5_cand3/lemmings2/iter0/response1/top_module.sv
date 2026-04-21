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
	
	// Define states for the finite state machine
	typedef enum logic [1:0] {
		WALK_LEFT = 2'b00,
		WALK_RIGHT = 2'b01,
		FALLING = 2'b10
	} state_t;
	
	state_t state, next_state;
	
	// State register
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= WALK_LEFT;
		else
			state <= next_state;
	end
	
	// Next state logic
	always_comb begin
		case (state)
			WALK_LEFT: begin
				if (!ground)
					next_state = FALLING;
				else if (bump_left)
					next_state = WALK_RIGHT;
				else
					next_state = state;
			end
			
			WALK_RIGHT: begin
				if (!ground)
					next_state = FALLING;
				else if (bump_right)
					next_state = WALK_LEFT;
				else
					next_state = state;
			end
			
			FALLING: begin
				if (ground)
					next_state = walk_left ? WALK_LEFT : WALK_RIGHT; // Resume walking in the last direction before falling
				else
					next_state = state;
			end
			
			default: next_state = WALK_LEFT; // Default case for safety, should not occur
		endcase
	end
	
	// Output logic (Moore outputs based on current state)
	assign walk_left = (state == WALK_LEFT) && ground;
	assign walk_right = (state == WALK_RIGHT) && ground;
	assign aaah = (state == FALLING);
	
endmodule

module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	output reg walk_left,
	output reg walk_right
);
	
	// State definitions
	typedef enum reg { LEFT, RIGHT } state_t;
	state_t state, next_state;
	
	// State register
	always @(posedge clk or posedge areset) begin
		if (areset)
			state <= LEFT;
		else
			state <= next_state;
	end
	
	// Next state and output logic
	always @(*) begin
		next_state = state;
		walk_left = 0;
		walk_right = 0;
		
		case (state)
			LEFT: begin
				if (bump_left)
					next_state = RIGHT;
				else
					next_state = LEFT;
					
				walk_left = 1;
			end
			
			RIGHT: begin
				if (bump_right)
					next_state = LEFT;
				else
					next_state = RIGHT;
					
				walk_right = 1;
			end
			
			default: begin
				next_state = LEFT;
				walk_left = 1;
				walk_right = 0;
			end
		endcase
	end
	
endmodule

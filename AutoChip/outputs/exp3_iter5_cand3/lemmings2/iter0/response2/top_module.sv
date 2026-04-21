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
	
	// Define states for the state machine
	typedef enum reg [1:0] {
		STATE_WALK_LEFT = 2'b01,
		STATE_WALK_RIGHT = 2'b10,
		STATE_FALLING = 2'b00
	} state_t;
	
	state_t state, next_state;
	
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= STATE_WALK_LEFT;  // Reset to walking left
			walk_left <= 1;
			walk_right <= 0;
			aaah <= 0;
		end else begin
			state <= next_state;
			
			case (next_state)
				STATE_WALK_LEFT: begin
					walk_left <= 1;
					walk_right <= 0;
					aaah <= 0;
				end
				
				STATE_WALK_RIGHT: begin
					walk_left <= 0;
					walk_right <= 1;
					aaah <= 0;
				end
				
				STATE_FALLING: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 1;
				end
				
				default: begin
					walk_left <= 1;
					walk_right <= 0;
					aaah <= 0;
				end
			endcase
		end
	end
	
	always @(*) begin
		next_state = state;
		
		case (state)
			STATE_WALK_LEFT: begin
				if (!ground)
					next_state = STATE_FALLING;
				else if (bump_left)
					next_state = STATE_WALK_RIGHT;
			end
			
			STATE_WALK_RIGHT: begin
				if (!ground)
					next_state = STATE_FALLING;
				else if (bump_right)
					next_state = STATE_WALK_LEFT;
			end
			
			STATE_FALLING: begin
				if (ground)
					next_state = (walk_left) ? STATE_WALK_LEFT : STATE_WALK_RIGHT;
			end
			
			default: begin
				next_state = STATE_WALK_LEFT;
			end
		endcase
	end

endmodule

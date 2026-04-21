module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err);
	
	// Define states
	typedef enum reg [2:0] {IDLE, ONE, TWO, THREE, FOUR, FIVE, SIX, SEVEN} state_t;
	state_t current_state, next_state;
	
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			current_state <= IDLE;
			disc <= 0;
			flag <= 0;
			err <= 0;
		end else begin
			current_state <= next_state;
			disc <= 0;
			flag <= 0;
			err <= 0;
			
			// Determine outputs based on current state
			case (current_state)
				SIX: begin
					if (in == 0) begin
						disc <= 1;
					end else if (in == 1) begin
						next_state = SEVEN;
						err <= 1;
					end
				end
				
				SEVEN: begin
					err <= 1;
				end
				
				DEFAULT: begin
					if (in == 0) begin
						if (current_state == FIVE) begin
							flag <= 1;
						end
					end else begin
						// State transition on '1'
						if (current_state == FIVE) begin
							next_state = SIX;
						end else if (current_state == SIX) begin
							next_state = SEVEN;
							err <= 1;
						end else if (current_state == SEVEN) begin
							err <= 1;
						end else begin
							next_state = state_t'(current_state + 1'b1);
						end
					end
				end
			endcase
			
			// Transition to IDLE if input is 0, except in SIX and SEVEN states
			if ((in == 0) && (current_state != SIX) && (current_state != SEVEN)) begin
				next_state = IDLE;
			end
		end
	end
	
endmodule

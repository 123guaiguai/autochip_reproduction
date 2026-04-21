module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	input dig,
	output reg walk_left,
	output reg walk_right,
	output reg aaah,
	output reg digging
);

	// Define state encoding
	typedef enum reg [2:0] {
		WALK_LEFT = 3'b001,
		WALK_RIGHT = 3'b010,
		FALL = 3'b100,
		SPLATTER = 3'b110
	} state_t;

	state_t current_state, next_state;
	reg [4:0] fall_counter;
	reg prev_walk_left, prev_walk_right;

	// State transition logic
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			current_state <= WALK_LEFT;
			fall_counter <= 5'b00000;
			prev_walk_left <= 1'b1;
			prev_walk_right <= 1'b0;
		end else if (current_state == SPLATTER) begin
			current_state <= SPLATTER;
		end else begin
			current_state <= next_state;
			if (next_state == FALL)
				fall_counter <= fall_counter + 1;
			else if (current_state != FALL)
				fall_counter <= 5'b00000;
			
			if (current_state == WALK_LEFT || current_state == DIG_LEFT)
				prev_walk_left <= 1'b1;
			else
				prev_walk_left <= 1'b0;
			
			if (current_state == WALK_RIGHT || current_state == DIG_RIGHT)
				prev_walk_right <= 1'b1;
			else
				prev_walk_right <= 1'b0;
		end
	end

	// Next state logic and output logic
	always @(*) begin
		next_state = current_state;
		walk_left = 1'b0;
		walk_right = 1'b0;
		aaah = 1'b0;
		digging = 1'b0;

		case (current_state)
			WALK_LEFT: begin
				if (!ground) begin
					next_state = FALL;
				end else if (dig) begin
					next_state = next_state; // remain in WALK_LEFT until ground disappears
				end else if (bump_left || bump_right) begin
					next_state = WALK_RIGHT;
				end else begin
					walk_left = 1'b1;
				end
			end
			WALK_RIGHT: begin
				if (!ground) begin
					next_state = FALL;
				end else if (dig) begin
					next_state = next_state; // remain in WALK_RIGHT until ground disappears
				end else if (bump_left || bump_right) begin
					next_state = WALK_LEFT;
				end else begin
					walk_right = 1'b1;
				end
			end
			FALL: begin
				if (fall_counter >= 5'd20 && ground) begin
					next_state = SPLATTER;
				end else if (ground) begin
					if (prev_walk_left)
						next_state = WALK_LEFT;
					else if (prev_walk_right)
						next_state = WALK_RIGHT;
				end else begin
					aaah = 1'b1;
				end
			end
			SPLATTER: begin
				walk_left = 1'b0;
				walk_right = 1'b0;
				aaah = 1'b0;
				digging = 1'b0;
			end
		endcase
		
		// Handle dig state transitions during ground existence
		if (current_state == WALK_LEFT && dig && ground) begin
			next_state = WALK_LEFT; // stay in WALK_LEFT until ground disappears, then start digging
		end else if (current_state == WALK_RIGHT && dig && ground) begin
			next_state = WALK_RIGHT; // stay in WALK_RIGHT until ground disappears, then start digging
		end
		
		// Start digging states
		if (current_state == WALK_LEFT && !ground) begin
			next_state = FALL;
		end else if (current_state == WALK_RIGHT && !ground) begin
			next_state = FALL;
		end else if (current_state == WALK_LEFT && dig && ground) begin
			next_state = WALK_LEFT; // remain in WALK_LEFT while ground exists, then start digging
		end else if (current_state == WALK_RIGHT && dig && ground) begin
			next_state = WALK_RIGHT; // remain in WALK_RIGHT while ground exists, then start digging
		end
		
		// Set digging signals
		if ((current_state == WALK_LEFT || next_state == WALK_LEFT) && dig && ground) begin
			next_state = WALK_LEFT; // stay in WALK_LEFT until ground disappears, then start digging
			digging = 1'b1;
		end else if ((current_state == WALK_RIGHT || next_state == WALK_RIGHT) && dig && ground) begin
			next_state = WALK_RIGHT; // stay in WALK_RIGHT until ground disappears, then start digging
			digging = 1'b1;
		end
		
		if (current_state == WALK_LEFT && !ground) begin
			next_state = FALL;
		end else if (current_state == WALK_RIGHT && !ground) begin
			next_state = FALL;
		end
		
		// Fall and dig logic correction
		if (current_state == WALK_LEFT && dig && ground) begin
			next_state = WALK_LEFT; // stay in WALK_LEFT until ground disappears, then start digging
		end else if (current_state == WALK_RIGHT && dig && ground) begin
			next_state = WALK_RIGHT; // stay in WALK_RIGHT until ground disappears, then start digging
		end
		
		if (current_state == FALL) begin
			if (!ground) begin
				aaah = 1'b1;
			end else begin
				if (prev_walk_left)
					next_state = WALK_LEFT;
				else if (prev_walk_right)
					next_state = WALK_RIGHT;
				if (fall_counter >= 5'd20)
					next_state = SPLATTER;
			end
		end
		
		// Final digging check
		if (current_state == WALK_LEFT && dig && ground) begin
			digging = 1'b1;
			next_state = WALK_LEFT;
		end else if (current_state == WALK_RIGHT && dig && ground) begin
			digging = 1'b1;
			next_state = WALK_RIGHT;
		end
		
		// Final state logic for walking and digging
		if (current_state == WALK_LEFT && ground && !dig) begin
			walk_left = 1'b1;
		end else if (current_state == WALK_RIGHT && ground && !dig) begin
			walk_right = 1'b1;
		end
		
		// Ensure digging doesn't occur while falling
		if (current_state == FALL) begin
			digging = 1'b0;
		end
	end

endmodule

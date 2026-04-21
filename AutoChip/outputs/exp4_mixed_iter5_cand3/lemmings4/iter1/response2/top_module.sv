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

	// Define states
	parameter STOPPED = 3'b000; // splattered
	parameter WALK_LEFT = 3'b001;
	parameter WALK_RIGHT = 3'b010;
	parameter FALLING = 3'b100;
	parameter DIGGING = 3'b101;

	reg [2:0] state;
	reg [2:0] next_state;
	reg [5:0] fall_counter;

	// State and counter update logic
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= WALK_LEFT;
			walk_left <= 1;
			walk_right <= 0;
			aaah <= 0;
			digging <= 0;
			fall_counter <= 0;
		end else begin
			state <= next_state;
			if (next_state == FALLING)
				fall_counter <= fall_counter + 1;
			else if (next_state != FALLING)
				fall_counter <= 0;

			// Update outputs
			case (next_state)
				WALK_LEFT: begin
					walk_left <= 1;
					walk_right <= 0;
					aaah <= 0;
					digging <= 0;
				end
				WALK_RIGHT: begin
					walk_left <= 0;
					walk_right <= 1;
					aaah <= 0;
					digging <= 0;
				end
				FALLING: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 1;
					digging <= 0;
				end
				DIGGING: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 1;
				end
				STOPPED: begin
					walk_left <= 0;
					walk_right <= 0;
					aaah <= 0;
					digging <= 0;
				end
			endcase
		end
	end

	// Next state logic
	always @(*) begin
		next_state = state;
		case (state)
			WALK_LEFT: begin
				if (!ground)
					next_state = FALLING;
				else if (dig)
					next_state = DIGGING;
				else if (bump_left || (bump_left && bump_right))
					next_state = WALK_RIGHT;
			end
			WALK_RIGHT: begin
				if (!ground)
					next_state = FALLING;
				else if (dig)
					next_state = DIGGING;
				else if (bump_right || (bump_left && bump_right))
					next_state = WALK_LEFT;
			end
			FALLING: begin
				if (fall_counter > 20 && ground) // splatter condition
					next_state = STOPPED;
				else if (ground)
					next_state = (state == WALK_LEFT) ? WALK_LEFT : WALK_RIGHT;
			end
			DIGGING: begin
				if (!ground)
					next_state = FALLING;
				// Continue digging if ground is still present
			end
			STOPPED: begin // once stopped, remain stopped
			end
		endcase
	end

endmodule

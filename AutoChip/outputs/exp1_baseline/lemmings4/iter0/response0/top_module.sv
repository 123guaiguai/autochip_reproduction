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
	typedef enum reg [4:0] {
		WALK_LEFT = 5'b00001,
		WALK_RIGHT = 5'b00010,
		FALL = 5'b00100,
		DIG_LEFT = 5'b01000,
		DIG_RIGHT = 5'b10000,
		SPLATTER = 5'b11111
	} state_t;

	state_t current_state, next_state;
	reg [4:0] fall_counter;

	// State transition logic
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			current_state <= WALK_LEFT;
			fall_counter <= 5'b00000;
		end else if (current_state == SPLATTER) begin
			current_state <= SPLATTER;
		end else begin
			current_state <= next_state;
			if (next_state == FALL)
				fall_counter <= fall_counter + 1;
			else if (current_state != FALL)
				fall_counter <= 5'b00000;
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
					next_state = DIG_LEFT;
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
					next_state = DIG_RIGHT;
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
					if (walk_left)
						next_state = WALK_LEFT;
					else if (walk_right)
						next_state = WALK_RIGHT;
				end else begin
					aaah = 1'b1;
				end
			end
			DIG_LEFT: begin
				if (!ground) begin
					next_state = FALL;
				end else begin
					walk_left = 1'b1;
					digging = 1'b1;
				end
			end
			DIG_RIGHT: begin
				if (!ground) begin
					next_state = FALL;
				end else begin
					walk_right = 1'b1;
					digging = 1'b1;
				end
			end
			SPLATTER: begin
				walk_left = 1'b0;
				walk_right = 1'b0;
				aaah = 1'b0;
				digging = 1'b0;
			end
		endcase
	end

endmodule

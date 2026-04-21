module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	input dig,
	output walk_left,
	output walk_right,
	output aaah,
	output digging
);

	// Define states
	typedef enum reg [3:0] {
		IDLE_LEFT,
		IDLE_RIGHT,
		FALLING,
		DIGGING_LEFT,
		DIGGING_RIGHT,
		SPLATTERED
	} state_t;

	state_t current_state, next_state;
	reg [4:0] fall_counter; // Counter for fall duration

	// State register
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			current_state <= IDLE_LEFT;
			fall_counter <= 5'b0;
		end else begin
			current_state <= next_state;
			if (current_state == FALLING)
				fall_counter <= fall_counter + 1;
			else
				fall_counter <= 5'b0;
		end
	end

	// Next state and output logic
	always_comb begin
		next_state = current_state;
		walk_left = 0;
		walk_right = 0;
		aaah = 0;
		digging = 0;

		case (current_state)
			IDLE_LEFT: begin
				if (!ground) begin
					next_state = FALLING;
					aaah = 1;
				end else if (bump_left) begin
					next_state = IDLE_RIGHT;
					walk_right = 1;
				end else if (dig) begin
					next_state = DIGGING_LEFT;
					digging = 1;
				end else begin
					walk_left = 1;
				end
			end

			IDLE_RIGHT: begin
				if (!ground) begin
					next_state = FALLING;
					aaah = 1;
				end else if (bump_right) begin
					next_state = IDLE_LEFT;
					walk_left = 1;
				end else if (dig) begin
					next_state = DIGGING_RIGHT;
					digging = 1;
				end else begin
					walk_right = 1;
				end
			end

			FALLING: begin
				if (!ground) begin
					if (fall_counter >= 20)
						next_state = SPLATTERED;
					else
						aaah = 1;
				end else begin
					if (walk_left)
						next_state = IDLE_LEFT;
					else
						next_state = IDLE_RIGHT;
				end
			end

			DIGGING_LEFT: begin
				if (!ground) begin
					next_state = FALLING;
					aaah = 1;
				end else begin
					digging = 1;
					walk_left = 1;
				end
			end

			DIGGING_RIGHT: begin
				if (!ground) begin
					next_state = FALLING;
					aaah = 1;
				end else begin
					digging = 1;
					walk_right = 1;
				end
			end

			SPLATTERED: begin
				walk_left = 0;
				walk_right = 0;
				aaah = 0;
				digging = 0;
			end
		endcase
	end

endmodule

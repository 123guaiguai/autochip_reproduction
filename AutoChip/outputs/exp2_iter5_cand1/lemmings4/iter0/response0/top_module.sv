module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	input dig,
	output wire walk_left,
	output wire walk_right,
	output wire aaah,
	output wire digging
);

	// Define states for the FSM
	typedef enum logic [3:0] {
		IDLE,
		WALK_LEFT,
		WALK_RIGHT,
		FALL,
		DIG,
		SPLATTER
	} state_type;

	state_type state, next_state;
	logic [5:0] fall_counter;

	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= WALK_LEFT;
			fall_counter <= 0;
		end else begin
			state <= next_state;
			if (state == FALL) begin
				if (fall_counter == 20) begin
					fall_counter <= 0;
				end else begin
					fall_counter <= fall_counter + 1;
				end
			end else if (state == WALK_LEFT || state == WALK_RIGHT) begin
				fall_counter <= 0;
			end
		end
	end

	always_comb begin
		next_state = state;

		case (state)
			IDLE: begin
				if (ground) begin
					next_state = WALK_LEFT;
				end else begin
					next_state = FALL;
				end
			end

			WALK_LEFT: begin
				if (!ground) begin
					next_state = FALL;
				end else if (bump_left || (bump_left && bump_right)) begin
					next_state = WALK_RIGHT;
				end else if (dig) begin
					next_state = DIG;
				end
			end

			WALK_RIGHT: begin
				if (!ground) begin
					next_state = FALL;
				end else if (bump_right || (bump_left && bump_right)) begin
					next_state = WALK_LEFT;
				end else if (dig) begin
					next_state = DIG;
				end
			end

			FALL: begin
				if (ground) begin
					if (fall_counter > 20) begin
						next_state = SPLATTER;
					end else begin
						if (state == WALK_LEFT) begin
							next_state = WALK_LEFT;
						end else begin
							next_state = WALK_RIGHT;
						end
					end
				end
			end

			DIG: begin
				if (!ground) begin
					next_state = FALL;
				end
			end

			SPLATTER: begin
				next_state = SPLATTER;
			end

			default: begin
				next_state = IDLE;
			end
		endcase
	end

	// Output logic
	assign walk_left = (state == WALK_LEFT);
	assign walk_right = (state == WALK_RIGHT);
	assign aaah = (state == FALL);
	assign digging = (state == DIG);

endmodule

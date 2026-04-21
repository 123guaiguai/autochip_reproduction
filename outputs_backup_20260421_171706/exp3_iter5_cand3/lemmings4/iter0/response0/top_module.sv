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

typedef enum reg [2:0] {
	IDLE, WALK_L, WALK_R, FALL, DIG_L, DIG_R, SPLATTER
} state_t;

state_t state, next_state;
reg [4:0] fall_counter;

always @(posedge clk or posedge areset) begin
	if (areset) begin
		state <= IDLE;
		fall_counter <= 0;
		walk_left <= 1;
		walk_right <= 0;
		aaah <= 0;
		digging <= 0;
	end else begin
		state <= next_state;
		fall_counter <= (next_state == FALL) ? (fall_counter + 1) : 0;
		walk_left <= (next_state == WALK_L) ? 1 : 0;
		walk_right <= (next_state == WALK_R) ? 1 : 0;
		aaah <= (next_state == FALL) ? 1 : 0;
		digging <= (next_state == DIG_L || next_state == DIG_R) ? 1 : 0;
	end
end

always @(*) begin
	case (state)
		IDLE: begin
			if (ground)
				next_state = WALK_L;
			else
				next_state = IDLE;
		end
		WALK_L: begin
			if (!ground)
				next_state = FALL;
			else if (bump_left)
				next_state = WALK_R;
			else if (bump_right)
				next_state = WALK_L;
			else if (dig)
				next_state = DIG_L;
			else
				next_state = WALK_L;
		end
		WALK_R: begin
			if (!ground)
				next_state = FALL;
			else if (bump_left)
				next_state = WALK_R;
			else if (bump_right)
				next_state = WALK_L;
			else if (dig)
				next_state = DIG_R;
			else
				next_state = WALK_R;
		end
		FALL: begin
			if (!ground) begin
				if (fall_counter >= 20)
					next_state = SPLATTER;
				else
					next_state = FALL;
			end else begin
				if (state == WALK_L)
					next_state = WALK_L;
				else if (state == WALK_R)
					next_state = WALK_R;
				else if (state == DIG_L)
					next_state = DIG_L;
				else if (state == DIG_R)
					next_state = DIG_R;
				else
					next_state = IDLE;
			end
		end
		DIG_L: begin
			if (!ground)
				next_state = FALL;
			else
				next_state = DIG_L;
		end
		DIG_R: begin
			if (!ground)
				next_state = FALL;
			else
				next_state = DIG_R;
		end
		SPLATTER: begin
			next_state = SPLATTER;
		end
		default: begin
			next_state = IDLE;
		end
	endcase
end

endmodule

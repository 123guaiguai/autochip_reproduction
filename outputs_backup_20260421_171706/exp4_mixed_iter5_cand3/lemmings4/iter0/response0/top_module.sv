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

typedef enum reg [3:0] {
	IDLE,
	WALK_LEFT,
	WALK_RIGHT,
	FALL,
	DIG_LEFT,
	DIG_RIGHT,
	SPLATTER
} state_t;

state_t state, next_state;
reg [4:0] fall_timer;

always @(posedge clk or posedge areset) begin
	if (areset) begin
		state <= IDLE;
		walk_left <= 1;
		walk_right <= 0;
		aaah <= 0;
		digging <= 0;
		fall_timer <= 0;
	end else begin
		state <= next_state;
		fall_timer <= (state == FALL && next_state == FALL) ? fall_timer + 1 : 0;
	end
end

always @(*) begin
	case (state)
		IDLE: begin
			next_state = (areset) ? IDLE : WALK_LEFT; // Reset handles this but just to be clear
			walk_left = 1;
			walk_right = 0;
			aaah = 0;
			digging = 0;
		end
		WALK_LEFT: begin
			walk_left = 1;
			walk_right = 0;
			aaah = 0;
			digging = 0;
			if (!ground) begin
				next_state = FALL;
			end else if (dig) begin
				next_state = DIG_LEFT;
			end else if (bump_left) begin
				next_state = WALK_RIGHT;
			end else begin
				next_state = WALK_LEFT;
			end
		end
		WALK_RIGHT: begin
			walk_left = 0;
			walk_right = 1;
			aaah = 0;
			digging = 0;
			if (!ground) begin
				next_state = FALL;
			end else if (dig) begin
				next_state = DIG_RIGHT;
			end else if (bump_right) begin
				next_state = WALK_LEFT;
			end else begin
				next_state = WALK_RIGHT;
			end
		end
		FALL: begin
			walk_left = 0;
			walk_right = 0;
			aaah = 1;
			digging = 0;
			if (fall_timer > 20 && ground) begin
				next_state = SPLATTER;
			end else if (ground) begin
				next_state = (state == WALK_LEFT) ? WALK_LEFT : WALK_RIGHT;
			end else begin
				next_state = FALL;
			end
		end
		DIG_LEFT: begin
			walk_left = 1;
			walk_right = 0;
			aaah = 0;
			digging = 1;
			if (!ground) begin
				next_state = FALL;
			end else begin
				next_state = DIG_LEFT;
			end
		end
		DIG_RIGHT: begin
			walk_left = 0;
			walk_right = 1;
			aaah = 0;
			digging = 1;
			if (!ground) begin
				next_state = FALL;
			end else begin
				next_state = DIG_RIGHT;
			end
		end
		SPLATTER: begin
			walk_left = 0;
			walk_right = 0;
			aaah = 0;
			digging = 0;
			next_state = SPLATTER;
		end
		default: begin
			next_state = SPLATTER;
			walk_left = 0;
			walk_right = 0;
			aaah = 0;
			digging = 0;
		end
	endcase
end

endmodule

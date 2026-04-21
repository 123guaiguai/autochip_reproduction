module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	output reg walk_left,
	output reg walk_right
);

typedef enum reg {LEFT, RIGHT} state_t;

state_t state, next_state;

always @(posedge clk or posedge areset) begin
	if (areset) begin
		state <= LEFT;
	end else begin
		state <= next_state;
	end
end

always @(*) begin
	case (state)
		LEFT: begin
			if (bump_left || (bump_left && bump_right)) begin
				next_state = RIGHT;
			end else begin
				next_state = LEFT;
			end
		end
		RIGHT: begin
			if (bump_right || (bump_left && bump_right)) begin
				next_state = LEFT;
			end else begin
				next_state = RIGHT;
			end
		end
		default: begin
			next_state = LEFT;
		end
	endcase
end

always @(*) begin
	case (state)
		LEFT: begin
			walk_left = 1;
			walk_right = 0;
		end
		RIGHT: begin
			walk_left = 0;
			walk_right = 1;
		end
		default: begin
			walk_left = 1;
			walk_right = 0;
		end
	endcase
end

endmodule

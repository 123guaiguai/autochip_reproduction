module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	output reg walk_left,
	output reg walk_right
);
	// Define states
	typedef enum reg {LEFT, RIGHT} state_t;
	state_t current_state, next_state;

	// State register
	always @(posedge clk or posedge areset) begin
		if (areset)
			current_state <= LEFT;
		else
			current_state <= next_state;
	end

	// Next state logic and output logic
	always @(*) begin
		case (current_state)
			LEFT: begin
				if (bump_left || (bump_left && bump_right))
					next_state = RIGHT;
				else
					next_state = LEFT;
			end
			RIGHT: begin
				if (bump_right || (bump_left && bump_right))
					next_state = LEFT;
				else
					next_state = RIGHT;
			end
		endcase
	end

	// Output logic
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			walk_left <= 1;
			walk_right <= 0;
		end else begin
			case (current_state)
				LEFT: begin
					walk_left <= 1;
					walk_right <= 0;
				end
				RIGHT: begin
					walk_left <= 0;
					walk_right <= 1;
				end
			endcase
		end
	end
endmodule

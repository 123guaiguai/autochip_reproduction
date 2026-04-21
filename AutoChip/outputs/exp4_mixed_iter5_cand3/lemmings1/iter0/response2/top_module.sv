module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	output reg walk_left,
	output reg walk_right
);
	
	// State encoding: 0 = walk_left, 1 = walk_right
	reg state;

	always @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= 0; // Reset to walk_left
			walk_left <= 1;
			walk_right <= 0;
		end else begin
			case (state)
				0: begin // walk_left
					if (bump_left | bump_right) begin
						state <= 1; // Change to walk_right
						walk_left <= 0;
						walk_right <= 1;
					end else begin
						state <= 0; // Stay in walk_left
						walk_left <= 1;
						walk_right <= 0;
					end
				end
				1: begin // walk_right
					if (bump_left | bump_right) begin
						state <= 0; // Change to walk_left
						walk_left <= 1;
						walk_right <= 0;
					end else begin
						state <= 1; // Stay in walk_right
						walk_left <= 0;
						walk_right <= 1;
					end
				end
				default: begin // Default case for safety
					state <= 0;
					walk_left <= 1;
					walk_right <= 0;
				end
			endcase
		end
	end
endmodule

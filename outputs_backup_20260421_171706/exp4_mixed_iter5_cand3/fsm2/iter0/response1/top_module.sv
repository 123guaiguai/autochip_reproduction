module top_module (
	input clk,
	input j,
	input k,
	input areset,
	output reg out
);

	typedef enum reg { OFF, ON } state_t;
	state_t state, next_state;

	always @(posedge clk or posedge areset) begin
		if (areset)
			state <= OFF;
		else
			state <= next_state;
	end

	always @(state or j or k) begin
		case (state)
			OFF: begin
				if (j)
					next_state = ON;
				else
					next_state = OFF;
				out = 0;
			end
			ON: begin
				if (k)
					next_state = OFF;
				else
					next_state = ON;
				out = 1;
			end
			default: begin
				next_state = OFF;
				out = 0;
			end
		endcase
	end

endmodule

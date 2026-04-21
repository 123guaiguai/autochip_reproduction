module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

reg state, next_state;

// Define states
parameter A = 1'b0;
parameter B = 1'b1;

always_ff @(posedge clk or posedge areset) begin
	if (areset)
		state <= B;
	else
		state <= next_state;
end

always_comb begin
	case (state)
		A: begin
			if (in == 0)
				next_state = B;
			else
				next_state = A;
		end
		B: begin
			if (in == 0)
				next_state = A;
			else
				next_state = B;
		end
		default: next_state = B;
	endcase
end

// Output logic
assign out = state;

endmodule

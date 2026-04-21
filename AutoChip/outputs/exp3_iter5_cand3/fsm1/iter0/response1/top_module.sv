module top_module (
	input clk,
	input in,
	input areset,
	output out
);

	// Define the states
	typedef enum logic [1:0] {STATE_A, STATE_B} state_t;
	state_t state, next_state;

	// State register
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= STATE_B;
		else
			state <= next_state;
	end

	// Next state logic
	always_comb begin
		case (state)
			STATE_A: next_state = in ? STATE_A : STATE_B;
			STATE_B: next_state = in ? STATE_B : STATE_A;
			default: next_state = STATE_B;
		endcase
	end

	// Output logic
	assign out = (state == STATE_A);

endmodule

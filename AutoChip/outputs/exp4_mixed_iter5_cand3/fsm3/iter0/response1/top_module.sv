module top_module (
	input clk,
	input in,
	input areset,
	output out
);
	// Define states
	typedef enum reg [1:0] {A, B, C, D} state_t;
	state_t state, next_state;

	// State register
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= A;
		else
			state <= next_state;
	end

	// Next state and output logic
	always_comb begin
		next_state = state; // default assignment
		out = 0; // default output

		case (state)
			A: begin
				if (in == 1'b0)
					next_state = A;
				else
					next_state = B;
				out = 0;
			end
			B: begin
				if (in == 1'b0)
					next_state = C;
				else
					next_state = B;
				out = 0;
			end
			C: begin
				if (in == 1'b0)
					next_state = A;
				else
					next_state = D;
				out = 0;
			end
			D: begin
				if (in == 1'b0)
					next_state = C;
				else
					next_state = B;
				out = 1;
			end
		endcase
	end

endmodule

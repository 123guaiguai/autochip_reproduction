module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

	// Define the states
	typedef enum reg {B, A} state_t;
	state_t state, next_state;

	// State register with asynchronous reset
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			state <= B;
		else
			state <= next_state;
	end

	// Next state logic
	always_comb begin
		case (state)
			B: begin
				if (in == 0)
					next_state = A;
				else
					next_state = B;
			end
			A: begin
				if (in == 0)
					next_state = B;
				else
					next_state = A;
			end
			default: next_state = B;
		endcase
	end

	// Output logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			out <= 0; // Set output to 0 on reset
		else begin
			out <= (state == A); // Output 1 if state is A, else 0
		end
	end

endmodule

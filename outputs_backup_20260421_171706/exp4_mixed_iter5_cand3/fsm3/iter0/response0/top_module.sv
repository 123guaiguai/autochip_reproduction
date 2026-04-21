module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

	// Define the states
	typedef enum reg [1:0] {A, B, C, D} state_t;
	
	// Declare the current and next state variables
	state_t state, next_state;

	// State transition logic
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			state <= A;
			out <= 0;
		end else begin
			state <= next_state;
			case (state)
				A: begin
					if (in == 0) begin
						next_state = A;
					end else begin
						next_state = B;
					end
					out = 0;
				end
				B: begin
					if (in == 0) begin
						next_state = C;
					end else begin
						next_state = B;
					end
					out = 0;
				end
				C: begin
					if (in == 0) begin
						next_state = A;
					end else begin
						next_state = D;
					end
					out = 0;
				end
				D: begin
					if (in == 0) begin
						next_state = C;
					end else begin
						next_state = B;
					end
					out = 1;
				end
				default: begin
					next_state = A;
					out = 0;
				end
			endcase
		end
	end

endmodule

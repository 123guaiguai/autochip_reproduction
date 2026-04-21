module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err
);

	// Define states
	typedef enum reg [2:0] {S0, S1, S2, S3, S4, S5, S6} state_t;
	state_t currentState, nextState;

	// State flip-flops
	always @(posedge clk or posedge reset) begin
		if (reset)
			currentState <= S0;
		else
			currentState <= nextState;
	end

	// Next state logic
	always @(*) begin
		case (currentState)
			S0: begin
				if (in == 1)
					nextState = S1;
				else
					nextState = S0;
			end
			S1: begin
				if (in == 1)
					nextState = S2;
				else
					nextState = S0;
			end
			S2: begin
				if (in == 1)
					nextState = S3;
				else
					nextState = S0;
			end
			S3: begin
				if (in == 1)
					nextState = S4;
				else
					nextState = S0;
			end
			S4: begin
				if (in == 1)
					nextState = S5;
				else
					nextState = S0;
			end
			S5: begin
				if (in == 0)
					nextState = S0; // 0111110 detected, signal disc and flag
				else if (in == 1)
					nextState = S6; // Start of error
			end
			S6: begin
				if (in == 0)
					nextState = S0; // Reset after 01111110
				else if (in == 1)
					nextState = S6; // Continue in error state after 01111111...
			end
			default: nextState = S0;
		endcase
	end

	// Output logic
	always @(posedge clk) begin
		if (reset) begin
			disc <= 0;
			flag <= 0;
			err <= 0;
		} else begin
			disc <= 0; // Default to 0
			flag <= 0; // Default to 0
			err <= 0;  // Default to 0

			case (currentState)
				S5: begin
					if (in == 0) begin
						disc <= 1; // Signal disc for 0111110
						flag <= 1; // Signal flag for 01111110
					end
				end
				S6: begin
					err <= 1; // Signal err for 01111111...
				end
			endcase
		end
	end

endmodule

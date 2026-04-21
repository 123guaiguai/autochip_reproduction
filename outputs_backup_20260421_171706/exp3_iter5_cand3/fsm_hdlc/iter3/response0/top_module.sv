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
		if (reset) begin
			currentState <= S0;
			disc <= 0;
			flag <= 0;
			err <= 0;
		end else begin
			currentState <= nextState;
			disc <= 0;
			flag <= 0;
			err <= 0;
		end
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
				if (in == 0) begin
					nextState = S0; // 0111110 detected
					disc = 1; // Signal disc for 0111110
				end else if (in == 1)
					nextState = S6; // Begin error
			end
			S6: begin
				if (in == 0) begin
					nextState = S0; // 01111110 detected
					flag = 1; // Signal flag for 01111110
				end else if (in == 1) begin
					nextState = S6; // Continue in error state
					err = 1; // Signal err for 01111111...
				end
			end
			default: begin
				nextState = S0;
			end
		endcase
	end

endmodule

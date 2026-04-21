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
					nextState = S0; // Signal disc for 0111110
				else if (in == 1)
					nextState = S6;
			end
			S6: begin
				if (in == 0)
					nextState = S0; // Signal flag for 01111110
				else if (in == 1)
					nextState = S6; // Signal err for 01111111...
			end
			default: nextState = S0;
		endcase
	end

	// Output logic
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			disc <= 0;
			flag <= 0;
			err <= 0;
		end else begin
			disc <= (currentState == S5) && (in == 0); // Discard bit after 6 ones and zero
			flag <= (currentState == S6) && (in == 0); // Detect flag after 7 ones and zero
			err <= (currentState == S6) && (in == 1); // Detect error if there are >= 7 ones
		end
	end

endmodule

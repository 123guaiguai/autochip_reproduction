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

	// Reset outputs
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			disc <= 0;
			flag <= 0;
			err <= 0;
		end else begin
			disc <= 0;
			flag <= 0;
			err <= 0;
		end
	end

	// Next state and output logic
	always @(*) begin
		nextState = currentState; // Default to holding current state
		disc = 0;
		flag = 0;
		err = 0;

		case (currentState)
			S0: begin
				if (in == 1)
					nextState = S1;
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
					nextState = S0;
					disc = 1; // Signal a bit needs to be discarded
				end else if (in == 1)
					nextState = S6;
			end
			S6: begin
				if (in == 0) begin
					nextState = S0;
					flag = 1; // Signal the beginning/end of a frame
				end else begin
					nextState = S6;
					err = 1; // Signal an error
				end
			end
			default: nextState = S0;
		endcase
	end
endmodule

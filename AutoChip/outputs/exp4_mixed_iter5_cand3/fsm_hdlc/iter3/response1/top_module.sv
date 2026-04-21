module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err
);

	// Define the states for the FSM
	typedef enum reg [2:0] {
		IDLE,
		S1,
		S2,
		S3,
		S4,
		S5,
		S6,
		S7
	} state_t;

	state_t state, next_state;

	// State register with synchronous reset
	always @(posedge clk or posedge reset) begin
		if (reset)
			state <= IDLE;
		else
			state <= next_state;
	end

	// State transition logic and output logic
	always @(*) begin
		next_state = state;
		disc = 0;
		flag = 0;
		err = 0;

		case (state)
			IDLE: begin
				if (in == 1)
					next_state = S1;
				else
					next_state = IDLE;
			end
			S1: begin
				if (in == 1)
					next_state = S2;
				else
					next_state = IDLE;
			end
			S2: begin
				if (in == 1)
					next_state = S3;
				else
					next_state = IDLE;
			end
			S3: begin
				if (in == 1)
					next_state = S4;
				else
					next_state = IDLE;
			end
			S4: begin
				if (in == 1)
					next_state = S5;
				else
					next_state = IDLE;
			end
			S5: begin
				if (in == 1)
					next_state = S6;
				else begin
					next_state = IDLE;
					disc = 1; // Discard bit
				end
			end
			S6: begin
				if (in == 1)
					next_state = S7;
				else begin
					next_state = IDLE;
					flag = 1; // Frame boundary
				end
			end
			S7: begin
				if (in == 0) begin
					next_state = IDLE;
					err = 1; // Error, 7 or more 1s
				end else
					next_state = S7; // Stay in S7 for consecutive 1s
				err = 1; // Error, 7 or more 1s
			end
		endcase
	end

endmodule

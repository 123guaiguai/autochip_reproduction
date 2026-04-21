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

	// Output deassertion
	always @(posedge clk) begin
		disc <= 0;
		flag <= 0;
		err <= 0;
	end

	// State transition logic
	always @(*) begin
		next_state = state;

		case (state)
			IDLE: begin
				disc = 0;
				flag = 0;
				err = 0;
				if (in == 1)
					next_state = S1;
			end
			S1: begin
				disc = 0;
				flag = 0;
				err = 0;
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S2;
			end
			S2: begin
				disc = 0;
				flag = 0;
				err = 0;
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S3;
			end
			S3: begin
				disc = 0;
				flag = 0;
				err = 0;
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S4;
			end
			S4: begin
				disc = 0;
				flag = 0;
				err = 0;
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S5;
			end
			S5: begin
				disc = 0;
				flag = 0;
				err = 0;
				if (in == 0) begin
					next_state = IDLE;
					disc = 1; // Discard bit
				end else
					next_state = S6;
			end
			S6: begin
				disc = 0;
				flag = 0;
				err = 0;
				if (in == 0) begin
					next_state = IDLE;
					flag = 1; // Frame boundary
				end else
					next_state = S7;
			end
			S7: begin
				disc = 0;
				flag = 0;
				err = 1; // Error, 7 or more 1s
				if (in == 0) begin
					next_state = IDLE;
				end else begin
					next_state = S7;
				end
			end
		endcase
	end

endmodule

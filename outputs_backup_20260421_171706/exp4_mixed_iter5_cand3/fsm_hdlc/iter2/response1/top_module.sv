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
			end
			S1: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S2;
			end
			S2: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S3;
			end
			S3: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S4;
			end
			S4: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S5;
			end
			S5: begin
				if (in == 0) begin
					next_state = IDLE;
					disc = 1; // Discard bit
				end else
					next_state = S6;
			end
			S6: begin
				if (in == 0) begin
					next_state = IDLE;
					flag = 1; // Frame boundary
				end else
					next_state = S7;
			end
			S7: begin
				if (in == 0) begin
					next_state = IDLE;
				end else begin
					next_state = S7;
					err = 1; // Error, 7 or more 1s
				end
			end
		endcase
	end

endmodule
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
			end
			S1: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S2;
			end
			S2: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S3;
			end
			S3: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S4;
			end
			S4: begin
				if (in == 0)
					next_state = IDLE;
				else
					next_state = S5;
			end
			S5: begin
				if (in == 0) begin
					next_state = IDLE;
					disc = 1; // Discard bit
				end else
					next_state = S6;
			end
			S6: begin
				if (in == 0) begin
					next_state = IDLE;
					flag = 1; // Frame boundary
				end else
					next_state = S7;
			end
			S7: begin
				if (in == 0) begin
					next_state = IDLE;
				end else begin
					next_state = S7;
					err = 1; // Error, 7 or more 1s
				end
			end
		endcase

		// Debugging information
		$display("Time: %0t | State: %0s | In: %0d | Disc: %0d | Flag: %0d | Err: %0d", $time, state.name(), in, disc, flag, err);
	end

endmodule

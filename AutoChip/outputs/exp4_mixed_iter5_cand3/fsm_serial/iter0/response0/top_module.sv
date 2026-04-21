module top_module (
	input clk,
	input in,
	input reset,
	output done
);

	// Define states
	typedef enum reg [3:0] {
		IDLE = 4'b0000,
		START = 4'b0001,
		DATA_0 = 4'b0010,
		DATA_1 = 4'b0011,
		DATA_2 = 4'b0100,
		DATA_3 = 4'b0101,
		DATA_4 = 4'b0110,
		DATA_5 = 4'b0111,
		DATA_6 = 4'b1000,
		DATA_7 = 4'b1001,
		STOP = 4'b1010,
		ERROR = 4'b1011
	} state_t;

	state_t state, next_state;
	reg [2:0] bit_count;
	reg done_reg;

	// State register
	always @(posedge clk or posedge reset) begin
		if (reset)
			state <= IDLE;
		else
			state <= next_state;
	end

	// Next state logic and output generation
	always @(*) begin
		next_state = state;
		done_reg = 0;

		case (state)
			IDLE: begin
				if (in == 0) // start bit received
					next_state = START;
			end
			START: begin
				if (in == 1)
					next_state = DATA_0;
			end
			DATA_0, DATA_1, DATA_2, DATA_3, DATA_4, DATA_5, DATA_6: begin
				next_state = state_t'(state + 1);
			end
			DATA_7: begin
				if (in == 1)
					next_state = STOP;
				else
					next_state = ERROR;
			end
			STOP: begin
				if (in == 1) begin
					next_state = IDLE;
					done_reg = 1; // byte received correctly
				end else
					next_state = ERROR;
			end
			ERROR: begin
				if (in == 1)
					next_state = IDLE;
			end
		endcase
	end

	// Continuous assignment to output
	assign done = done_reg;

endmodule

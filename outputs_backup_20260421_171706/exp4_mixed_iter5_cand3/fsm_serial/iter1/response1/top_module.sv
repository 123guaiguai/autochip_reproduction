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
		DATA = 4'b0010,
		STOP = 4'b0011,
		ERROR = 4'b0100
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
		bit_count = bit_count; // Retain current value unless changed

		case (state)
			IDLE: begin
				if (in == 0) // start bit received
					next_state = START;
			end
			START: begin
				if (in == 1)
					next_state = DATA;
				bit_count = 0; // Reset bit count on start bit
			end
			DATA: begin
				bit_count = bit_count + 1;
				if (bit_count == 3'd7)
					next_state = STOP;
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

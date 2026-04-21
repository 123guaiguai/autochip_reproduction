module top_module (
	input clk,
	input in,
	input reset,
	output reg done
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

	// State register
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			done <= 0;
			bit_count <= 0;
		end else begin
			state <= next_state;
			done <= (state == STOP && next_state == IDLE) ? 1 : 0; // Set done when transitioning from STOP to IDLE
			if (state == DATA && next_state != DATA) // Reset bit_count only when leaving DATA state
				bit_count <= 0;
			else if (state == DATA)
				bit_count <= bit_count + 1;
		end
	end

	// Next state logic and output generation
	always @(*) begin
		next_state = state;

		case (state)
			IDLE: begin
				if (in == 0) // start bit received
					next_state = START;
			end
			START: begin
				if (in == 1)
					next_state = DATA;
			end
			DATA: begin
				if (bit_count == 7) begin // If all 8 data bits have been received
					next_state = STOP;
				end
			end
			STOP: begin
				if (in == 1)
					next_state = IDLE; // Correct stop bit received
				else
					next_state = ERROR; // Incorrect stop bit received
			end
			ERROR: begin
				if (in == 1)
					next_state = IDLE; // Look for a start bit again
			end
		endcase
	end

endmodule

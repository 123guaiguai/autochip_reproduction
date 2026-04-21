module top_module (
	input clk,
	input in,
	input reset,
	output reg done
);
	// Define states
	typedef enum reg [2:0] {
		IDLE = 3'b000,
		START = 3'b001,
		DATA = 3'b010,
		STOP = 3'b011,
		ERROR = 3'b100
	} state_t;

	state_t state, next_state;
	reg [2:0] bit_count;

	// State register
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			bit_count <= 3'b000;
			done <= 0;
		end else begin
			state <= next_state;
			if (state == DATA) begin
				if (next_state == DATA)
					bit_count <= bit_count + 1;
				else
					bit_count <= 3'b000; // Reset bit_count if leaving DATA state
			end
			done <= (state == STOP && next_state == IDLE);
		end
	end

	// Next state logic
	always @(*) begin
		next_state = state;
		done = 0;

		case (state)
			IDLE: begin
				if (in == 0) // start bit received
					next_state = START;
			end
			START: begin
				if (in == 1)
					next_state = DATA;
				else if (in == 0) // Start bit again without stopping
					next_state = START;
				else
					next_state = ERROR;
			end
			DATA: begin
				if (bit_count == 3'b111) begin // 8 bits received
					if (in == 1)
						next_state = STOP;
					else
						next_state = ERROR;
				end
			end
			STOP: begin
				if (in == 1) begin
					done = 1;
					next_state = IDLE;
				end else begin
					next_state = ERROR;
				end
			end
			ERROR: begin
				if (in == 1)
					next_state = IDLE;
			end
		endcase
	end
endmodule

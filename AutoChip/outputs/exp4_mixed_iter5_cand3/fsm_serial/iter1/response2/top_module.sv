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
			bit_count <= 3'b000;
			done <= 0;
		end else begin
			state <= next_state;
			if (state == DATA) begin
				if (next_state != DATA)
					bit_count <= 3'b000;
				else
					bit_count <= bit_count + 1;
			end
			done <= (state == STOP && next_state == IDLE);
		end
	end

	// Next state logic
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
				if (bit_count == 3'b111) begin // 8 bits received
					if (in == 1)
						next_state = STOP;
					else
						next_state = ERROR;
				end
			end
			STOP: begin
				if (in == 1)
					next_state = IDLE;
				else
					next_state = ERROR;
			end
			ERROR: begin
				if (in == 1)
					next_state = IDLE;
			end
		endcase
	end
endmodule

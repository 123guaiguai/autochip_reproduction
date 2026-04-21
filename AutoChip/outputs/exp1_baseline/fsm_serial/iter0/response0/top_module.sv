module top_module (
	input clk,
	input in,
	input reset,
	output reg done
);

	// Define states for the FSM
	typedef enum reg [2:0] {IDLE, START, DATA, STOP} state_t;
	state_t state, next_state;

	// Counter for data bits
	reg [2:0] bit_count;

	// Register to hold received data byte
	reg [7:0] data_byte;

	// FSM state register and logic
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			done <= 0;
			bit_count <= 3'b000;
		end else begin
			state <= next_state;
			if (done)
				done <= 0;
		end
	end

	// Combinational logic to determine next state and outputs
	always @(*) begin
		next_state = state;
		done = 0;

		case (state)
			IDLE: begin
				if (in == 0) // Detect start bit transition
					next_state = START;
				else
					next_state = IDLE;
			end

			START: begin
				if (in == 0)
					next_state = START;
				else begin // Ensure in is 1 after start bit
					next_state = DATA;
					bit_count = 3'b000;
				end
			end

			DATA: begin
				data_byte[bit_count] = in;
				if (bit_count == 3'b111) // Received all 8 bits
					next_state = STOP;
				else begin
					next_state = DATA;
					bit_count = bit_count + 1;
				end
			end

			STOP: begin
				if (in == 1) begin // Detect stop bit transition
					next_state = IDLE;
					done = 1;
				end else
					next_state = STOP;
			end

			default: next_state = IDLE;
		endcase
	end
endmodule

module top_module (
	input clk,
	input in,
	input reset,
	output done
);

	// Define states for the FSM
	typedef enum logic [2:0] {
		IDLE,
		START_BIT,
		DATA_BITS,
		STOP_BIT
	} state_t;

	state_t state, next_state;
	logic [2:0] bit_counter;
	logic [7:0] received_data;

	// State register
	always_ff @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			bit_counter <= 0;
			received_data <= 0;
		end else begin
			state <= next_state;
		end
	end

	// Next state logic
	always_comb begin
		next_state = state;
		done = 0;

		case (state)
			IDLE: begin
				if (in == 0)	// Start bit detected
					next_state = START_BIT;
			end

			START_BIT: begin
				next_state = DATA_BITS;	// Move to data bits after start bit
			end

			DATA_BITS: begin
				if (bit_counter == 7)	// If all 8 bits are received
					next_state = STOP_BIT;
			end

			STOP_BIT: begin
				done = in;	// Set done if stop bit is 1
				if (in)			// If stop bit is correct, go back to idle
					next_state = IDLE;
			end
		endcase
	end

	// Bit counter and data register
	always_ff @(posedge clk) begin
		if (reset) begin
			bit_counter <= 0;
			received_data <= 0;
		end else begin
			case (state)
				DATA_BITS: begin
					received_data <= {received_data[6:0], in};	// Shift and store data bit
					bit_counter <= bit_counter + 1;
				end

				STOP_BIT: begin
					bit_counter <= 0;	// Reset counter after stop bit
				end
			endcase
		end
	end
endmodule

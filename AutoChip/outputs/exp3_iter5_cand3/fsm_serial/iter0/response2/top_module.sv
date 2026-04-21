module top_module (
	input clk,
	input in,
	input reset,
	output done
);
	// Define states
	typedef enum reg [2:0] {IDLE, START, DATA, STOP} state_t;
	state_t state, next_state;

	// Internal signals
	reg [2:0] bit_counter;
	reg [7:0] received_data;
	reg done_reg;

	// State register
	always @(posedge clk or posedge reset) begin
		if (reset)
			state <= IDLE;
		else
			state <= next_state;
	end

	// State transition logic
	always @(state, in) begin
		next_state = state;
		case (state)
			IDLE: begin
				if (in == 1'b0)
					next_state = START;
			end
			START: begin
				next_state = DATA;
			end
			DATA: begin
				if (bit_counter == 3'b111)
					next_state = STOP;
			end
			STOP: begin
				if (in == 1'b1)
					next_state = IDLE;
				else
					next_state = STOP; // Wait until a stop bit is found
			end
		endcase
	end

	// Bit counter and data shift register
	always @(posedge clk or posedge reset) begin
		done_reg <= 1'b0;
		if (reset) begin
			bit_counter <= 3'b000;
			received_data <= 8'b00000000;
		end else begin
			case (state)
				START: begin
					bit_counter <= 3'b000;
					received_data <= 8'b00000000;
				end
				DATA: begin
					bit_counter <= bit_counter + 1;
					received_data <= {received_data[6:0], in};
				end
				STOP: begin
					if (in == 1'b1) begin
						done_reg <= 1'b1;
					end
				end
			endcase
		end
	end

	// Output logic
	assign done = done_reg;

endmodule

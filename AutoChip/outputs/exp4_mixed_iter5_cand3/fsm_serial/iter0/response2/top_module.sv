module top_module (
	input clk,
	input in,
	input reset,
	output done
);

	// Define states
	typedef enum reg [2:0] {
		IDLE,
		START,
		DATA,
		STOP
	} state_t;

	state_t state, next_state;

	// Register to hold the data byte
	reg [7:0] data_byte;
	// Counter for data bits
	reg [2:0] bit_count;

	always @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			data_byte <= 8'b0;
			bit_count <= 3'b0;
			done <= 1'b0;
		end else begin
			state <= next_state;
			done <= 1'b0;

			case (state)
				IDLE: begin
					if (~in) begin
						state <= START;
					end
				end

				START: begin
					if (~in) begin
						state <= DATA;
						bit_count <= 3'b0;
					end else begin
						// Stay in START if start bit is not detected
						state <= START;
					end
				end

				DATA: begin
					if (bit_count == 3'b111) begin
						state <= STOP;
					end else begin
						data_byte <= {data_byte[6:0], in};
						bit_count <= bit_count + 1;
					end
				end

				STOP: begin
					if (in) begin
						state <= IDLE;
						done <= 1'b1;
					end else begin
						// Wait for stop bit
						state <= STOP;
					end
				end

				default: state <= IDLE;
			endcase
		end
	end

endmodule

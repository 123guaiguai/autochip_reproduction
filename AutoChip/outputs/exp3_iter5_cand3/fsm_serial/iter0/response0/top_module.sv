module top_module (
	input clk,
	input in,
	input reset,
	output done
);

	// States for the FSM
	typedef enum logic [2:0] {IDLE, START, DATA, STOP} state_t;

	state_t state, next_state;
	logic [7:0] data;
	logic [2:0] data_bit_count;
	logic done_reg;

	// FSM state transition logic
	always_ff @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			data_bit_count <= 3'b0;
			done_reg <= 1'b0;
		end else begin
			state <= next_state;
			done_reg <= 1'b0;
			case (state)
				IDLE: begin
					if (in == 1'b0) begin
						data_bit_count <= 3'b0;
						state <= START;
					end
				end
				START: begin
					if (in == 1'b0) begin
						next_state <= DATA;
					end else begin
						next_state <= IDLE;
					end
				end
				DATA: begin
					if (data_bit_count == 3'b111) begin
						next_state <= STOP;
					end else begin
						data_bit_count <= data_bit_count + 3'b1;
						data[data_bit_count] <= in;
					end
				end
				STOP: begin
					done_reg <= 1'b1;
					if (in == 1'b1) begin
						next_state <= IDLE;
					end else begin
						next_state <= STOP;
					end
				end
				default: begin
					next_state <= IDLE;
				end
			endcase
		end
	end

	// Output logic
	assign done = done_reg;

endmodule

module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err
);

	typedef enum reg [2:0] {IDLE, ONE, TWO, THREE, FOUR, FIVE, SIX, SEVEN} state_t;
	state_t state, next_state;

	always @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			disc  <= 0;
			flag  <= 0;
			err   <= 0;
		end else begin
			state <= next_state;
			disc  <= 0;
			flag  <= 0;
			err   <= 0;

			case (state)
				IDLE: begin
					if (in == 1)
						next_state = ONE;
					else
						next_state = IDLE;
				end
				ONE: begin
					if (in == 1)
						next_state = TWO;
					else begin
						next_state = IDLE;
					end
				end
				TWO: begin
					if (in == 1)
						next_state = THREE;
					else begin
						next_state = IDLE;
					end
				end
				THREE: begin
					if (in == 1)
						next_state = FOUR;
					else begin
						next_state = IDLE;
					end
				end
				FOUR: begin
					if (in == 1)
						next_state = FIVE;
					else begin
						next_state = IDLE;
					end
				end
				FIVE: begin
					if (in == 1) begin
						next_state = SIX;
					end else begin
						disc = 1; // discard this bit
						next_state = IDLE;
					end
				end
				SIX: begin
					if (in == 0) begin
						flag = 1; // flag detected
						next_state = IDLE;
					end else if (in == 1) begin
						next_state = SEVEN;
					end else begin
						next_state = IDLE;
					end
				end
				SEVEN: begin
					err = 1; // Error detected
					next_state = IDLE;
				end
				default: next_state = IDLE;
			endcase
		end
	end

endmodule

module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err
);

	// Define states
	typedef enum reg [2:0] {
		IDLE,
		ONE1,
		ONE2,
		ONE3,
		ONE4,
		ONE5,
		ONE6,
		ERROR
	} state_t;

	state_t state;

	always @(posedge clk or posedge reset) begin
		if (reset) begin
			state <= IDLE;
			disc <= 0;
			flag <= 0;
			err <= 0;
		end else begin
			disc <= 0;
			flag <= 0;
			err <= 0;

			case (state)
				IDLE: begin
					if (in == 1)
						state <= ONE1;
					else
						state <= IDLE;
				end
				ONE1: begin
					if (in == 1)
						state <= ONE2;
					else
						state <= IDLE;
				end
				ONE2: begin
					if (in == 1)
						state <= ONE3;
					else
						state <= IDLE;
				end
				ONE3: begin
					if (in == 1)
						state <= ONE4;
					else
						state <= IDLE;
				end
				ONE4: begin
					if (in == 1)
						state <= ONE5;
					else
						state <= IDLE;
				end
				ONE5: begin
					if (in == 1) begin
						state <= ONE6;
						disc <= 1; // Signal a bit needs to be discarded
					end else begin
						state <= IDLE;
						flag <= 1; // Signal the beginning/end of a frame
					end
				end
				ONE6: begin
					if (in == 0) begin
						state <= IDLE;
						flag <= 1; // Signal the beginning/end of a frame
					end else if (in == 1) begin
						state <= ERROR;
						err <= 1; // Signal error (7 or more 1s)
					end
				end
				ERROR: begin
					if (in == 0)
						state <= IDLE;
					else
						state <= ERROR;
				end
				default: begin
					state <= IDLE;
				end
			endcase
		end
	end

endmodule

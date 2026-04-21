module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err);

	// Define states
	typedef enum reg [2:0] {
		IDLE = 3'b000,
		ONE = 3'b001,
		TWO = 3'b010,
		THREE = 3'b011,
		FOUR = 3'b100,
		FIVE = 3'b101,
		SIX = 3'b110,
		ERROR = 3'b111
	} state_t;

	state_t currentState, nextState;

	// State transition logic
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			currentState <= IDLE;
			disc <= 0;
			flag <= 0;
			err <= 0;
		end else begin
			currentState <= nextState;
			disc <= 0;
			flag <= 0;
			err <= 0;

			case (currentState)
				IDLE: begin
					if (in)
						nextState = ONE;
					else
						nextState = IDLE;
				end

				ONE: begin
					if (in)
						nextState = TWO;
					else
						nextState = IDLE;
				end

				TWO: begin
					if (in)
						nextState = THREE;
					else
						nextState = IDLE;
				end

				THREE: begin
					if (in)
						nextState = FOUR;
					else
						nextState = IDLE;
				end

				FOUR: begin
					if (in)
						nextState = FIVE;
					else
						nextState = IDLE;
				end

				FIVE: begin
					if (in)
						nextState = SIX;
					else
						nextState = IDLE;
				end

				SIX: begin
					if (in) begin
						nextState = ERROR;
						err <= 1; // 7 or more consecutive 1s detected
					end else begin
						nextState = IDLE;
						disc <= 1; // Discard this bit
						flag <= 1; // Flag the beginning/end of a frame
					end
				end

				ERROR: begin
					err <= 1; // Keep error signal high
					if (!in)
						nextState = IDLE;
				end

				default: begin
					nextState = IDLE;
				end
			endcase
		end
	end
endmodule
module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err);

	// Define states
	typedef enum reg [2:0] {
		IDLE = 3'b000,
		ONE = 3'b001,
		TWO = 3'b010,
		THREE = 3'b011,
		FOUR = 3'b100,
		FIVE = 3'b101,
		SIX = 3'b110,
		ERROR = 3'b111
	} state_t;

	state_t currentState, nextState;

	// State transition logic
	always @(posedge clk or posedge reset) begin
		if (reset) begin
			currentState <= IDLE;
			disc <= 0;
			flag <= 0;
			err <= 0;
		end else begin
			currentState <= nextState;
			disc <= 0;
			flag <= 0;
			err <= 0;

			case (currentState)
				IDLE: begin
					if (in)
						nextState = ONE;
					else
						nextState = IDLE;
				end

				ONE: begin
					if (in)
						nextState = TWO;
					else
						nextState = IDLE;
				end

				TWO: begin
					if (in)
						nextState = THREE;
					else
						nextState = IDLE;
				end

				THREE: begin
					if (in)
						nextState = FOUR;
					else
						nextState = IDLE;
				end

				FOUR: begin
					if (in)
						nextState = FIVE;
					else
						nextState = IDLE;
				end

				FIVE: begin
					if (in)
						nextState = SIX;
					else
						nextState = IDLE;
				end

				SIX: begin
					if (in) begin
						nextState = ERROR;
						err <= 1; // 7 or more consecutive 1s detected
					end else begin
						nextState = IDLE;
						disc <= 1; // Discard this bit
						flag <= 1; // Flag the beginning/end of a frame
					end
				end

				ERROR: begin
					err <= 1; // Keep error signal high
					if (!in)
						nextState = IDLE;
				end

				default: begin
					nextState = IDLE;
				end
			endcase
		end
	end
endmodule

module top_module (
	input clk,
	input reset,
	input in,
	output reg disc,
	output reg flag,
	output reg err
);

	// Define the states for the FSM
	typedef enum reg [2:0] {
		IDLE = 3'b000,
		S_ONE = 3'b001,
		S_TWO = 3'b010,
		S_THREE = 3'b011,
		S_FOUR = 3'b100,
		S_FIVE = 3'b101,
		S_SIX = 3'b110,
		S_SEVEN = 3'b111
	} state_t;

	state_t current_state, next_state;

	// State register
	always @(posedge clk or posedge reset) begin
		if (reset)
			current_state <= IDLE;
		else
			current_state <= next_state;
	end

	// Next state and output logic
	always @(*) begin
		next_state = current_state;
		disc = 0;
		flag = 0;
		err = 0;

		case (current_state)
			IDLE: begin
				if (in)
					next_state = S_ONE;
			end
			S_ONE: begin
				if (in)
					next_state = S_TWO;
				else
					next_state = IDLE;
			end
			S_TWO: begin
				if (in)
					next_state = S_THREE;
				else
					next_state = IDLE;
			end
			S_THREE: begin
				if (in)
					next_state = S_FOUR;
				else
					next_state = IDLE;
			end
			S_FOUR: begin
				if (in)
					next_state = S_FIVE;
				else
					next_state = IDLE;
			end
			S_FIVE: begin
				if (in) begin
					next_state = S_SIX;
					disc = 1;	// Signal a bit needs to be discarded
				end else
					next_state = IDLE;
			end
			S_SIX: begin
				if (in)
					next_state = S_SEVEN;
				else begin
					next_state = IDLE;
					flag = 1;	// Flag the beginning/end of a frame
				end
			end
			S_SEVEN: begin
				if (in)
					err = 1;	// Error (7 or more 1s)
				else begin
					next_state = IDLE;
					flag = 1;	// Flag the beginning/end of a frame
				end
			end
		endcase
	end

endmodule

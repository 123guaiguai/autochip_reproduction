module top_module (
	input clk,
	input areset,
	input bump_left,
	input bump_right,
	input ground,
	input dig,
	output walk_left,
	output walk_right,
	output aaah,
	output digging
);

	// Define the states of the state machine
	typedef enum logic [1:0] {
		IDLE = 2'b00,  // Walking state
		FALLING = 2'b01, // Falling state
		DIGGING = 2'b10  // Digging state
	} state_t;

	state_t current_state, next_state;

	logic direction; // 1 for walking left, 0 for walking right

	// State and direction registers
	always_ff @(posedge clk or posedge areset) begin
		if (areset) begin
			current_state <= IDLE;
			direction <= 1'b1; // Start walking left
		end else begin
			current_state <= next_state;
		end
	end

	// Next state logic
	always_comb begin
		next_state = current_state;
		case (current_state)
			IDLE: begin
				if (!ground)
					next_state = FALLING;
				else if (dig && ground)
					next_state = DIGGING;
			end
			FALLING: begin
				if (ground)
					next_state = IDLE;
			end
			DIGGING: begin
				if (!ground)
					next_state = FALLING;
			end
		endcase
	end

	// Output logic
	always_comb begin
		walk_left = 0;
		walk_right = 0;
		aaah = 0;
		digging = 0;

		case (current_state)
			IDLE: begin
				if (direction)
					walk_left = 1;
				else
					walk_right = 1;
			end
			FALLING: begin
				aaah = 1;
			end
			DIGGING: begin
				digging = 1;
			end
		endcase
	end

	// Direction change logic
	always_ff @(posedge clk or posedge areset) begin
		if (areset)
			direction <= 1'b1;
		else if (current_state == IDLE)
			direction <= (bump_left && !bump_right) ? 1'b0 : (bump_right && !bump_left) ? 1'b1 : direction;
	end
endmodule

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

// Define the states of the FSM
typedef enum logic [2:0] {
    WALK_LEFT = 3'b001,
    WALK_RIGHT = 3'b010,
    FALL = 3'b011,
    DIG_LEFT = 3'b100,
    DIG_RIGHT = 3'b101
} state_t;

state_t state, next_state;
state_t prev_state; // To store the previous state before falling

// State registers
always_ff @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= WALK_LEFT;
        prev_state <= WALK_LEFT;
    end else begin
        state <= next_state;
        if (state != FALL && next_state == FALL)
            prev_state <= state; // Store the previous state before falling
        else if (!ground && next_state != FALL)
            prev_state <= prev_state; // Keep the previous state if still falling
        else if (ground && next_state != FALL)
            prev_state <= state; // Update the previous state if not falling
    end
end

// State transition logic
always_comb begin
    next_state = state;
    case (state)
        WALK_LEFT: begin
            if (!ground)
                next_state = FALL;
            else if (dig && ground)
                next_state = DIG_LEFT;
            else if (bump_left)
                next_state = WALK_RIGHT;
        end
        WALK_RIGHT: begin
            if (!ground)
                next_state = FALL;
            else if (dig && ground)
                next_state = DIG_RIGHT;
            else if (bump_right)
                next_state = WALK_LEFT;
        end
        FALL: begin
            if (ground)
                next_state = prev_state; // Revert to the previous state
        end
        DIG_LEFT: begin
            if (!ground)
                next_state = FALL;
        end
        DIG_RIGHT: begin
            if (!ground)
                next_state = FALL;
        end
    endcase
end

// Output logic
assign walk_left = (state == WALK_LEFT) && !aaah;
assign walk_right = (state == WALK_RIGHT) && !aaah;
assign aaah = (state == FALL);
assign digging = (state == DIG_LEFT || state == DIG_RIGHT) && !aaah;

endmodule

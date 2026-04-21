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

// State registers
always_ff @(posedge clk or posedge areset) begin
    if (areset)
        state <= WALK_LEFT;
    else
        state <= next_state;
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
            if (ground) begin
                if (state == WALK_LEFT)
                    next_state = WALK_LEFT;
                else if (state == WALK_RIGHT)
                    next_state = WALK_RIGHT;
                else if (state == DIG_LEFT)
                    next_state = DIG_LEFT;
                else if (state == DIG_RIGHT)
                    next_state = DIG_RIGHT;
            end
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
assign walk_left = (state == WALK_LEFT) || ((state == FALL) && (state == WALK_LEFT));
assign walk_right = (state == WALK_RIGHT) || ((state == FALL) && (state == WALK_RIGHT));
assign aaah = (state == FALL);
assign digging = (state == DIG_LEFT) || (state == DIG_RIGHT);

endmodule

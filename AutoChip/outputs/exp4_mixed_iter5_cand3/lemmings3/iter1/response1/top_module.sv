module top_module (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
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
            else if (bump_left)
                next_state = WALK_RIGHT;
            else if (dig && ground)
                next_state = DIG_LEFT;
        end
        WALK_RIGHT: begin
            if (!ground)
                next_state = FALL;
            else if (bump_right)
                next_state = WALK_LEFT;
            else if (dig && ground)
                next_state = DIG_RIGHT;
        end
        FALL: begin
            if (ground)
                next_state = (state == DIG_LEFT) ? DIG_LEFT : ((state == DIG_RIGHT) ? DIG_RIGHT : ((state == WALK_LEFT) ? WALK_LEFT : WALK_RIGHT));
        end
        DIG_LEFT: begin
            if (!ground)
                next_state = FALL;
        end
        DIG_RIGHT: begin
            if (!ground)
                next_state = FALL;
        end
        default: next_state = WALK_LEFT;
    endcase
end

// Output logic
always_comb begin
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;
    case (state)
        WALK_LEFT: begin
            walk_left = 1;
        end
        WALK_RIGHT: begin
            walk_right = 1;
        end
        FALL: begin
            aaah = 1;
        end
        DIG_LEFT: begin
            walk_left = 1;
            digging = 1;
        end
        DIG_RIGHT: begin
            walk_right = 1;
            digging = 1;
        end
        default: begin
            walk_left = 0;
            walk_right = 0;
            aaah = 0;
            digging = 0;
        end
    endcase
end

endmodule

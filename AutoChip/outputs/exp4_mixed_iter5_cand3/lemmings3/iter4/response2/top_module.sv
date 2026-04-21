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
state_t prev_state; // To store the previous state before falling

// State registers
always_ff @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= WALK_LEFT;
        prev_state <= WALK_LEFT;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        digging <= 1'b0;
    end else begin
        state <= next_state;
        if (state != FALL)
            prev_state <= state;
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
always_ff @(posedge clk or posedge areset) begin
    if (areset) begin
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        digging <= 1'b0;
    end else begin
        case (state)
            WALK_LEFT: begin
                walk_left <= 1'b1;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b0;
            end
            WALK_RIGHT: begin
                walk_left <= 1'b0;
                walk_right <= 1'b1;
                aaah <= 1'b0;
                digging <= 1'b0;
            end
            FALL: begin
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b1;
                digging <= 1'b0;
            end
            DIG_LEFT: begin
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b1;
            end
            DIG_RIGHT: begin
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b1;
            end
        endcase
    end
end

endmodule

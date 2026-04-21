module top_module (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    output wire walk_left,
    output wire walk_right,
    output wire aaah
);

    // Define states
    typedef enum reg [1:0] {WALK_LEFT, WALK_RIGHT, FALLING} state_t;

    state_t current_state, next_state;

    // State register with asynchronous reset
    always @(posedge clk or posedge areset) begin
        if (areset)
            current_state <= WALK_LEFT;
        else
            current_state <= next_state;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            WALK_LEFT: begin
                if (!ground)
                    next_state = FALLING;
                else if (bump_left || (bump_left && bump_right))
                    next_state = WALK_RIGHT;
                else
                    next_state = WALK_LEFT;
            end
            WALK_RIGHT: begin
                if (!ground)
                    next_state = FALLING;
                else if (bump_right || (bump_left && bump_right))
                    next_state = WALK_LEFT;
                else
                    next_state = WALK_RIGHT;
            end
            FALLING: begin
                if (ground)
                    next_state = (current_state == WALK_LEFT) ? WALK_LEFT : WALK_RIGHT;
                else
                    next_state = FALLING;
            end
            default:
                next_state = WALK_LEFT;
        endcase
    end

    // Output logic
    always @(*) begin
        walk_left = (current_state == WALK_LEFT) && ground;
        walk_right = (current_state == WALK_RIGHT) && ground;
        aaah = (current_state == FALLING);
    end

endmodule

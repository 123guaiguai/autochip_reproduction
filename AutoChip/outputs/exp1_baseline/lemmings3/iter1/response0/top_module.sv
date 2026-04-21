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

    typedef enum reg [2:0] {
        WALK_LEFT = 3'b001,
        WALK_RIGHT = 3'b010,
        FALLING = 3'b011,
        DIGGING_LEFT = 3'b100,
        DIGGING_RIGHT = 3'b101
    } state_t;

    state_t state, next_state;

    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= WALK_LEFT;
        else
            state <= next_state;
    end

    always @(*) begin
        // Default outputs
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;
        next_state = state;

        case (state)
            WALK_LEFT: begin
                if (!ground)
                    next_state = FALLING;
                else if (bump_left || bump_right)
                    next_state = WALK_RIGHT;
                else if (dig)
                    next_state = DIGGING_LEFT;
                else
                    walk_left = 1;
            end

            WALK_RIGHT: begin
                if (!ground)
                    next_state = FALLING;
                else if (bump_left || bump_right)
                    next_state = WALK_LEFT;
                else if (dig)
                    next_state = DIGGING_RIGHT;
                else
                    walk_right = 1;
            end

            FALLING: begin
                if (ground)
                    next_state = walk_left ? WALK_LEFT : WALK_RIGHT;
                aaah = 1;
            end

            DIGGING_LEFT: begin
                if (!ground) {
                    next_state = FALLING;
                    aaah = 1;
                } else
                    digging = 1;
            end

            DIGGING_RIGHT: begin
                if (!ground) {
                    next_state = FALLING;
                    aaah = 1;
                } else
                    digging = 1;
            end

        endcase
    end
endmodule

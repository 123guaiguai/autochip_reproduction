module top_module (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output wire walk_left,
    output wire walk_right,
    output wire aaah,
    output wire digging
);

    // Define the states
    typedef enum logic [2:0] {
        LEFT = 3'b001,
        RIGHT = 3'b010,
        FALLING = 3'b100,
        DIG_LEFT = 3'b011,
        DIG_RIGHT = 3'b110
    } state_t;

    state_t state, next_state;

    always_ff @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= LEFT;
        end else begin
            state <= next_state;
        end
    end

    always_comb begin
        next_state = state;

        case (state)
            LEFT: begin
                if (!ground) begin
                    next_state = FALLING;
                end else if (dig) begin
                    next_state = DIG_LEFT;
                end else if (bump_left || (bump_left && bump_right)) begin
                    next_state = RIGHT;
                end
            end

            RIGHT: begin
                if (!ground) begin
                    next_state = FALLING;
                end else if (dig) begin
                    next_state = DIG_RIGHT;
                end else if (bump_right || (bump_left && bump_right)) begin
                    next_state = LEFT;
                end
            end

            FALLING: begin
                if (ground) begin
                    if (state == LEFT || state == DIG_LEFT) begin
                        next_state = LEFT;
                    end else if (state == RIGHT || state == DIG_RIGHT) begin
                        next_state = RIGHT;
                    end
                end
            end

            DIG_LEFT: begin
                if (!ground) begin
                    next_state = FALLING;
                end
            end

            DIG_RIGHT: begin
                if (!ground) begin
                    next_state = FALLING;
                end
            end

            default: begin
                next_state = LEFT;
            end
        endcase
    end

    // Outputs
    assign walk_left = (state == LEFT) || (state == DIG_LEFT);
    assign walk_right = (state == RIGHT) || (state == DIG_RIGHT);
    assign aaah = (state == FALLING);
    assign digging = (state == DIG_LEFT) || (state == DIG_RIGHT);

endmodule
module top_module (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output wire walk_left,
    output wire walk_right,
    output wire aaah,
    output wire digging
);

    // Define the states
    typedef enum logic [2:0] {
        LEFT = 3'b001,
        RIGHT = 3'b010,
        FALLING = 3'b100,
        DIG_LEFT = 3'b011,
        DIG_RIGHT = 3'b110
    } state_t;

    state_t state, next_state;

    always_ff @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= LEFT;
        end else begin
            state <= next_state;
        end
    end

    always_comb begin
        next_state = state;

        case (state)
            LEFT: begin
                if (!ground) begin
                    next_state = FALLING;
                end else if (dig) begin
                    next_state = DIG_LEFT;
                end else if (bump_left || (bump_left && bump_right)) begin
                    next_state = RIGHT;
                end
            end

            RIGHT: begin
                if (!ground) begin
                    next_state = FALLING;
                end else if (dig) begin
                    next_state = DIG_RIGHT;
                end else if (bump_right || (bump_left && bump_right)) begin
                    next_state = LEFT;
                end
            end

            FALLING: begin
                if (ground) begin
                    if (state == LEFT || state == DIG_LEFT) begin
                        next_state = LEFT;
                    end else if (state == RIGHT || state == DIG_RIGHT) begin
                        next_state = RIGHT;
                    end
                end
            end

            DIG_LEFT: begin
                if (!ground) begin
                    next_state = FALLING;
                end
            end

            DIG_RIGHT: begin
                if (!ground) begin
                    next_state = FALLING;
                end
            end

            default: begin
                next_state = LEFT;
            end
        endcase
    end

    // Outputs
    assign walk_left = (state == LEFT) || (state == DIG_LEFT);
    assign walk_right = (state == RIGHT) || (state == DIG_RIGHT);
    assign aaah = (state == FALLING);
    assign digging = (state == DIG_LEFT) || (state == DIG_RIGHT);

endmodule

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
            walk_left <= 1'b1;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end else begin
            state <= next_state;
            case (next_state)
                LEFT: begin
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                    aaah <= 1'b0;
                    digging <= 1'b0;
                end
                RIGHT: begin
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                    aaah <= 1'b0;
                    digging <= 1'b0;
                end
                FALLING: begin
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
                default: begin
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                    aaah <= 1'b0;
                    digging <= 1'b0;
                end
            endcase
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
                end else if (!ground && (bump_left || bump_right)) begin
                    // handle falling with bumps
                    next_state = FALLING;
                end
            end

            DIG_RIGHT: begin
                if (!ground) begin
                    next_state = FALLING;
                end else if (!ground && (bump_left || bump_right)) begin
                    // handle falling with bumps
                    next_state = FALLING;
                end
            end

            default: begin
                next_state = LEFT;
            end
        endcase
    end

endmodule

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

    // Define states for the FSM
    typedef enum logic [2:0] {
        WALK_LEFT,
        WALK_RIGHT,
        FALL,
        DIG,
        SPLATTER
    } state_type;

    state_type state, next_state;
    logic [4:0] fall_counter;
    logic saved_walk_left;

    always_ff @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= WALK_LEFT;
            fall_counter <= 0;
            walk_left <= 1;
            walk_right <= 0;
            aaah <= 0;
            digging <= 0;
            saved_walk_left <= 1;
        end else begin
            state <= next_state;

            if (state == FALL) begin
                if (fall_counter < 20) begin
                    fall_counter <= fall_counter + 1;
                end else begin
                    fall_counter <= 20;  // Cap it at 20 to avoid unnecessary increments
                end
            end else begin
                fall_counter <= 0;
            end

            // Save the walking direction before falling
            if (state == WALK_LEFT && !ground && next_state == FALL) begin
                saved_walk_left <= 1;
            end else if (state == WALK_RIGHT && !ground && next_state == FALL) begin
                saved_walk_left <= 0;
            end

            // Output logic within the always_ff block to make sure they are updated correctly
            case (next_state)
                WALK_LEFT: begin
                    walk_left <= 1;
                    walk_right <= 0;
                    aaah <= 0;
                    digging <= 0;
                end

                WALK_RIGHT: begin
                    walk_left <= 0;
                    walk_right <= 1;
                    aaah <= 0;
                    digging <= 0;
                end

                FALL: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 1;
                    digging <= 0;
                end

                DIG: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 0;
                    digging <= 1;
                end

                SPLATTER: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 0;
                    digging <= 0;
                end

                default: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 0;
                    digging <= 0;
                end
            endcase
        end
    end

    always_comb begin
        next_state = state;

        case (state)
            WALK_LEFT: begin
                if (!ground) begin
                    next_state = FALL;
                end else if (dig) begin
                    next_state = DIG;
                end else if (bump_right) begin
                    next_state = WALK_RIGHT;
                end
            end

            WALK_RIGHT: begin
                if (!ground) begin
                    next_state = FALL;
                end else if (dig) begin
                    next_state = DIG;
                end else if (bump_left) begin
                    next_state = WALK_LEFT;
                end
            end

            FALL: begin
                if (ground) begin
                    if (fall_counter >= 20) begin
                        next_state = SPLATTER;
                    end else begin
                        if (saved_walk_left) begin
                            next_state = WALK_LEFT;
                        end else begin
                            next_state = WALK_RIGHT;
                        end
                    end
                end
            end

            DIG: begin
                if (!ground) begin
                    next_state = FALL;
                end
            end

            SPLATTER: begin
                next_state = SPLATTER;
            end

            default: begin
                next_state = WALK_LEFT;
            end
        endcase
    end
endmodule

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

    // Define states
    typedef enum reg [2:0] { WALK_LEFT, WALK_RIGHT, FALLING, DIGGING_L, DIGGING_R, SPLATTERED } state_t;
    state_t state, next_state;
    reg [4:0] fall_counter;

    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= WALK_LEFT;
            fall_counter <= 5'b0;
            walk_left <= 1;
            walk_right <= 0;
            aaah <= 0;
            digging <= 0;
        end else begin
            state <= next_state;
            if (state == FALLING) begin
                if (fall_counter < 20)
                    fall_counter <= fall_counter + 1;
            end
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
                FALLING: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 1;
                    digging <= 0;
                end
                DIGGING_L: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 0;
                    digging <= 1;
                end
                DIGGING_R: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 0;
                    digging <= 1;
                end
                SPLATTERED: begin
                    walk_left <= 0;
                    walk_right <= 0;
                    aaah <= 0;
                    digging <= 0;
                end
            endcase
        end
    end

    always @(*) begin
        next_state = state;
        case (state)
            WALK_LEFT: begin
                if (!ground) begin
                    next_state = FALLING;
                    fall_counter = 5'b0; // Reset fall counter when falling starts
                end else if (bump_right) begin
                    next_state = WALK_RIGHT;
                end else if (dig) begin
                    next_state = DIGGING_L;
                end
            end
            WALK_RIGHT: begin
                if (!ground) begin
                    next_state = FALLING;
                    fall_counter = 5'b0; // Reset fall counter when falling starts
                end else if (bump_left) begin
                    next_state = WALK_LEFT;
                end else if (dig) begin
                    next_state = DIGGING_R;
                end
            end
            FALLING: begin
                if (ground) begin
                    if (fall_counter >= 20) begin
                        next_state = SPLATTERED;
                    end else begin
                        if (walk_left) // Determine direction before falling
                            next_state = WALK_LEFT;
                        else if (walk_right)
                            next_state = WALK_RIGHT;
                    end
                end
            end
            DIGGING_L: begin
                if (!ground) begin
                    next_state = FALLING;
                    fall_counter = 5'b0; // Reset fall counter when falling starts
                end else if (ground) begin
                    next_state = WALK_LEFT;
                end
            end
            DIGGING_R: begin
                if (!ground) begin
                    next_state = FALLING;
                    fall_counter = 5'b0; // Reset fall counter when falling starts
                end else if (ground) begin
                    next_state = WALK_RIGHT;
                end
            end
            SPLATTERED: begin
                // Stay splattered, no transition
            end
        endcase
    end

endmodule

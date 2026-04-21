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
    typedef enum logic [1:0] {
        LEFT = 2'b01,
        RIGHT = 2'b10,
        FALLING = 2'b11,
        DIGGING_LEFT = 2'b00,
        DIGGING_RIGHT = 2'b00
    } state_t;

    state_t state, next_state;
    logic prev_bump_left, prev_bump_right, prev_dig;
    logic was_digging;

    always_ff @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= LEFT;
            prev_bump_left <= 0;
            prev_bump_right <= 0;
            prev_dig <= 0;
            was_digging <= 0;
        end else begin
            state <= next_state;
            prev_bump_left <= bump_left;
            prev_bump_right <= bump_right;
            prev_dig <= dig;
            was_digging <= (state == DIGGING_LEFT || state == DIGGING_RIGHT);
        end
    end

    always_comb begin
        next_state = state;

        if (!ground) begin
            next_state = FALLING;
        end else if (state == LEFT && dig) begin
            next_state = DIGGING_LEFT;
        end else if (state == RIGHT && dig) begin
            next_state = DIGGING_RIGHT;
        end else if (next_state != FALLING) begin // Only switch directions if not falling
            if (state == LEFT && (bump_left || (bump_left && bump_right))) begin
                next_state = RIGHT;
            end else if (state == RIGHT && (bump_right || (bump_left && bump_right))) begin
                next_state = LEFT;
            end
        end
    end

    assign walk_left = (state == LEFT || (state == FALLING && (prev_state == LEFT || prev_state == DIGGING_LEFT))) && !aaah;
    assign walk_right = (state == RIGHT || (state == FALLING && (prev_state == RIGHT || prev_state == DIGGING_RIGHT))) && !aaah;
    assign aaah = (state == FALLING);
    assign digging = (state == DIGGING_LEFT || state == DIGGING_RIGHT);
    state_t prev_state;

    always_ff @(posedge clk or posedge areset) begin
        if (areset) begin
            prev_state <= LEFT;
        end else begin
            if (state != FALLING) begin
                prev_state <= state;
            end
        end
    end

endmodule

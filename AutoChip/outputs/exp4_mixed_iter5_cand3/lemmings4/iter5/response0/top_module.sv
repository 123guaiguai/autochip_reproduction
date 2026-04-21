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

    // State encoding
    parameter WL = 3'd0;    // Walk left
    parameter WR = 3'd1;    // Walk right
    parameter FALL = 3'd2;  // Falling
    parameter DIG_L = 3'd3; // Digging left
    parameter DIG_R = 3'd4; // Digging right
    parameter SPLAT = 3'd5; // Splattered
    
    reg [2:0] state, next_state;
    reg [5:0] fall_timer;
    reg direction; // 0 for left, 1 for right

    // State transition
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= WL;
            fall_timer <= 0;
            direction <= 0;
        end
        else begin
            state <= next_state;
            
            // Update fall timer
            if (state == FALL) begin
                if (!ground) begin
                    fall_timer <= fall_timer + 1;
                end
                else begin
                    fall_timer <= 0;
                end
            end
            else begin
                fall_timer <= 0;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (state)
            WL: begin
                if (!ground) begin
                    next_state = FALL;
                end
                else if (dig) begin
                    next_state = DIG_L;
                end
                else if (bump_left) begin
                    next_state = WR;
                end
                else begin
                    next_state = WL;
                end
            end
            WR: begin
                if (!ground) begin
                    next_state = FALL;
                end
                else if (dig) begin
                    next_state = DIG_R;
                end
                else if (bump_right) begin
                    next_state = WL;
                end
                else begin
                    next_state = WR;
                end
            end
            FALL: begin
                if (ground) begin
                    if (fall_timer > 20) begin
                        next_state = SPLAT;
                    end
                    else if (direction) begin
                        next_state = WR;
                    end
                    else begin
                        next_state = WL;
                    end
                end
                else begin
                    next_state = FALL;
                end
            end
            DIG_L: begin
                if (!ground) begin
                    next_state = FALL;
                end
                else begin
                    next_state = DIG_L;
                end
            end
            DIG_R: begin
                if (!ground) begin
                    next_state = FALL;
                end
                else begin
                    next_state = DIG_R;
                end
            end
            SPLAT: begin
                next_state = SPLAT;
            end
            default: begin
                next_state = WL;
            end
        endcase
    end

    // Remember direction for after falling
    always @(posedge clk) begin
        if (state == WL || state == DIG_L)
            direction <= 0;
        else if (state == WR || state == DIG_R)
            direction <= 1;
    end

    // Output logic
    assign walk_left = (state == WL);
    assign walk_right = (state == WR);
    assign aaah = (state == FALL);
    assign digging = (state == DIG_L || state == DIG_R);

endmodule

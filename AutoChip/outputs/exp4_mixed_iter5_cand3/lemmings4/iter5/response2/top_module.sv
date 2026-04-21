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

    parameter WL = 3'd0;  // Walk left
    parameter WR = 3'd1;  // Walk right
    parameter FL = 3'd2;  // Falling left
    parameter FR = 3'd3;  // Falling right
    parameter DL = 3'd4;  // Digging left
    parameter DR = 3'd5;  // Digging right
    parameter SP = 3'd6;  // Splattered

    reg [2:0] state, next_state;
    reg [5:0] fall_count;
    
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= WL;
            fall_count <= 0;
        end
        else begin
            state <= next_state;
            if ((state == FL) || (state == FR)) begin
                if (ground) begin
                    if (fall_count > 20)
                        fall_count <= 0;
                    else
                        fall_count <= fall_count + 1;
                end
                else
                    fall_count <= fall_count + 1;
            end
            else begin
                fall_count <= 0;
            end
        end
    end

    always @(*) begin
        case (state)
            WL: begin
                if (!ground) 
                    next_state = FL;
                else if (dig)
                    next_state = DL;
                else if (bump_left)
                    next_state = WR;
                else
                    next_state = WL;
            end
            WR: begin
                if (!ground)
                    next_state = FR;
                else if (dig)
                    next_state = DR;
                else if (bump_right)
                    next_state = WL;
                else
                    next_state = WR;
            end
            FL: begin
                if (ground) begin
                    if (fall_count > 20)
                        next_state = SP;
                    else
                        next_state = WL;
                end
                else
                    next_state = FL;
            end
            FR: begin
                if (ground) begin
                    if (fall_count > 20)
                        next_state = SP;
                    else
                        next_state = WR;
                end
                else
                    next_state = FR;
            end
            DL: begin
                if (!ground)
                    next_state = FL;
                else
                    next_state = DL;
            end
            DR: begin
                if (!ground)
                    next_state = FR;
                else
                    next_state = DR;
            end
            SP: begin
                next_state = SP;
            end
            default: next_state = WL;
        endcase
    end

    assign walk_left = (state == WL) || (state == DL);
    assign walk_right = (state == WR) || (state == DR);
    assign aaah = (state == FL) || (state == FR);
    assign digging = (state == DL) || (state == DR);

endmodule

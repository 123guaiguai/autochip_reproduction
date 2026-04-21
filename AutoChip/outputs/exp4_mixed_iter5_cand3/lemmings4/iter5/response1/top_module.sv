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

    parameter SPLATTERED = 3'd0;
    parameter WALK_L = 3'd1;
    parameter WALK_R = 3'd2;
    parameter FALL_L = 3'd3;
    parameter FALL_R = 3'd4;
    parameter DIG_L = 3'd5;
    parameter DIG_R = 3'd6;

    reg [2:0] state, next_state;
    reg [5:0] fall_count;
    reg prev_ground;

    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= WALK_L;
            fall_count <= 0;
            prev_ground <= 1;
        end
        else begin
            prev_ground <= ground;
            state <= next_state;
            
            if (state == FALL_L || state == FALL_R) begin
                if (!ground) begin
                    fall_count <= fall_count + 1;
                end
                else begin
                    fall_count <= 0;
                end
            end
            else begin
                fall_count <= 0;
            end
        end
    end

    always @(*) begin
        case (state)
            WALK_L: begin
                if (!ground) begin
                    next_state = FALL_L;
                end
                else if (dig) begin
                    next_state = DIG_L;
                end
                else if (bump_left) begin
                    next_state = WALK_R;
                end
                else begin
                    next_state = WALK_L;
                end
            end
            
            WALK_R: begin
                if (!ground) begin
                    next_state = FALL_R;
                end
                else if (dig) begin
                    next_state = DIG_R;
                end
                else if (bump_right) begin
                    next_state = WALK_L;
                end
                else begin
                    next_state = WALK_R;
                end
            end
            
            FALL_L: begin
                if (ground) begin
                    if (fall_count > 20) begin
                        next_state = SPLATTERED;
                    end
                    else begin
                        next_state = WALK_L;
                    end
                end
                else begin
                    next_state = FALL_L;
                end
            end
            
            FALL_R: begin
                if (ground) begin
                    if (fall_count > 20) begin
                        next_state = SPLATTERED;
                    end
                    else begin
                        next_state = WALK_R;
                    end
                end
                else begin
                    next_state = FALL_R;
                end
            end
            
            DIG_L: begin
                if (!ground) begin
                    next_state = FALL_L;
                end
                else begin
                    next_state = DIG_L;
                end
            end
            
            DIG_R: begin
                if (!ground) begin
                    next_state = FALL_R;
                end
                else begin
                    next_state = DIG_R;
                end
            end
            
            SPLATTERED: begin
                next_state = SPLATTERED;
            end
            
            default: begin
                next_state = WALK_L;
            end
        endcase
    end

    always @(*) begin
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;
        
        case (state)
            WALK_L: walk_left = 1;
            WALK_R: walk_right = 1;
            FALL_L, FALL_R: aaah = 1;
            DIG_L, DIG_R: digging = 1;
            default: ; // SPLATTERED: all outputs remain 0
        endcase
    end

endmodule

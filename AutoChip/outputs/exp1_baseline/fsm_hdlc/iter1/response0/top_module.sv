module top_module (
    input clk,
    input reset,
    input in,
    output disc,
    output flag,
    output err
);

    typedef enum logic [2:0] {IDLE, ONE, TWO, THREE, FOUR, FIVE, SIX, SEVEN} state_t;
    state_t state, next_state;

    // Output assignments
    assign disc = (state == SIX) && (in == 0);  // Discard when 0 follows 0111110
    assign flag = (state == SEVEN) && (in == 0);  // Frame when 0 follows 01111110
    assign err = (state == SEVEN) && (in == 1);  // Error when 1 follows 0111111

    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    always_comb begin
        case (state)
            IDLE: begin
                if (in == 0)
                    next_state = IDLE;
                else
                    next_state = ONE;
            end
            ONE: begin
                if (in == 0)
                    next_state = IDLE;
                else
                    next_state = TWO;
            end
            TWO: begin
                if (in == 0)
                    next_state = IDLE;
                else
                    next_state = THREE;
            end
            THREE: begin
                if (in == 0)
                    next_state = IDLE;
                else
                    next_state = FOUR;
            end
            FOUR: begin
                if (in == 0)
                    next_state = IDLE;
                else
                    next_state = FIVE;
            end
            FIVE: begin
                if (in == 0)
                    next_state = IDLE;
                else
                    next_state = SIX;
            end
            SIX: begin
                if (in == 0)
                    next_state = IDLE;
                else if (in == 1)
                    next_state = SEVEN;
            end
            SEVEN: begin
                if (in == 0)  // Frame detected, return to IDLE
                    next_state = IDLE;
                else if (in == 1)  // Error continues
                    next_state = SEVEN;
            end
            default: next_state = IDLE;
        endcase
    end

endmodule

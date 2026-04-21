module top_module (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

    // Define states for the FSM
    typedef enum reg [3:0] {
        IDLE,
        S1,
        S2,
        S3,
        S4,
        S5,
        DISC,
        FLAG,
        ERR
    } state_t;

    state_t state, next_state;

    // State register with synchronous reset
    always @(posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Next state logic and output assignments
    always @(*) begin
        // Default assignments
        next_state = state;
        disc = 0;
        flag = 0;
        err = 0;

        case (state)
            IDLE: begin
                if (in)
                    next_state = S1;
                else
                    next_state = IDLE;
            end
            S1: begin
                if (in)
                    next_state = S2;
                else
                    next_state = IDLE;
            end
            S2: begin
                if (in)
                    next_state = S3;
                else
                    next_state = IDLE;
            end
            S3: begin
                if (in)
                    next_state = S4;
                else
                    next_state = IDLE;
            end
            S4: begin
                if (in)
                    next_state = S5;
                else
                    next_state = IDLE;
            end
            S5: begin
                if (in)
                    next_state = FLAG;
                else
                    next_state = DISC;
            end
            DISC: begin
                disc = 1;
                if (in)
                    next_state = S1;
                else
                    next_state = IDLE;
            end
            FLAG: begin
                flag = 1;
                if (in)
                    next_state = ERR;
                else
                    next_state = IDLE;
            end
            ERR: begin
                err = 1;
                if (in)
                    next_state = ERR;
                else
                    next_state = IDLE;
            end
        endcase
    end

endmodule

module top_module (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

    // Define the states for the FSM
    typedef enum reg [2:0] {
        IDLE,
        S1,
        S2,
        S3,
        S4,
        S5,
        S6,
        S7
    } state_t;

    state_t state, next_state;

    // State register with synchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
            disc <= 0;
            flag <= 0;
            err <= 0;
        end
        else begin
            state <= next_state;
            // Outputs are asserted for one cycle only
            disc <= (next_state == S5 && in == 0);
            flag <= (next_state == IDLE && state == S6 && !in);
            err <= (next_state == S7) || (state == S6 && in) || (state == S7 && in);
        end
    end

    // State transition logic
    always @(*) begin
        next_state = state;
        
        case (state)
            IDLE: next_state = in ? S1 : IDLE;
            S1:   next_state = in ? S2 : IDLE;
            S2:   next_state = in ? S3 : IDLE;
            S3:   next_state = in ? S4 : IDLE;
            S4:   next_state = in ? S5 : IDLE;
            S5:   next_state = in ? S6 : IDLE;
            S6:   next_state = in ? S7 : IDLE;
            S7:   next_state = in ? S7 : IDLE;
        endcase
    end

endmodule

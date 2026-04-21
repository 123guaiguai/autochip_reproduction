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
        FLAG,
        ERROR
    } state_t;

    state_t state, next_state;

    // State register with synchronous reset
    always @(posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // State transition logic
    always @(*) begin
        case (state)
            IDLE:   next_state = in ? S1 : IDLE;
            S1:     next_state = in ? S2 : IDLE;
            S2:     next_state = in ? S3 : IDLE;
            S3:     next_state = in ? S4 : IDLE;
            S4:     next_state = in ? S5 : IDLE;
            S5:     next_state = in ? FLAG : IDLE;
            FLAG:   next_state = in ? ERROR : IDLE;
            ERROR:  next_state = in ? ERROR : IDLE;
            default: next_state = IDLE;
        endcase
    end

    // Output logic - outputs are registered (Moore machine)
    always @(posedge clk) begin
        if (reset) begin
            disc <= 0;
            flag <= 0;
            err <= 0;
        end
        else begin
            disc <= 0;
            flag <= 0;
            err <= 0;
            
            // Outputs are asserted one cycle after the pattern is detected
            case (state)
                S5: if (!in) disc <= 1;
                FLAG: if (!in) flag <= 1;
                ERROR: err <= 1;
                default: begin
                    disc <= 0;
                    flag <= 0;
                    err <= 0;
                end
            endcase
        end
    end

endmodule

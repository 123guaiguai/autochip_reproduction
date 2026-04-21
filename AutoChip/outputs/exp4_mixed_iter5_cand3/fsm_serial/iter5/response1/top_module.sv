module top_module (
    input clk,
    input in,
    input reset,
    output reg done
);
    // Define states
    typedef enum reg [2:0] {
        IDLE,
        START,
        BIT1,
        BIT2,
        BIT3,
        BIT4,
        BIT5,
        BIT6,
        BIT7,
        BIT8,
        STOP,
        ERROR
    } state_t;

    state_t state, next_state;

    // State register
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // Next state logic and output
    always @(*) begin
        next_state = state;
        done = 0;

        case (state)
            IDLE: begin
                if (~in) next_state = START;  // Start bit detected
            end
            START: begin
                next_state = BIT1;  // First data bit
            end
            BIT1: begin
                next_state = BIT2;
            end
            BIT2: begin
                next_state = BIT3;
            end
            BIT3: begin
                next_state = BIT4;
            end
            BIT4: begin
                next_state = BIT5;
            end
            BIT5: begin
                next_state = BIT6;
            end
            BIT6: begin
                next_state = BIT7;
            end
            BIT7: begin
                next_state = BIT8;
            end
            BIT8: begin
                if (in) 
                    next_state = STOP;  // Valid stop bit
                else
                    next_state = ERROR; // Invalid stop bit
            end
            STOP: begin
                done = 1;
                next_state = IDLE;
            end
            ERROR: begin
                if (in) next_state = IDLE;  // Wait for line to go high
            end
            default: next_state = IDLE;
        endcase
    end
endmodule

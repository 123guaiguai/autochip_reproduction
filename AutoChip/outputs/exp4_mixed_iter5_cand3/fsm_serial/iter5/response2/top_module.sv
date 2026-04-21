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
        DATA,
        STOP,
        ERROR
    } state_t;

    state_t state, next_state;
    reg [3:0] bit_count;

    // State register
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            bit_count <= 0;
            done <= 0;
        end else begin
            state <= next_state;
            if (state == DATA) begin
                if (bit_count == 8) begin
                    bit_count <= 0;
                end else begin
                    bit_count <= bit_count + 1;
                end
            end else begin
                bit_count <= 0;
            end
        end
    end

    // Next state logic
    always @(*) begin
        next_state = state;
        done = 0;

        case (state)
            IDLE: begin
                if (in == 0) begin   // start bit detected
                    next_state = START;
                end
            end
            START: begin
                if (in) begin        // false start, return to IDLE
                    next_state = IDLE;
                end else begin
                    next_state = DATA;
                end
            end
            DATA: begin
                if (bit_count == 8) begin
                    if (in) begin
                        next_state = STOP;
                    end else begin
                        next_state = ERROR;
                    end
                end
            end
            STOP: begin
                done = 1;
                if (in) begin
                    next_state = IDLE;
                end else begin
                    next_state = ERROR;
                end
            end
            ERROR: begin
                if (in) begin
                    next_state = IDLE;
                end
            end
        endcase
    end

endmodule

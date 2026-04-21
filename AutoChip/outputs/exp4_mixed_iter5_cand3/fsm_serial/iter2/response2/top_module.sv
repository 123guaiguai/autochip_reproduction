module top_module (
    input clk,
    input in,
    input reset,
    output reg done
);

    // Define states
    typedef enum reg [3:0] {
        IDLE = 4'b0000,
        START = 4'b0001,
        DATA = 4'b0010,
        STOP = 4'b0011,
        ERROR = 4'b0100
    } state_t;

    state_t state, next_state;
    reg [2:0] bit_count;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
            bit_count <= 3'b000;
            done <= 0;
        end else begin
            state <= next_state;
            if (state == DATA && next_state != DATA) begin
                bit_count <= 3'b000;
                done <= 0;
            end else if (state == DATA) begin
                bit_count <= bit_count + 1;
            end
            done <= (state == DATA && next_state == STOP);
        end
    end

    // Next state logic
    always @(*) begin
        next_state = state;

        case (state)
            IDLE: begin
                if (in == 0) // start bit received
                    next_state = START;
                else
                    next_state = IDLE;
            end
            START: begin
                if (in == 0)
                    next_state = START; // Stay in START state if no transition to DATA
                else
                    next_state = DATA;
            end
            DATA: begin
                if (bit_count == 3'b111) begin // 8 bits received
                    if (in == 1)
                        next_state = STOP;
                    else
                        next_state = ERROR;
                end else begin
                    next_state = DATA; // Continue in DATA state if still receiving bits
                end
            end
            STOP: begin
                if (in == 1)
                    next_state = IDLE;
                else
                    next_state = ERROR;
            end
            ERROR: begin
                if (in == 1)
                    next_state = IDLE;
                else
                    next_state = ERROR; // Stay in ERROR state until a stop bit is detected
            end
        endcase
    end
endmodule

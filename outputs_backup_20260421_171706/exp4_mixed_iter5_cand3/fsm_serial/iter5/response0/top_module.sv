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
    reg [2:0] bit_count;
    reg [7:0] data_shift;

    // State register
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            bit_count <= 3'b0;
            done <= 0;
        end else begin
            state <= next_state;
            if (state == DATA && next_state == DATA)
                bit_count <= bit_count + 1;
            else
                bit_count <= 3'b0;

            if (state == STOP && in)
                done <= 1;
            else
                done <= 0;
        end
    end

    // Next state logic
    always @(*) begin
        case (state)
            IDLE: next_state = in ? IDLE : START;
            START: next_state = DATA;
            DATA: begin
                if (bit_count == 3'b111)
                    next_state = in ? STOP : ERROR;
                else
                    next_state = DATA;
            end
            STOP: next_state = in ? IDLE : ERROR;
            ERROR: next_state = in ? IDLE : ERROR;
            default: next_state = IDLE;
        endcase
    end
endmodule

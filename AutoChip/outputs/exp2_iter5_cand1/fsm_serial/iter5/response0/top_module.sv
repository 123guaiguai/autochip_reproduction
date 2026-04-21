module top_module (
    input clk,
    input in,
    input reset,
    output reg done
);

    // Define states
    typedef enum reg [2:0] {
        IDLE = 3'b000,
        START = 3'b001,
        DATA = 3'b010,
        STOP = 3'b011
    } state_t;

    state_t state, next_state;
    reg [2:0] bit_count; // To count bits received in DATA state

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Next state and bit_count logic
    always @(*) begin
        next_state = state;
        done = 1'b0; // Default value of done
        case (state)
            IDLE: begin
                if (in == 1'b0) // Start bit detected
                    next_state = START;
            end
            START: begin
                next_state = DATA;
                bit_count = 3'b000; // Reset bit count for new byte
            end
            DATA: begin
                if (bit_count == 3'b111) // 8 bits received
                    next_state = STOP;
                else begin
                    next_state = DATA;
                    bit_count = bit_count + 1; // Increment bit count only in DATA state
                end
            end
            STOP: begin
                if (in == 1'b1) begin // Stop bit detected
                    done = 1'b1; // Set done only when stop bit is detected
                    next_state = IDLE;
                end else begin
                    next_state = IDLE; // Wait for next start bit if stop bit not detected
                end
            end
            default: begin
                next_state = IDLE;
            end
        endcase
    end

endmodule
module top_module (
    input clk,
    input in,
    input reset,
    output reg done
);

    // Define states
    typedef enum reg [2:0] {
        IDLE = 3'b000,
        START = 3'b001,
        DATA = 3'b010,
        STOP = 3'b011
    } state_t;

    state_t state, next_state;
    reg [2:0] bit_count; // To count bits received in DATA state

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Next state and bit_count logic
    always @(*) begin
        next_state = state;
        done = 1'b0; // Default value of done
        case (state)
            IDLE: begin
                if (in == 1'b0) // Start bit detected
                    next_state = START;
            end
            START: begin
                next_state = DATA;
                bit_count = 3'b000; // Reset bit count for new byte
            end
            DATA: begin
                if (bit_count == 3'b111) // 8 bits received
                    next_state = STOP;
                else begin
                    next_state = DATA;
                    bit_count = bit_count + 1; // Increment bit count only in DATA state
                end
            end
            STOP: begin
                if (in == 1'b1) begin // Stop bit detected
                    done = 1'b1; // Set done only when stop bit is detected
                    next_state = IDLE;
                end else begin
                    // If we detect a '0' in the STOP state, it means the stop bit was not correctly received
                    // We should stay in the STOP state until we find a '1'
                    next_state = IDLE; // Go back to IDLE to wait for the next start bit
                end
            end
            default: begin
                next_state = IDLE;
            end
        endcase
    end

endmodule

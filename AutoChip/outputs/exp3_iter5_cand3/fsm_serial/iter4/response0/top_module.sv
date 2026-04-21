module top_module (
    input clk,
    input in,
    input reset,
    output done
);
    // Define states
    typedef enum logic [2:0] {
        IDLE = 3'b000,
        START_BIT = 3'b001,
        DATA_BITS = 3'b010,
        STOP_BIT = 3'b011,
        WAIT_FOR_STOP = 3'b100
    } state_t;

    state_t state, next_state;
    logic [2:0] bit_count;
    logic done_reg;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
            bit_count <= 3'b000;
            done_reg <= 1'b0;
        end else begin
            state <= next_state;
            if (state == DATA_BITS && next_state != DATA_BITS) begin
                bit_count <= 3'b000; // Reset bit count when leaving DATA_BITS state
            end else if (state == DATA_BITS) begin
                bit_count <= bit_count + 1;
            end

            // Assert done_reg only when transitioning from STOP_BIT to IDLE with correct stop bit
            if (state == STOP_BIT && next_state == IDLE && in == 1'b1) begin
                done_reg <= 1'b1;
            end else begin
                done_reg <= 1'b0;
            end
        end
    end

    always_comb begin
        next_state = state;
        case (state)
            IDLE: begin
                if (in == 1'b0) begin
                    next_state = START_BIT;
                end
            end
            START_BIT: begin
                next_state = DATA_BITS;
            end
            DATA_BITS: begin
                if (bit_count == 3'b111) begin
                    next_state = STOP_BIT;
                end
            end
            STOP_BIT: begin
                if (in == 1'b1) begin
                    next_state = IDLE;
                end else begin
                    next_state = WAIT_FOR_STOP;
                end
            end
            WAIT_FOR_STOP: begin
                if (in == 1'b1) begin
                    next_state = IDLE;
                end
            end
        endcase
    end

    assign done = done_reg;

endmodule

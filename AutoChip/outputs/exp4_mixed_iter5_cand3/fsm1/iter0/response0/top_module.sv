module top_module (
	input clk,
	input in,
	input areset,
	output reg out
);

// Define states using parameters for better readability
parameter STATE_B = 1'b0;
parameter STATE_A = 1'b1;

// Declare a state register
reg state, next_state;

// State register update
always @(posedge clk or posedge areset) begin
    if (areset)
        state <= STATE_B; // Asynchronously reset to state B
    else
        state <= next_state; // Update state on clock edge
end

// Next state logic
always @(*) begin
    case (state)
        STATE_B:
            if (in == 0)
                next_state = STATE_A;
            else
                next_state = STATE_B;
        STATE_A:
            if (in == 0)
                next_state = STATE_B;
            else
                next_state = STATE_A;
        default:
            next_state = STATE_B; // Default to state B
    endcase
end

// Output logic
assign out = state; // Output the current state

endmodule

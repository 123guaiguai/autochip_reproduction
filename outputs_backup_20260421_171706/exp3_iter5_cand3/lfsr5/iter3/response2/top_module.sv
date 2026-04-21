module top_module(
    input clk,
    input reset,
    output reg [4:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset)
        q <= 5'b00001; // Reset to 00001 as specified
    else begin
        // Calculate the next state of the LFSR
        reg feedback;
        feedback = q[4] ^ q[2]; // XOR of the taps (bit positions 5 and 3)
        q <= {q[3:0], feedback}; // Shift the bits and add the feedback to the least significant bit
    end
end

endmodule
module tb_top_module();
    reg clk;
    reg reset;
    wire [4:0] q;

    top_module uut (
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    initial begin
        // Initialize Inputs
        clk = 0;
        reset = 1;

        // Wait 100 ns for global reset to finish
        #100;

        // Apply test vector
        reset = 0;

        // Simulate for multiple clock cycles to observe the shifting pattern
        #1000;

        // Finish simulation
        $finish;
    end

    always #10 clk = ~clk;

    // Monitor output q
    initial begin
        $monitor("At time %t, q = %b", $time, q);
        // Ensure the correct behavior by checking known LFSR sequences if necessary
    end

endmodule

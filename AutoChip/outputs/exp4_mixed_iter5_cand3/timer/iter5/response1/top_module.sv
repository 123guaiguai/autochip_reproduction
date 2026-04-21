module top_module(
    input clk,
    input load,
    input [9:0] data,
    output reg tc
);
    reg [9:0] counter;

    always @(posedge clk) begin
        if (load) begin
            counter <= data;
            tc <= (data == 10'b0); // Assert tc immediately if loading 0
        end else begin
            if (counter > 0) begin
                counter <= counter - 1;
                tc <= (counter - 1 == 10'b0); // Assert tc when about to reach 0
            end else begin
                counter <= 0; // Keep at zero
                tc <= 1; // Maintain tc assertion
            end
        end
    end
endmodule

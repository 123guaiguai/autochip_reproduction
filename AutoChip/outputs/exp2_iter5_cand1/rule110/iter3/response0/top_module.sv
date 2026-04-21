module top_module(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

always @(posedge clk) begin
    if (load) begin
        q <= data;
    end else begin
        reg [512:0] q_extended;
        q_extended[511:0] = q;
        q_extended[512] = 1'b0;
        q_extended[0] = 1'b0;

        // Update the first cell
        case ({1'b0, q_extended[0], q_extended[1]})
            3'b011: q[0] <= 1'b1;
            3'b010: q[0] <= 1'b1;
            3'b001: q[0] <= 1'b1;
            3'b000: q[0] <= 1'b0;
        endcase

        // Update the last cell
        case ({q_extended[510], q_extended[511], 1'b0})
            3'b110: q[511] <= 1'b1;
            3'b101: q[511] <= 1'b1;
            3'b011: q[511] <= 1'b1;
            3'b010: q[511] <= 1'b1;
            3'b001: q[511] <= 1'b0;
            3'b000: q[511] <= 1'b0;
        endcase

        // Update the internal cells
        for (integer i = 1; i < 511; i = i + 1) begin
            case ({q_extended[i-1], q_extended[i], q_extended[i+1]})
                3'b111: q[i] <= 1'b0;
                3'b110: q[i] <= 1'b1;
                3'b101: q[i] <= 1'b1;
                3'b100: q[i] <= 1'b0;
                3'b011: q[i] <= 1'b1;
                3'b010: q[i] <= 1'b1;
                3'b001: q[i] <= 1'b1;
                3'b000: q[i] <= 1'b0;
            endcase
        end
    end
end

endmodule

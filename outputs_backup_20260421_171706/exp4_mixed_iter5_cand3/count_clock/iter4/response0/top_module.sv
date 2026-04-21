module top_module(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q);

    always @(posedge clk) begin
        if (load) begin
            q <= data;
        end else begin
            // Boundary conditions (q[-1] and q[512] are 0)
            q[0] <= (q[511] & q[0] & ~q[1]) |  // 1 1 0 -> 1
                    (q[511] & ~q[0] & q[1]) |  // 1 0 1 -> 1
                    (~q[511] & q[0] & q[1]) |  // 0 1 1 -> 1
                    (~q[511] & q[0] & ~q[1]) | // 0 1 0 -> 1
                    (~q[511] & ~q[0] & q[1]);  // 0 0 1 -> 1
            
            // Internal cells
            for (integer i = 1; i < 511; i = i + 1) begin
                case ({q[i-1], q[i], q[i+1]})
                    3'b111: q[i] <= 0;
                    3'b110: q[i] <= 1;
                    3'b101: q[i] <= 1;
                    3'b100: q[i] <= 0;
                    3'b011: q[i] <= 1;
                    3'b010: q[i] <= 1;
                    3'b001: q[i] <= 1;
                    3'b000: q[i] <= 0;
                endcase
            end
            
            // Boundary condition for last cell
            case ({q[510], q[511], 1'b0})
                3'b111: q[511] <= 0;
                3'b110: q[511] <= 1;
                3'b101: q[511] <= 1;
                3'b100: q[511] <= 0;
                3'b011: q[511] <= 1;
                3'b010: q[511] <= 1;
                3'b001: q[511] <= 1;
                3'b000: q[511] <= 0;
            endcase
        end
    end

endmodule

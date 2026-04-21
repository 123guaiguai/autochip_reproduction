module top_module(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q);

    always @(posedge clk) begin
        if (load) begin
            q <= data;
        end else begin
            reg [511:0] next_q;
            
            // Left boundary (q[-1] is 0)
            case ({1'b0, q[0], q[1]})
                3'b011: next_q[0] = 1;
                3'b010: next_q[0] = 1;
                3'b001: next_q[0] = 1;
                default: next_q[0] = 0;
            endcase

            // Middle cells
            for (integer i = 1; i < 511; i = i + 1) begin
                case ({q[i-1], q[i], q[i+1]})
                    3'b110, 3'b101, 3'b011, 3'b010, 3'b001: next_q[i] = 1;
                    default: next_q[i] = 0;
                endcase
            end

            // Right boundary (q[512] is 0)
            case ({q[510], q[511], 1'b0})
                3'b110, 3'b101, 3'b011, 3'b010, 3'b001: next_q[511] = 1;
                default: next_q[511] = 0;
            endcase

            q <= next_q;
        end
    end

endmodule

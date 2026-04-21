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
            // Left boundary (q[-1] is 0)
            q[0] <= (~0     & q[0] & q[1])     ? 0 :
                    (~0     & q[0] & ~q[1])    ? 1 :
                    (~0     & ~q[0] & q[1])    ? 1 :
                    (~0     & ~q[0] & ~q[1])   ? 0 :
                    (0      & q[0] & q[1])     ? 1 :
                    (0      & q[0] & ~q[1])    ? 1 :
                    (0      & ~q[0] & q[1])    ? 1 :
                    0; // (0 & ~q[0] & ~q[1])

            // Internal cells
            for (integer i = 1; i < 511; i = i + 1) begin
                q[i] <= (q[i-1] & q[i] & q[i+1])     ? 0 :
                        (q[i-1] & q[i] & ~q[i+1])    ? 1 :
                        (q[i-1] & ~q[i] & q[i+1])    ? 1 :
                        (q[i-1] & ~q[i] & ~q[i+1])   ? 0 :
                        (~q[i-1] & q[i] & q[i+1])    ? 1 :
                        (~q[i-1] & q[i] & ~q[i+1])   ? 1 :
                        (~q[i-1] & ~q[i] & q[i+1])   ? 1 :
                        0; // (~q[i-1] & ~q[i] & ~q[i+1])
            end

            // Right boundary (q[512] is 0)
            q[511] <= (q[510] & q[511] & ~0)     ? 1 :
                      (q[510] & ~q[511] & ~0)    ? 0 :
                      (~q[510] & q[511] & ~0)    ? 1 :
                      (~q[510] & ~q[511] & ~0)   ? 0;
        end
    end

endmodule

module top_module(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

    wire [511:0] next_q;
    
    // Compute next state for all cells
    assign next_q[0] = ~q[511] & q[0] ? 1'b1 :  // 0 1 X cases
                      q[511] & q[0] ? ~q[1] :   // 1 1 X cases
                      ~q[0] & q[1];             // X 0 1 cases
    
    genvar i;
    generate
        for (i = 1; i < 511; i = i + 1) begin : rule110
            assign next_q[i] = ~q[i-1] & q[i] ? 1'b1 :  // 0 1 X cases
                             q[i-1] & q[i] ? ~q[i+1] :  // 1 1 X cases
                             ~q[i] & q[i+1];           // X 0 1 cases
        end
    endgenerate
    
    assign next_q[511] = ~q[510] & q[511] ? 1'b1 :  // 0 1 X with right neighbor=0
                        q[510] & q[511] ? 1'b0 :    // 1 1 X with right neighbor=0
                        1'b0;                       // X 0 0
    
    always @(posedge clk) begin
        if (load) begin
            q <= data;
        end else begin
            q <= next_q;
        end
    end

endmodule

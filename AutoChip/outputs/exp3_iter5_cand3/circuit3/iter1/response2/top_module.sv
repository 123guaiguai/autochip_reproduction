module top_module (
    input a, 
    input b, 
    input c, 
    input d,
    output reg q
);

always @(*) begin
    q = (b & d) | (a & b & c) | (a & ~b & ~c & d) | (a & ~b & c);
end

endmodule

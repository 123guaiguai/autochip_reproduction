module top_module (
	input a, 
	input b, 
	input c, 
	input d,
	output reg q
);
always @(*) begin
    // Count the number of 1s among a, b, c, and d
    int count;
    count = a + b + c + d;
    // Set q to 1 if the count is 2 or more, otherwise set it to 0
    if (count >= 2)
        q = 1;
    else
        q = 0;
end
endmodule

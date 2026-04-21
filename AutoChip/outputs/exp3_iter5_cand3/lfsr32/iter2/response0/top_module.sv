module top_module(
	input clk,
	input reset,
	output reg [31:0] q
);

always @(posedge clk or posedge reset) begin
	if (reset) begin
		q <= 32'h1;
	end else begin
		// Calculate the new bit to be shifted in
		reg new_bit;
		new_bit = q[31] ^ q[21] ^ q[1] ^ q[0];
		
		// Shift the register and insert the new bit
		q <= {q[30:0], new_bit};
	end
end

endmodule

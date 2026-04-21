module top_module(
	input clk,
	input areset,
	input load,
	input ena,
	input [3:0] data,
	output reg [3:0] q
);

always @(posedge clk or posedge areset) begin
	if (areset) begin
		q <= 4'b0000; // Asynchronous reset, set q to 0
	end else begin
		if (load) begin
			q <= data; // Load data into the shift register
		end else if (ena) begin
			q <= {1'b0, q[3:1]}; // Right shift q, q[3] becomes 0, q[0] is shifted out
		end
	end
end

endmodule

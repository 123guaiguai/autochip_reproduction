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
			tc <= 0;
		end else if (counter > 0) begin
			counter <= counter - 1;
			tc <= 0; // Reset tc while counting
		end else begin
			// If counter is 0, assert tc
			tc <= 1;
		end
	end
endmodule

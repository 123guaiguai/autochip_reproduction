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
		end else if (!tc && counter > 0) begin
			counter <= counter - 1;
			if (counter == 1) begin
				tc <= 1; // Assert tc when counter reaches 1 (next cycle it will be 0)
			end
		end
	end
endmodule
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
		end else if (counter == 0) begin
			tc <= 1; // Ensure tc is asserted when counter reaches 0
		end
	end
endmodule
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
		end else begin
			if (counter > 0) begin
				counter <= counter - 1;
			end else begin
				tc <= 1; // Assert tc when counter reaches 0
			end
		end
	end
endmodule

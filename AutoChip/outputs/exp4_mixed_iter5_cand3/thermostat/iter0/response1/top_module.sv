module top_module(
	input mode,
	input too_cold, 
	input too_hot,
	input fan_on,
	output reg heater,
	output reg aircon,
	output reg fan
);
	always @(*) begin
		heater = 0;
		aircon = 0;
		fan = fan_on; // Fan is on if fan_on is requested
		
		if (mode == 1) begin // Heating mode
			if (too_cold) begin
				heater = 1;
				fan = 1; // Turn on fan when heater is on
			end
		end else if (mode == 0) begin // Cooling mode
			if (too_hot) begin
				aircon = 1;
				fan = 1; // Turn on fan when air con is on
			end
		end
	end
endmodule

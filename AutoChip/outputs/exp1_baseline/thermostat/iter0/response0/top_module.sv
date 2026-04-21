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
	// Initialize outputs to 0
	heater = 0;
	aircon = 0;
	fan = 0;
	
	// Determine heater and aircon states based on mode and temperature conditions
	if (mode == 1) begin // Heating mode
		if (too_cold) begin
			heater = 1;
			fan = 1; // Turn fan on when heater is on
		end
	end else begin // Cooling mode
		if (too_hot) begin
			aircon = 1;
			fan = 1; // Turn fan on when aircon is on
		end
	end
	
	// Turn fan on if user requests, independent of heater and aircon
	if (fan_on)
		fan = 1;
end

endmodule

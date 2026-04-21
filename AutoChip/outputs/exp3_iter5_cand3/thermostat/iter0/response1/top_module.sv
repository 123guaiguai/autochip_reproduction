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

	// Check for heating mode
	if (mode == 1 && too_cold == 1) begin
		heater = 1;
		fan = 1;
	end
	// Check for cooling mode
	else if (mode == 0 && too_hot == 1) begin
		aircon = 1;
		fan = 1;
	end

	// Fan can be turned on by user even if heater and aircon are off
	if (fan_on == 1) begin
		fan = 1;
	end
end

endmodule

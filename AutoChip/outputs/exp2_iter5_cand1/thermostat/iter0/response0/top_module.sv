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
	fan = 0;

	if (mode == 1) begin // Heating mode
		if (too_cold) begin
			heater = 1;
			fan = 1;
		end
	end else if (mode == 0) begin // Cooling mode
		if (too_hot) begin
			aircon = 1;
			fan = 1;
		end
	end

	// Fan can be on independently if requested
	if (fan_on)
		fan = 1;
end

endmodule

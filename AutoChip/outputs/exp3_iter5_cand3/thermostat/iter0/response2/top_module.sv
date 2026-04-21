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

    // Logic for heater, aircon and fan
    if (mode == 1) begin // Heating mode
        if (too_cold) begin
            heater = 1;
            fan = 1; // Turn on fan when heater is on
        end
    end else if (mode == 0) begin // Cooling mode
        if (too_hot) begin
            aircon = 1;
            fan = 1; // Turn on fan when aircon is on
        end
    end

    // Fan can be on independently of heater or aircon
    if (fan_on) begin
        fan = 1;
    end
end

endmodule

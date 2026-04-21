module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [7:0] hh,
	output reg [7:0] mm,
	output reg [7:0] ss
);

// Internal registers to hold the time
reg [3:0] sec = 0; // seconds 0-9
reg [3:0] sec_ten = 0; // seconds 0-5
reg [3:0] min = 0; // minutes 0-9
reg [3:0] min_ten = 0; // minutes 0-5
reg [3:0] hour = 0; // hours 0-9
reg [3:0] hour_ten = 0; // hours 0-1

always @(posedge clk or posedge reset) begin
	if (reset) begin
		pm <= 0;
		sec <= 0; sec_ten <= 0;
		min <= 0; min_ten <= 0;
		hour <= 0; hour_ten <= 0;
	end else if (ena) begin
		// Increment seconds
		if (sec == 9) begin
			sec <= 0;
			if (sec_ten == 5) begin
				sec_ten <= 0;
				// Increment minutes
				if (min == 9) begin
					min <= 0;
					if (min_ten == 5) begin
						min_ten <= 0;
						// Increment hours
						if (hour == 9) begin
							hour <= 0;
							if (hour_ten == 1) begin
								hour_ten <= 0;
								if (pm == 1) begin
									pm <= 0;
								end else begin
									pm <= 1;
								end
								hour <= 1; // Set hour to 1 after 12
							end else begin
								hour_ten <= 1;
							end
						end else begin
							hour <= hour + 1;
						end
					end else begin
						min_ten <= min_ten + 1;
					end
				end else begin
					min <= min + 1;
				end
			end else begin
				sec_ten <= sec_ten + 1;
			end
		end else begin
			sec <= sec + 1;
		end
	end
end

// Assign outputs
assign ss = {sec_ten, sec};
assign mm = {min_ten, min};
assign hh = {hour_ten, hour};

endmodule

module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh [1:0],
	output reg [3:0] mm [1:0],
	output reg [3:0] ss [1:0]
);

reg [3:0] hh_bcd, mm_bcd, ss_bcd;

assign hh = {hh_bcd, hh[1:0]};
assign mm = {mm_bcd, mm[1:0]};
assign ss = {ss_bcd, ss[1:0]};

always @(posedge clk) begin
	if (reset) begin
		hh_bcd <= 4'b0001; // 1 in BCD (for 12 hour format, we'll represent 12 as 0001 for logic simplicity)
		hh[1:0] <= 2'b00;  // 2 in BCD (12)
		mm_bcd <= 4'b0000; // 0 in BCD
		mm[1:0] <= 2'b00;  // 0 in BCD
		ss_bcd <= 4'b0000; // 0 in BCD
		ss[1:0] <= 2'b00;  // 0 in BCD
		pm <= 1'b0; // AM
	end else if (ena) begin
		if (ss_bcd == 4'b1001) begin // 9 in BCD
			if (ss[1:0] == 2'b01) begin // 99 in BCD
				ss_bcd <= 4'b0000; // Reset to 00 in BCD
				ss[1:0] <= 2'b00;
				if (mm_bcd == 4'b1001) begin // 9 in BCD
					if (mm[1:0] == 2'b01) begin // 99 in BCD
						mm_bcd <= 4'b0000; // Reset to 00 in BCD
						mm[1:0] <= 2'b00;
						if (hh_bcd == 4'b1001) begin // 9 in BCD
							if (hh[1:0] == 2'b00) begin // 12 in 12-hour format
								hh_bcd <= 4'b0001; // Reset to 1 in BCD (for 12 hour format)
								hh[1:0] <= 2'b00;
								pm <= ~pm; // Toggle AM/PM
							end else begin
								hh_bcd <= hh_bcd + 4'b0001; // Increment in BCD
							end
						end else begin
							hh[1:0] <= hh[1:0] + 2'b01; // Increment in BCD
							if (hh[1:0] > 2'b01) begin // Reset to 00 if value is invalid BCD
								hh[1:0] <= 2'b00;
							end
						end
					end else begin
						mm_bcd <= mm_bcd + 4'b0001; // Increment in BCD
					end
				end else begin
					mm[1:0] <= mm[1:0] + 2'b01; // Increment in BCD
					if (mm[1:0] > 2'b01) begin // Reset to 00 if value is invalid BCD
						mm[1:0] <= 2'b00;
					end
				end
			end else begin
				ss[1:0] <= ss[1:0] + 2'b01; // Increment in BCD
				if (ss[1:0] > 2'b01) begin // Reset to 00 if value is invalid BCD
					ss[1:0] <= 2'b00;
				end
			end
		end else begin
			ss_bcd <= ss_bcd + 4'b0001; // Increment in BCD
		end
	end
end

endmodule

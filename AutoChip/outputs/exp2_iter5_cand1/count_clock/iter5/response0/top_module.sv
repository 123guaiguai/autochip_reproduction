module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh,
	output reg [3:0] mm,
	output reg [3:0] ss);

reg [3:0] hh_tens;
reg [3:0] mm_tens;
reg [3:0] ss_tens;

always @(posedge clk or posedge reset) begin
	if (reset) begin
		pm <= 0;
		hh_tens <= 0;
		hh <= 1;
		mm_tens <= 0;
		mm <= 0;
		ss_tens <= 0;
		ss <= 0;
	end else if (ena) begin
		if (ss == 9) begin
			ss <= 0;
			if (ss_tens == 5) begin
				ss_tens <= 0;
				if (mm == 9) begin
					mm <= 0;
					if (mm_tens == 5) begin
						mm_tens <= 0;
						if (hh == 9) begin
							hh <= 0;
							if (hh_tens == 1) begin
								hh_tens <= 0;
								pm <= ~pm;
							end else begin
								hh_tens <= hh_tens + 1;
							end
						end else begin
							hh <= hh + 1;
						end
					end else begin
						mm_tens <= mm_tens + 1;
					end
				end else begin
					mm <= mm + 1;
				end
			end else begin
				ss_tens <= ss_tens + 1;
			end
		end else begin
			ss <= ss + 1;
		end
	end
end

endmodule

module top_module(
	input clk,
	input reset,
	input ena,
	output reg pm,
	output reg [3:0] hh_msb,
	output reg [3:0] hh_lsb,
	output reg [3:0] mm_msb,
	output reg [3:0] mm_lsb,
	output reg [3:0] ss_msb,
	output reg [3:0] ss_lsb
);

reg [3:0] ss_temp, mm_temp, hh_temp;

always @(posedge clk) begin
	if (reset) begin
		hh_temp <= 4'd1;
		hh_msb <= 4'd0;
		hh_lsb <= 4'd2; // 12 in BCD
		mm_temp <= 4'd0;
		mm_msb <= 4'd0;
		mm_lsb <= 4'd0;
		ss_temp <= 4'd0;
		ss_msb <= 4'd0;
		ss_lsb <= 4'd0;
		pm <= 1'b0;
	end else if (ena) begin
		if (ss_temp == 4'd9 && ss_lsb == 4'd9) begin
			ss_temp <= 4'd0;
			ss_lsb <= 4'd0;
			if (mm_temp == 4'd5 && mm_lsb == 4'd9) begin
				mm_temp <= 4'd0;
				mm_lsb <= 4'd0;
				if (hh_temp == 4'd1 && hh_lsb == 4'd2) begin
					hh_temp <= 4'd0;
					hh_lsb <= 4'd1; // 1 in BCD
					pm <= ~pm; // Toggle AM/PM
				end else begin
					if (hh_temp == 4'd1 && hh_lsb == 4'd1) begin // 11 in BCD
						hh_temp <= 4'd1;
						hh_lsb <= 4'd2; // 12 in BCD
					end else if (hh_lsb == 4'd9) begin
						hh_temp <= hh_temp + 1'b1;
						hh_lsb <= 4'd0;
					end else begin
						hh_lsb <= hh_lsb + 1'b1;
					end
				end
			end else if (mm_lsb == 4'd9) begin
				mm_temp <= mm_temp + 1'b1;
				mm_lsb <= 4'd0;
			end else begin
				mm_lsb <= mm_lsb + 1'b1;
			end
		end else if (ss_lsb == 4'd9) begin
			ss_temp <= ss_temp + 1'b1;
			ss_lsb <= 4'd0;
		end else begin
			ss_lsb <= ss_lsb + 1'b1;
		end
	end
end

assign hh_msb = hh_temp;
assign hh_lsb = hh_lsb;
assign mm_msb = mm_temp;
assign mm_lsb = mm_lsb;
assign ss_msb = ss_temp;
assign ss_lsb = ss_lsb;

endmodule

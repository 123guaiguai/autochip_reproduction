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
            tc <= 0;
        end else begin
            tc <= 1; // Assert tc when counter reaches 0 and keep it asserted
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
            tc <= 0;
        end else begin
            tc <= 1; // Assert tc when counter reaches 0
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
            end
            tc <= (counter == 1); // Set tc to 1 when counter will reach 0 in the next cycle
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
            end
            tc <= (counter == 0); // Set tc to 1 when counter reaches 0
        end
    end
endmodule

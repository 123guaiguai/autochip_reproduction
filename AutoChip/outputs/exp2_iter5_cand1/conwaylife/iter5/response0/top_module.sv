module top_module(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q);

reg [255:0] q_next;

// Function to count neighbors of a cell in the toroidal grid
function integer count_neighbors;
    input [255:0] grid;
    input integer x;
    input integer y;
    integer count;
    integer i, j;
begin
    count = 0;
    for (i = -1; i <= 1; i = i + 1) begin
        for (j = -1; j <= 1; j = j + 1) begin
            if (i == 0 && j == 0) continue; // Skip the cell itself
            count = count + grid[(((y + i) % 16 + 16) % 16) * 16 + (((x + j) % 16 + 16) % 16)];
        end
    end
    count_neighbors = count;
end
endfunction

always @(posedge clk) begin
    if (load) begin
        q <= data;
    end else begin
        q <= q_next;
    end
end

always @(posedge clk) begin
    integer x, y;
    for (y = 0; y < 16; y = y + 1) begin
        for (x = 0; x < 16; x = x + 1) begin
            integer neighbors;
            neighbors = count_neighbors(q, x, y);
            if (neighbors == 2) begin
                q_next[y * 16 + x] <= q[y * 16 + x]; // State does not change
            end else if (neighbors == 3) begin
                q_next[y * 16 + x] <= 1; // Cell becomes alive
            end else begin
                q_next[y * 16 + x] <= 0; // Cell becomes dead
            end
        end
    end
end

endmodule

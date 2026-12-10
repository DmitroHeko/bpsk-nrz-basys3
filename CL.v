module CL(
    input  wire signed [7:0] data,
    input  wire clk, input wire rst, input wire load_en,
    output reg  signed [10:0] sum
);
    reg signed [10:0] next_sum;
    always @(*) begin
        if (load_en) next_sum = data;           // restart with first sample of a new bit
        else         next_sum = sum + data;     // accumulate
    end
    always @(posedge clk) begin
        if (rst) sum <= 11'sd0;
        else     sum <= next_sum;
    end
endmodule

module Detector(
    input  wire clk, input wire rst,
    input  wire signed [7:0] data,
    output reg  bit_out
);
    wire load_en;                       // generated inside by the counter
    wire signed [10:0] sum;

    caunterr u_caunterr (.clk(clk), .rst(rst), .load_en(load_en));
    CL u_cl (.data(data), .clk(clk), .rst(rst), .load_en(load_en), .sum(sum));

    always @(posedge clk) begin
        if (rst)          bit_out <= 1'b0;
        else if (load_en) bit_out <= (sum > 0);     // z > 0 -> bit 1
    end
endmodule

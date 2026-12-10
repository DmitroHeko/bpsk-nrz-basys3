module Maper(
    input  wire clk, input wire rst, input wire data,
    output wire signed [1:0] out
);
    wire load_en;
    set u_set (.data(data), .out(out), .load_en(load_en), .clk(clk), .rst(rst));
    caunterr u_caunterr (.clk(clk), .rst(rst), .load_en(load_en));
endmodule

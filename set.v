module set(
    input wire clk, input wire rst, input wire data, input wire load_en,
    output reg signed [1:0] out
);
    always @(posedge clk) begin
        if (rst)          out <= 2'sd0;
        else if (load_en) out <= data ? 2'sd1 : -2'sd1;   // bit 1 -> +1, bit 0 -> -1
    end
endmodule

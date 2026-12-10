module caunterr(
    input wire clk, input wire rst,
    output reg load_en
);
    reg [2:0] caunt;
    always @(posedge clk) begin
        if (rst) begin
            caunt   <= 3'd0;
            load_en <= 1'b0;
        end else if (caunt == 3'd7) begin
            caunt   <= 3'd0;
            load_en <= 1'b1;        // one pulse every 8 clock cycles
        end else begin
            caunt   <= caunt + 1'b1;
            load_en <= 1'b0;
        end
    end
endmodule

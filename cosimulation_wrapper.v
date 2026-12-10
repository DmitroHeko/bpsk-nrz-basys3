module cosimulation_wrapper(
    input  wire              clk,
    input  wire              rst,
    // transmitter
    input  wire              tx_bit_in,
    output wire signed [1:0] tx_sym,
    // receiver
    input  wire signed [7:0] rx_data,
    output wire              rx_bit
);
    Maper    u_tx (.clk(clk), .rst(rst), .data(tx_bit_in), .out(tx_sym));
    Detector u_rx (.clk(clk), .rst(rst), .data(rx_data),   .bit_out(rx_bit));
endmodule

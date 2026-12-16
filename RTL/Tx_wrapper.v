module Tx_wrapper(
    input clk,
    input rst_n,
    input Tx_start,
    input [10:0] Tx_data,
    output Tx_busy,
    output [14:0] Tx_link_out
);

wire [1:0] frame_sel;
wire get_data;

Tx_fsm fsm (.clk(clk), 
            .rst_n(rst_n),
            .Tx_start(Tx_start),
            .Tx_busy(Tx_busy), 
            .frame_sel(frame_sel), 
            .Tx_data(Tx_data), 
            .get_data(get_data));

Tx_framing framing (.clk(clk), 
                    .rst_n(rst_n), 
                    .Tx_data(Tx_data), 
                    .get_data(get_data),
                    .frame_sel(frame_sel), 
                    .Tx_link_out(Tx_link_out));                     
endmodule
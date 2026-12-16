`include "Tx_wrapper.v"
`include "Tx_fsm.v"
`include "Tx_framing.v"
`include "Rx_wrapper.v"
`include "Rx_fsm.sv"
`include "parity_checker.v"
`include "parity_gen.v"


module Transceiver(
    input clk,
    input rst_n,
    //tx
    input Tx_start,
    input [10:0] Tx_data,
    output Tx_busy,
    output [14:0] Tx_link_out,
    //rx
    input [14:0] Rx_link_in,
    output [10:0] Rx_data,
    output Rx_valid,
    output Rx_error
);

  Tx_wrapper Tx_dut (.clk(clk),
         .rst_n(rst_n),
         .Tx_start(Tx_start),
         .Tx_busy(Tx_busy),
         .Tx_data(Tx_data),
         .Tx_link_out(Tx_link_out));
 
 Rx_wrapper Rx_dut (
        .clk(clk),
        .rst_n(rst_n),
        .Rx_link_in(Rx_link_in),
        .Rx_data(Rx_data),
        .Rx_valid(Rx_valid),
        .Rx_error(Rx_error)
    );    
endmodule
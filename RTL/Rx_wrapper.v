module Rx_wrapper(
    input            clk,
    input            rst_n,
    input  [14:0]    Rx_link_in,

    output [10:0]    Rx_data,
    output           Rx_valid,
    output           Rx_error
); 
    wire [3:0] Rx_parity;
    wire parity_match;

    parity_gen Rx_parity_gen (
        .d_in(Rx_link_in[14:4]),
        .parity(Rx_parity)
    );

    // assign parity_match = ((Rx_parity^Rx_link_in[3:0]) == 4'b0)?  1'b1 : 1'b0;

    parity_checker syndrome_check (
        .data_1(Rx_parity),
        .data_2(Rx_link_in[3:0]),
        .match(parity_match)
    );

    Rx_fsm Rx_fsm (
    .clk(clk),
    .rst_n(rst_n),
    .Rx_link_in(Rx_link_in),
    .Parity_match(parity_match),

    .Rx_data(Rx_data),
    .Rx_valid(Rx_valid),
    .Rx_error(Rx_error)
);      

endmodule //Rx_wrapper
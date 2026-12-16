module Tx_framing(
     input clk,
     input rst_n,
     input get_data,
     input [10:0] Tx_data,
     input [1:0] frame_sel,
     output reg [14:0] Tx_link_out
);

localparam [1:0] Tx_IDLE = 2'b00, Tx_HDR = 2'b01, Tx_PAYLOAD = 2'b10;
localparam [10:0] HDR = 11'h7EB;

reg [10:0] PAYLOAD;
wire [3:0] HDR_par, PAYLOAD_par;

parity_gen hdr (.d_in(HDR), .parity(HDR_par));
parity_gen payload (.d_in(PAYLOAD), .parity(PAYLOAD_par));

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        PAYLOAD = 11'h000;
    end
    else if (get_data) begin
        PAYLOAD = Tx_data;
    end
end

always @(*) begin
    case (frame_sel)
        Tx_HDR: Tx_link_out = {HDR, HDR_par};
        Tx_PAYLOAD: Tx_link_out = {PAYLOAD, PAYLOAD_par};
        default: Tx_link_out = 15'h0000; 
    endcase
end
    
endmodule
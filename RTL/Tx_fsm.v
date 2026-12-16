module Tx_fsm(
   input clk,
   input rst_n,
   input Tx_start,
   input [10:0] Tx_data,
   output Tx_busy,
   output [1:0] frame_sel,
   output get_data
);

localparam [1:0] Tx_IDLE = 2'b00, Tx_HDR = 2'b01, Tx_PAYLOAD = 2'b10;
localparam [10:0] HDR = 11'h7EB;

reg [1:0] cs, ns;

assign Tx_busy = (cs != Tx_IDLE);
assign frame_sel = cs; //mux
assign get_data  = (cs == Tx_IDLE || cs == Tx_PAYLOAD) && Tx_start; //condition to get data

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) cs <= Tx_IDLE;
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
    Tx_IDLE: begin
        if (Tx_start) ns = Tx_HDR;
        else begin
            ns = Tx_IDLE;
        end
    end

    Tx_HDR:begin
        ns = Tx_PAYLOAD;
    end

    Tx_PAYLOAD: begin
         if (Tx_start) ns = Tx_HDR;
        else begin
            ns = Tx_IDLE;
        end
    end

    default: ns = Tx_IDLE;    
    endcase
end
endmodule
typedef enum { MONITOR, DATA } name;
module Rx_fsm (
    input            clk,
    input            rst_n,
    input  [14:0]    Rx_link_in,
    input            Parity_match,

    output reg [10:0]    Rx_data,
    output reg          Rx_valid,
    output reg          Rx_error
);  
    reg cs , ns;
    reg HDR_det;
    reg HDR_correct;

    assign HDR_det = (Rx_link_in !=  15'b0)? 1'b1 : 1'b0;
    assign HDR_correct = (Rx_link_in[14:4] == 11'h7EB)? 1'b1 : 1'b0; 
    always @(posedge clk or negedge rst_n ) begin
        if (~rst_n) begin
            cs <= MONITOR;
        end else begin
            cs <= ns;
        end
    end

    always @(*) begin
        case (cs)
            MONITOR: begin
                if (Parity_match & HDR_correct) ns = DATA;
                else ns = MONITOR;
            end 
            DATA: begin
                ns = MONITOR;
            end
            default: begin
                ns = MONITOR;
            end 
        endcase
    end

    always @(posedge clk or negedge rst_n) begin
        if (~rst_n) begin
            Rx_data <= {11{1'b0}};
            Rx_valid <= 1'b0;
            Rx_error <= 1'b0;
        end else begin
            case (cs)
                MONITOR: begin
                    Rx_valid <= (Parity_match & HDR_correct)? 1'b1: 1'b0; 
                    Rx_data<= {11{1'b0}};
                    Rx_error<= (HDR_det & ~((Parity_match & HDR_correct)) )? 1'b1: 1'b0;
                end 
                DATA: begin
                    Rx_data<= Rx_link_in[14:4];
                    Rx_valid<=Parity_match;
                    Rx_error<=~Parity_match;
                end
                default: begin
                    Rx_data<= {11{1'b0}};
                    Rx_valid<= 1'b0;
                    Rx_error<=1'b0;
                end 
            endcase
        end
        
    end



endmodule //Rx
module parity_checker (
    input [3:0] data_1,
    input [3:0] data_2,

    output match
);

   assign match = ((data_1^data_2) == 4'b0)?  1'b1 : 1'b0;
        
    

endmodule //parity_checker
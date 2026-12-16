module parity_gen(
input [10:0] d_in,
output [3:0] parity
);
    assign parity[3] = d_in[0] ^ d_in[1] ^ d_in[2] ^ d_in[4] ^ d_in[6] ^ d_in[7] ^ d_in[10] ;
    assign parity[2] = d_in[2] ^ d_in[3] ^ d_in[4] ^ d_in[5] ^ d_in[7] ^ d_in[9] ^ d_in[10] ;
    assign parity[1] = d_in[1] ^ d_in[2] ^ d_in[3] ^ d_in[4] ^ d_in[6] ^ d_in[8] ^ d_in[9]  ;
    assign parity[0] = d_in[0] ^ d_in[1] ^ d_in[2] ^ d_in[3] ^ d_in[5] ^ d_in[7] ^ d_in[8]  ;

endmodule
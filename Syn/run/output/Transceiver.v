
module Tx_fsm ( clk, rst_n, Tx_start, Tx_busy, frame_sel, get_data );
  output [1:0] frame_sel;
  input clk, rst_n, Tx_start;
  output Tx_busy, get_data;
  wire   ns_0_, n1, n2, n4, n3, n6;

  DFFR_X1 cs_reg_0_ ( .D(ns_0_), .CK(clk), .RN(rst_n), .Q(frame_sel[0]), .QN(
        n6) );
  DFFR_X1 cs_reg_1_ ( .D(n1), .CK(clk), .RN(rst_n), .Q(frame_sel[1]), .QN(n2)
         );
  INV_X1 U3 ( .A(n3), .ZN(get_data) );
  INV_X1 U4 ( .A(ns_0_), .ZN(n3) );
  INV_X1 U5 ( .A(n4), .ZN(n1) );
  AND2_X1 U6 ( .A1(Tx_start), .A2(n6), .ZN(ns_0_) );
  NAND2_X1 U7 ( .A1(frame_sel[0]), .A2(n2), .ZN(n4) );
  NAND2_X1 U8 ( .A1(n4), .A2(n2), .ZN(Tx_busy) );
endmodule


module parity_gen_1 ( d_in, parity );
  input [10:0] d_in;
  output [3:0] parity;
  wire   n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28;

  XOR2_X1 U3 ( .A(n28), .B(n27), .Z(parity[3]) );
  XOR2_X1 U4 ( .A(d_in[10]), .B(n26), .Z(n27) );
  XOR2_X1 U5 ( .A(n25), .B(n24), .Z(parity[2]) );
  XOR2_X1 U6 ( .A(n23), .B(n22), .Z(n24) );
  XOR2_X1 U7 ( .A(d_in[2]), .B(d_in[10]), .Z(n22) );
  XOR2_X1 U8 ( .A(d_in[4]), .B(n21), .Z(n25) );
  XOR2_X1 U9 ( .A(d_in[9]), .B(d_in[7]), .Z(n21) );
  XOR2_X1 U10 ( .A(n20), .B(n19), .Z(parity[1]) );
  XOR2_X1 U11 ( .A(n18), .B(n28), .Z(n19) );
  XOR2_X1 U12 ( .A(d_in[4]), .B(d_in[6]), .Z(n28) );
  XOR2_X1 U13 ( .A(d_in[3]), .B(n17), .Z(n20) );
  XOR2_X1 U14 ( .A(d_in[9]), .B(d_in[8]), .Z(n17) );
  XOR2_X1 U15 ( .A(n23), .B(n16), .Z(parity[0]) );
  XOR2_X1 U16 ( .A(d_in[8]), .B(n26), .Z(n16) );
  XOR2_X1 U17 ( .A(d_in[2]), .B(d_in[1]), .Z(n18) );
  XOR2_X1 U18 ( .A(d_in[3]), .B(d_in[5]), .Z(n23) );
  XNOR2_X1 U1 ( .A(n15), .B(n18), .ZN(n26) );
  XNOR2_X1 U2 ( .A(d_in[7]), .B(d_in[0]), .ZN(n15) );
endmodule


module parity_gen_2 ( d_in, parity );
  input [10:0] d_in;
  output [3:0] parity;
  wire   n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28;

  XOR2_X1 U3 ( .A(n28), .B(n27), .Z(parity[3]) );
  XOR2_X1 U4 ( .A(d_in[10]), .B(n26), .Z(n27) );
  XOR2_X1 U5 ( .A(n25), .B(n24), .Z(parity[2]) );
  XOR2_X1 U6 ( .A(n23), .B(n22), .Z(n24) );
  XOR2_X1 U7 ( .A(d_in[2]), .B(d_in[10]), .Z(n22) );
  XOR2_X1 U8 ( .A(d_in[4]), .B(n21), .Z(n25) );
  XOR2_X1 U9 ( .A(d_in[9]), .B(d_in[7]), .Z(n21) );
  XOR2_X1 U10 ( .A(n20), .B(n19), .Z(parity[1]) );
  XOR2_X1 U11 ( .A(n18), .B(n28), .Z(n19) );
  XOR2_X1 U12 ( .A(d_in[4]), .B(d_in[6]), .Z(n28) );
  XOR2_X1 U13 ( .A(d_in[3]), .B(n17), .Z(n20) );
  XOR2_X1 U14 ( .A(d_in[9]), .B(d_in[8]), .Z(n17) );
  XOR2_X1 U15 ( .A(n23), .B(n16), .Z(parity[0]) );
  XOR2_X1 U16 ( .A(d_in[8]), .B(n26), .Z(n16) );
  XOR2_X1 U17 ( .A(d_in[2]), .B(d_in[1]), .Z(n18) );
  XOR2_X1 U18 ( .A(d_in[3]), .B(d_in[5]), .Z(n23) );
  XNOR2_X1 U1 ( .A(n15), .B(n18), .ZN(n26) );
  XNOR2_X1 U2 ( .A(d_in[7]), .B(d_in[0]), .ZN(n15) );
endmodule


module Tx_framing ( clk, rst_n, get_data, Tx_data, frame_sel, Tx_link_out );
  input [10:0] Tx_data;
  input [1:0] frame_sel;
  output [14:0] Tx_link_out;
  input clk, rst_n, get_data;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43;
  wire   [3:0] HDR_par;
  wire   [10:0] PAYLOAD;
  wire   [3:0] PAYLOAD_par;

  parity_gen_2 hdr ( .d_in({1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b0, 1'b1, 
        1'b0, 1'b1, 1'b1}), .parity(HDR_par) );
  parity_gen_1 payload ( .d_in(PAYLOAD), .parity(PAYLOAD_par) );
  DFFR_X1 PAYLOAD_reg_10_ ( .D(n42), .CK(clk), .RN(rst_n), .Q(PAYLOAD[10]), 
        .QN(n31) );
  DFFR_X1 PAYLOAD_reg_9_ ( .D(n41), .CK(clk), .RN(rst_n), .Q(PAYLOAD[9]), .QN(
        n30) );
  DFFR_X1 PAYLOAD_reg_8_ ( .D(n40), .CK(clk), .RN(rst_n), .Q(PAYLOAD[8]), .QN(
        n29) );
  DFFR_X1 PAYLOAD_reg_7_ ( .D(n39), .CK(clk), .RN(rst_n), .Q(PAYLOAD[7]), .QN(
        n28) );
  DFFR_X1 PAYLOAD_reg_6_ ( .D(n38), .CK(clk), .RN(rst_n), .Q(PAYLOAD[6]), .QN(
        n27) );
  DFFR_X1 PAYLOAD_reg_5_ ( .D(n37), .CK(clk), .RN(rst_n), .Q(PAYLOAD[5]), .QN(
        n26) );
  DFFR_X1 PAYLOAD_reg_4_ ( .D(n36), .CK(clk), .RN(rst_n), .Q(PAYLOAD[4]), .QN(
        n25) );
  DFFR_X1 PAYLOAD_reg_3_ ( .D(n35), .CK(clk), .RN(rst_n), .Q(PAYLOAD[3]), .QN(
        n24) );
  DFFR_X1 PAYLOAD_reg_2_ ( .D(n34), .CK(clk), .RN(rst_n), .Q(PAYLOAD[2]), .QN(
        n23) );
  DFFR_X1 PAYLOAD_reg_1_ ( .D(n33), .CK(clk), .RN(rst_n), .Q(PAYLOAD[1]), .QN(
        n22) );
  DFFR_X1 PAYLOAD_reg_0_ ( .D(n32), .CK(clk), .RN(rst_n), .Q(PAYLOAD[0]), .QN(
        n21) );
  OAI21_X1 U3 ( .B1(n21), .B2(get_data), .A(n1), .ZN(n32) );
  NAND2_X1 U4 ( .A1(get_data), .A2(Tx_data[0]), .ZN(n1) );
  OAI21_X1 U5 ( .B1(n22), .B2(get_data), .A(n2), .ZN(n33) );
  NAND2_X1 U6 ( .A1(Tx_data[1]), .A2(get_data), .ZN(n2) );
  OAI21_X1 U7 ( .B1(n23), .B2(get_data), .A(n3), .ZN(n34) );
  NAND2_X1 U8 ( .A1(Tx_data[2]), .A2(get_data), .ZN(n3) );
  OAI21_X1 U9 ( .B1(n24), .B2(get_data), .A(n4), .ZN(n35) );
  NAND2_X1 U10 ( .A1(Tx_data[3]), .A2(get_data), .ZN(n4) );
  OAI21_X1 U11 ( .B1(n25), .B2(n43), .A(n5), .ZN(n36) );
  NAND2_X1 U12 ( .A1(Tx_data[4]), .A2(get_data), .ZN(n5) );
  OAI21_X1 U13 ( .B1(n26), .B2(n43), .A(n6), .ZN(n37) );
  NAND2_X1 U14 ( .A1(Tx_data[5]), .A2(get_data), .ZN(n6) );
  OAI21_X1 U15 ( .B1(n27), .B2(n43), .A(n7), .ZN(n38) );
  NAND2_X1 U16 ( .A1(Tx_data[6]), .A2(get_data), .ZN(n7) );
  OAI21_X1 U17 ( .B1(n28), .B2(n43), .A(n8), .ZN(n39) );
  NAND2_X1 U18 ( .A1(Tx_data[7]), .A2(get_data), .ZN(n8) );
  OAI21_X1 U19 ( .B1(n29), .B2(n43), .A(n9), .ZN(n40) );
  NAND2_X1 U20 ( .A1(Tx_data[8]), .A2(get_data), .ZN(n9) );
  OAI21_X1 U21 ( .B1(n30), .B2(n43), .A(n10), .ZN(n41) );
  NAND2_X1 U22 ( .A1(Tx_data[9]), .A2(get_data), .ZN(n10) );
  OAI21_X1 U23 ( .B1(n31), .B2(n43), .A(n11), .ZN(n42) );
  NAND2_X1 U24 ( .A1(Tx_data[10]), .A2(get_data), .ZN(n11) );
  INV_X1 U25 ( .A(n12), .ZN(Tx_link_out[0]) );
  AOI22_X1 U26 ( .A1(HDR_par[0]), .A2(n13), .B1(PAYLOAD_par[0]), .B2(n14), 
        .ZN(n12) );
  INV_X1 U27 ( .A(n15), .ZN(Tx_link_out[1]) );
  AOI22_X1 U28 ( .A1(HDR_par[1]), .A2(n13), .B1(PAYLOAD_par[1]), .B2(n14), 
        .ZN(n15) );
  INV_X1 U29 ( .A(n16), .ZN(Tx_link_out[2]) );
  AOI22_X1 U30 ( .A1(HDR_par[2]), .A2(n13), .B1(PAYLOAD_par[2]), .B2(n14), 
        .ZN(n16) );
  INV_X1 U31 ( .A(n17), .ZN(Tx_link_out[3]) );
  AOI22_X1 U32 ( .A1(HDR_par[3]), .A2(n13), .B1(PAYLOAD_par[3]), .B2(n14), 
        .ZN(n17) );
  INV_X1 U33 ( .A(n18), .ZN(n14) );
  OAI21_X1 U34 ( .B1(n31), .B2(n18), .A(n19), .ZN(Tx_link_out[14]) );
  OAI21_X1 U35 ( .B1(n30), .B2(n18), .A(n19), .ZN(Tx_link_out[13]) );
  OAI21_X1 U36 ( .B1(n29), .B2(n18), .A(n19), .ZN(Tx_link_out[12]) );
  OAI21_X1 U37 ( .B1(n28), .B2(n18), .A(n19), .ZN(Tx_link_out[11]) );
  OAI21_X1 U38 ( .B1(n27), .B2(n18), .A(n19), .ZN(Tx_link_out[10]) );
  OAI21_X1 U39 ( .B1(n26), .B2(n18), .A(n19), .ZN(Tx_link_out[9]) );
  OAI21_X1 U40 ( .B1(n24), .B2(n18), .A(n19), .ZN(Tx_link_out[7]) );
  OAI21_X1 U41 ( .B1(n22), .B2(n18), .A(n19), .ZN(Tx_link_out[5]) );
  OAI21_X1 U42 ( .B1(n21), .B2(n18), .A(n19), .ZN(Tx_link_out[4]) );
  INV_X1 U43 ( .A(n13), .ZN(n19) );
  NOR2_X1 U44 ( .A1(n20), .A2(frame_sel[1]), .ZN(n13) );
  NOR2_X1 U45 ( .A1(n25), .A2(n18), .ZN(Tx_link_out[8]) );
  NOR2_X1 U46 ( .A1(n23), .A2(n18), .ZN(Tx_link_out[6]) );
  INV_X1 U48 ( .A(frame_sel[0]), .ZN(n20) );
  BUF_X1 U47 ( .A(get_data), .Z(n43) );
  NAND2_X1 U49 ( .A1(frame_sel[1]), .A2(n20), .ZN(n18) );
endmodule


module Tx_wrapper ( clk, rst_n, Tx_start, Tx_data, Tx_busy, Tx_link_out );
  input [10:0] Tx_data;
  output [14:0] Tx_link_out;
  input clk, rst_n, Tx_start;
  output Tx_busy;
  wire   get_data;
  wire   [1:0] frame_sel;

  Tx_fsm fsm ( .clk(clk), .rst_n(rst_n), .Tx_start(Tx_start), .Tx_busy(Tx_busy), .frame_sel(frame_sel), .get_data(get_data) );
  Tx_framing framing ( .clk(clk), .rst_n(rst_n), .get_data(get_data), 
        .Tx_data(Tx_data), .frame_sel(frame_sel), .Tx_link_out(Tx_link_out) );
endmodule


module parity_gen_0 ( d_in, parity );
  input [10:0] d_in;
  output [3:0] parity;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;

  XOR2_X1 U3 ( .A(n1), .B(n2), .Z(parity[3]) );
  XOR2_X1 U4 ( .A(n3), .B(d_in[10]), .Z(n2) );
  XOR2_X1 U5 ( .A(n4), .B(n5), .Z(parity[2]) );
  XOR2_X1 U6 ( .A(n6), .B(n7), .Z(n5) );
  XOR2_X1 U7 ( .A(d_in[2]), .B(d_in[10]), .Z(n7) );
  XOR2_X1 U8 ( .A(d_in[4]), .B(n8), .Z(n4) );
  XOR2_X1 U9 ( .A(d_in[9]), .B(d_in[7]), .Z(n8) );
  XOR2_X1 U10 ( .A(n9), .B(n10), .Z(parity[1]) );
  XOR2_X1 U11 ( .A(n11), .B(n1), .Z(n10) );
  XOR2_X1 U12 ( .A(d_in[4]), .B(d_in[6]), .Z(n1) );
  XOR2_X1 U13 ( .A(d_in[3]), .B(n12), .Z(n9) );
  XOR2_X1 U14 ( .A(d_in[9]), .B(d_in[8]), .Z(n12) );
  XOR2_X1 U15 ( .A(n6), .B(n13), .Z(parity[0]) );
  XOR2_X1 U16 ( .A(d_in[8]), .B(n3), .Z(n13) );
  XOR2_X1 U17 ( .A(d_in[2]), .B(d_in[1]), .Z(n11) );
  XOR2_X1 U18 ( .A(d_in[3]), .B(d_in[5]), .Z(n6) );
  XNOR2_X1 U1 ( .A(d_in[7]), .B(d_in[0]), .ZN(n14) );
  XNOR2_X1 U2 ( .A(n14), .B(n11), .ZN(n3) );
endmodule


module parity_checker ( data_1, data_2, match );
  input [3:0] data_1;
  input [3:0] data_2;
  output match;
  wire   n1, n2, n3, n4;

  AND4_X1 U1 ( .A1(n1), .A2(n2), .A3(n3), .A4(n4), .ZN(match) );
  XNOR2_X1 U2 ( .A(data_2[0]), .B(data_1[0]), .ZN(n1) );
  XNOR2_X1 U3 ( .A(data_2[1]), .B(data_1[1]), .ZN(n2) );
  XNOR2_X1 U4 ( .A(data_2[2]), .B(data_1[2]), .ZN(n3) );
  XNOR2_X1 U5 ( .A(data_2[3]), .B(data_1[3]), .ZN(n4) );
endmodule


module Rx_fsm ( clk, rst_n, Rx_link_in, Parity_match, Rx_data, Rx_valid, 
        Rx_error );
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n, Parity_match;
  output Rx_valid, Rx_error;
  wire   cs, ns, N8, N11, N12, N13, N14, N16, N17, N18, N20, n5, n6, n7, n80,
         n9, n10, n110, n120, n130, n140, n15, n160, n170, n180, n19, n1, n2,
         n3, n4, n200;

  DFFR_X1 cs_reg ( .D(ns), .CK(clk), .RN(rst_n), .Q(cs), .QN(n5) );
  DFFR_X1 Rx_error_reg ( .D(N20), .CK(clk), .RN(rst_n), .Q(Rx_error) );
  DFFR_X1 Rx_data_reg_9_ ( .D(N18), .CK(clk), .RN(rst_n), .Q(Rx_data[9]) );
  DFFR_X1 Rx_data_reg_8_ ( .D(N17), .CK(clk), .RN(rst_n), .Q(Rx_data[8]) );
  DFFR_X1 Rx_data_reg_7_ ( .D(N16), .CK(clk), .RN(rst_n), .Q(Rx_data[7]) );
  DFFR_X1 Rx_data_reg_5_ ( .D(N14), .CK(clk), .RN(rst_n), .Q(Rx_data[5]) );
  DFFR_X1 Rx_data_reg_4_ ( .D(N13), .CK(clk), .RN(rst_n), .Q(Rx_data[4]) );
  DFFR_X1 Rx_data_reg_3_ ( .D(N12), .CK(clk), .RN(rst_n), .Q(Rx_data[3]) );
  DFFR_X1 Rx_data_reg_2_ ( .D(N11), .CK(clk), .RN(rst_n), .Q(Rx_data[2]) );
  DFFR_X1 Rx_valid_reg ( .D(N8), .CK(clk), .RN(rst_n), .Q(Rx_valid) );
  DFFR_X1 Rx_data_reg_6_ ( .D(n4), .CK(clk), .RN(rst_n), .Q(Rx_data[6]) );
  DFFR_X1 Rx_data_reg_1_ ( .D(n3), .CK(clk), .RN(rst_n), .Q(Rx_data[1]) );
  DFFR_X1 Rx_data_reg_0_ ( .D(n2), .CK(clk), .RN(rst_n), .Q(Rx_data[0]) );
  DFFR_X1 Rx_data_reg_10_ ( .D(n1), .CK(clk), .RN(rst_n), .Q(Rx_data[10]) );
  AND2_X1 U3 ( .A1(Rx_link_in[14]), .A2(cs), .ZN(n1) );
  AND2_X1 U4 ( .A1(Rx_link_in[4]), .A2(cs), .ZN(n2) );
  AND2_X1 U5 ( .A1(Rx_link_in[5]), .A2(cs), .ZN(n3) );
  AND2_X1 U6 ( .A1(Rx_link_in[10]), .A2(cs), .ZN(n4) );
  NOR4_X1 U7 ( .A1(Rx_link_in[9]), .A2(Rx_link_in[8]), .A3(Rx_link_in[7]), 
        .A4(Rx_link_in[6]), .ZN(n160) );
  NOR4_X1 U8 ( .A1(Rx_link_in[1]), .A2(Rx_link_in[14]), .A3(Rx_link_in[13]), 
        .A4(Rx_link_in[12]), .ZN(n140) );
  NOR3_X1 U9 ( .A1(n80), .A2(n6), .A3(n9), .ZN(n170) );
  NOR4_X1 U10 ( .A1(n19), .A2(n7), .A3(Rx_link_in[8]), .A4(Rx_link_in[6]), 
        .ZN(n180) );
  INV_X1 U11 ( .A(Rx_link_in[5]), .ZN(n80) );
  AND4_X1 U12 ( .A1(n130), .A2(n140), .A3(n15), .A4(n160), .ZN(n120) );
  NOR3_X1 U13 ( .A1(Rx_link_in[0]), .A2(Rx_link_in[11]), .A3(Rx_link_in[10]), 
        .ZN(n130) );
  NOR4_X1 U14 ( .A1(Rx_link_in[5]), .A2(Rx_link_in[4]), .A3(Rx_link_in[3]), 
        .A4(Rx_link_in[2]), .ZN(n15) );
  NOR3_X1 U15 ( .A1(n10), .A2(cs), .A3(n110), .ZN(ns) );
  NAND3_X1 U16 ( .A1(Rx_link_in[12]), .A2(Rx_link_in[11]), .A3(Rx_link_in[13]), 
        .ZN(n19) );
  AND2_X1 U17 ( .A1(cs), .A2(Rx_link_in[6]), .ZN(N11) );
  AND2_X1 U18 ( .A1(cs), .A2(Rx_link_in[8]), .ZN(N13) );
  INV_X1 U19 ( .A(Rx_link_in[14]), .ZN(n6) );
  INV_X1 U20 ( .A(Rx_link_in[4]), .ZN(n9) );
  INV_X1 U21 ( .A(Rx_link_in[10]), .ZN(n7) );
  AND2_X1 U22 ( .A1(Rx_link_in[7]), .A2(cs), .ZN(N12) );
  AND2_X1 U23 ( .A1(Rx_link_in[9]), .A2(cs), .ZN(N14) );
  AND2_X1 U24 ( .A1(Rx_link_in[11]), .A2(cs), .ZN(N16) );
  AND2_X1 U25 ( .A1(Rx_link_in[12]), .A2(cs), .ZN(N17) );
  AND2_X1 U26 ( .A1(Rx_link_in[13]), .A2(cs), .ZN(N18) );
  AND2_X1 U27 ( .A1(n110), .A2(n5), .ZN(n200) );
  NOR2_X1 U28 ( .A1(n200), .A2(n10), .ZN(N8) );
  NAND4_X1 U29 ( .A1(Rx_link_in[9]), .A2(Rx_link_in[7]), .A3(n170), .A4(n180), 
        .ZN(n110) );
  OAI22_X1 U30 ( .A1(Parity_match), .A2(n5), .B1(N8), .B2(n120), .ZN(N20) );
  INV_X1 U31 ( .A(Parity_match), .ZN(n10) );
endmodule


module Rx_wrapper ( clk, rst_n, Rx_link_in, Rx_data, Rx_valid, Rx_error );
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n;
  output Rx_valid, Rx_error;
  wire   parity_match;
  wire   [3:0] Rx_parity;

  parity_gen_0 Rx_parity_gen ( .d_in(Rx_link_in[14:4]), .parity(Rx_parity) );
  parity_checker syndrome_check ( .data_1(Rx_parity), .data_2(Rx_link_in[3:0]), 
        .match(parity_match) );
  Rx_fsm Rx_fsm ( .clk(clk), .rst_n(rst_n), .Rx_link_in(Rx_link_in), 
        .Parity_match(parity_match), .Rx_data(Rx_data), .Rx_valid(Rx_valid), 
        .Rx_error(Rx_error) );
endmodule


module Transceiver ( clk, rst_n, Tx_start, Tx_data, Tx_busy, Tx_link_out, 
        Rx_link_in, Rx_data, Rx_valid, Rx_error );
  input [10:0] Tx_data;
  output [14:0] Tx_link_out;
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n, Tx_start;
  output Tx_busy, Rx_valid, Rx_error;


  Tx_wrapper Tx_dut ( .clk(clk), .rst_n(rst_n), .Tx_start(Tx_start), .Tx_data(
        Tx_data), .Tx_busy(Tx_busy), .Tx_link_out(Tx_link_out) );
  Rx_wrapper Rx_dut ( .clk(clk), .rst_n(rst_n), .Rx_link_in(Rx_link_in), 
        .Rx_data(Rx_data), .Rx_valid(Rx_valid), .Rx_error(Rx_error) );
endmodule


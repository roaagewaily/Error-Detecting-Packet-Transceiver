
module SNPS_CLOCK_GATE_HIGH_Tx_framing ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  CLKGATETST_X1 latch ( .CK(CLK), .E(EN), .SE(TE), .GCK(ENCLK) );
endmodule


module Transceiver ( clk, rst_n, Tx_start, Tx_data, Tx_busy, Tx_link_out, 
        Rx_link_in, Rx_data, Rx_valid, Rx_error );
  input [10:0] Tx_data;
  output [14:0] Tx_link_out;
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n, Tx_start;
  output Tx_busy, Rx_valid, Rx_error;
  wire   Tx_dut_get_data, Tx_dut_framing_net17171, Tx_dut_framing_PAYLOAD_0_,
         Tx_dut_framing_PAYLOAD_1_, Tx_dut_framing_PAYLOAD_5_,
         Rx_dut_Rx_fsm_N20, Rx_dut_Rx_fsm_N19, Rx_dut_Rx_fsm_N8,
         Rx_dut_Rx_fsm_ns, Rx_dut_Rx_fsm_cs, n11, n15, n16, n17, n19, n20, n21,
         n22, n23, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98,
         n99, n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124, n125, n126, n127, n128, n129, n130, n131, n132,
         n133, n134, n135, n136, n137, n138, n139, n140, n141, n142, n143,
         n144, n145, n146, n147, n148, n149, n150, n151, n152, n153, n154,
         n155, n156, n157, n158;
  wire   [1:0] Tx_dut_frame_sel;

  SNPS_CLOCK_GATE_HIGH_Tx_framing Tx_dut_framing_clk_gate_PAYLOAD_reg ( .CLK(
        clk), .EN(Tx_dut_get_data), .ENCLK(Tx_dut_framing_net17171), .TE(1'b0)
         );
  DFFR_X1 Tx_dut_fsm_cs_reg_0_ ( .D(Tx_dut_get_data), .CK(clk), .RN(rst_n), 
        .Q(Tx_dut_frame_sel[0]), .QN(n97) );
  DFFS_X1 Tx_dut_fsm_cs_reg_1_ ( .D(n11), .CK(clk), .SN(rst_n), .Q(n98), .QN(
        Tx_dut_frame_sel[1]) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_0_ ( .D(Tx_data[0]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .Q(Tx_dut_framing_PAYLOAD_0_), 
        .QN(n99) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_1_ ( .D(Tx_data[1]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .Q(Tx_dut_framing_PAYLOAD_1_), 
        .QN(n100) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_2_ ( .D(Tx_data[2]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n15) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_3_ ( .D(Tx_data[3]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n16) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_4_ ( .D(Tx_data[4]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n17) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_5_ ( .D(Tx_data[5]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .Q(Tx_dut_framing_PAYLOAD_5_), 
        .QN(n101) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_6_ ( .D(Tx_data[6]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n19) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_7_ ( .D(Tx_data[7]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n20) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_8_ ( .D(Tx_data[8]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n21) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_9_ ( .D(Tx_data[9]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n22) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_10_ ( .D(Tx_data[10]), .CK(
        Tx_dut_framing_net17171), .RN(rst_n), .QN(n23) );
  DFFR_X1 Rx_dut_Rx_fsm_cs_reg ( .D(Rx_dut_Rx_fsm_ns), .CK(clk), .RN(rst_n), 
        .Q(Rx_dut_Rx_fsm_cs), .QN(n102) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_10_ ( .D(Rx_dut_Rx_fsm_N19), .CK(clk), 
        .RN(rst_n), .Q(Rx_data[10]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_valid_reg ( .D(Rx_dut_Rx_fsm_N8), .CK(clk), .RN(
        rst_n), .Q(Rx_valid) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_error_reg ( .D(Rx_dut_Rx_fsm_N20), .CK(clk), .RN(
        rst_n), .Q(Rx_error) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_0_ ( .D(n96), .CK(clk), .RN(rst_n), .Q(
        Rx_data[0]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_1_ ( .D(n95), .CK(clk), .RN(rst_n), .Q(
        Rx_data[1]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_6_ ( .D(n94), .CK(clk), .RN(rst_n), .Q(
        Rx_data[6]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_5_ ( .D(n93), .CK(clk), .RN(rst_n), .Q(
        Rx_data[5]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_2_ ( .D(n92), .CK(clk), .RN(rst_n), .Q(
        Rx_data[2]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_7_ ( .D(n91), .CK(clk), .RN(rst_n), .Q(
        Rx_data[7]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_8_ ( .D(n90), .CK(clk), .RN(rst_n), .Q(
        Rx_data[8]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_9_ ( .D(n89), .CK(clk), .RN(rst_n), .Q(
        Rx_data[9]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_4_ ( .D(n88), .CK(clk), .RN(rst_n), .Q(
        Rx_data[4]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_3_ ( .D(n87), .CK(clk), .RN(rst_n), .Q(
        Rx_data[3]) );
  XOR2_X1 U95 ( .A(Rx_link_in[11]), .B(Rx_link_in[13]), .Z(n109) );
  XNOR2_X1 U96 ( .A(Rx_link_in[7]), .B(Rx_link_in[9]), .ZN(n125) );
  AND2_X1 U97 ( .A1(Rx_link_in[7]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n87) );
  AND2_X1 U98 ( .A1(Rx_link_in[8]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n88) );
  AND2_X1 U99 ( .A1(Rx_link_in[13]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n89) );
  AND2_X1 U100 ( .A1(Rx_link_in[12]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n90) );
  AND2_X1 U101 ( .A1(Rx_link_in[11]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n91) );
  AND2_X1 U102 ( .A1(Rx_link_in[6]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n92) );
  AND2_X1 U103 ( .A1(Rx_link_in[9]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n93) );
  AND2_X1 U104 ( .A1(Rx_link_in[10]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n94) );
  AND2_X1 U105 ( .A1(Rx_link_in[5]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n95) );
  AND2_X1 U106 ( .A1(Rx_link_in[4]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n96) );
  NAND2_X1 U107 ( .A1(Tx_dut_frame_sel[0]), .A2(n98), .ZN(n11) );
  NAND2_X1 U108 ( .A1(Tx_dut_frame_sel[1]), .A2(n97), .ZN(n158) );
  INV_X1 U109 ( .A(Rx_link_in[14]), .ZN(n111) );
  NOR2_X1 U110 ( .A1(n111), .A2(n102), .ZN(Rx_dut_Rx_fsm_N19) );
  NAND2_X1 U111 ( .A1(Rx_link_in[11]), .A2(Rx_link_in[4]), .ZN(n105) );
  NAND4_X1 U112 ( .A1(Rx_link_in[14]), .A2(Rx_link_in[13]), .A3(Rx_link_in[10]), .A4(Rx_link_in[12]), .ZN(n103) );
  NOR4_X1 U113 ( .A1(Rx_link_in[8]), .A2(Rx_link_in[6]), .A3(n105), .A4(n103), 
        .ZN(n104) );
  NAND4_X1 U114 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[9]), .A3(Rx_link_in[5]), 
        .A4(n104), .ZN(n138) );
  OAI21_X1 U115 ( .B1(Rx_link_in[11]), .B2(Rx_link_in[4]), .A(n105), .ZN(n106)
         );
  XOR2_X1 U116 ( .A(Rx_link_in[6]), .B(Rx_link_in[5]), .Z(n118) );
  XOR2_X1 U117 ( .A(n106), .B(n118), .Z(n131) );
  XNOR2_X1 U118 ( .A(Rx_link_in[8]), .B(Rx_link_in[10]), .ZN(n122) );
  XNOR2_X1 U119 ( .A(n111), .B(n122), .ZN(n107) );
  XNOR2_X1 U120 ( .A(n107), .B(Rx_link_in[3]), .ZN(n127) );
  NOR2_X1 U121 ( .A1(Rx_link_in[12]), .A2(Rx_link_in[0]), .ZN(n135) );
  AOI21_X1 U122 ( .B1(Rx_link_in[0]), .B2(Rx_link_in[12]), .A(n135), .ZN(n108)
         );
  XNOR2_X1 U123 ( .A(n108), .B(n125), .ZN(n126) );
  AND2_X1 U124 ( .A1(n127), .A2(n126), .ZN(n130) );
  XOR2_X1 U125 ( .A(n109), .B(Rx_link_in[2]), .Z(n114) );
  INV_X1 U126 ( .A(Rx_link_in[8]), .ZN(n110) );
  AOI22_X1 U127 ( .A1(Rx_link_in[8]), .A2(Rx_link_in[14]), .B1(n111), .B2(n110), .ZN(n112) );
  XNOR2_X1 U128 ( .A(n112), .B(Rx_link_in[6]), .ZN(n113) );
  XNOR2_X1 U129 ( .A(n114), .B(n113), .ZN(n124) );
  INV_X1 U130 ( .A(Rx_link_in[12]), .ZN(n116) );
  INV_X1 U131 ( .A(Rx_link_in[7]), .ZN(n115) );
  AOI22_X1 U132 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[12]), .B1(n116), .B2(n115), .ZN(n117) );
  XOR2_X1 U133 ( .A(Rx_link_in[1]), .B(n117), .Z(n120) );
  XNOR2_X1 U134 ( .A(Rx_link_in[13]), .B(n118), .ZN(n119) );
  XNOR2_X1 U135 ( .A(n120), .B(n119), .ZN(n123) );
  OAI22_X1 U136 ( .A1(n125), .A2(n124), .B1(n122), .B2(n123), .ZN(n121) );
  AOI221_X1 U137 ( .B1(n125), .B2(n124), .C1(n123), .C2(n122), .A(n121), .ZN(
        n129) );
  OAI21_X1 U138 ( .B1(n127), .B2(n126), .A(n131), .ZN(n128) );
  OAI211_X1 U139 ( .C1(n131), .C2(n130), .A(n129), .B(n128), .ZN(n139) );
  AOI21_X1 U140 ( .B1(n102), .B2(n138), .A(n139), .ZN(Rx_dut_Rx_fsm_N8) );
  NOR2_X1 U141 ( .A1(Rx_link_in[11]), .A2(Rx_link_in[4]), .ZN(n134) );
  NOR4_X1 U142 ( .A1(Rx_link_in[8]), .A2(Rx_link_in[6]), .A3(Rx_link_in[10]), 
        .A4(Rx_link_in[3]), .ZN(n133) );
  NOR4_X1 U143 ( .A1(Rx_link_in[14]), .A2(Rx_link_in[2]), .A3(Rx_link_in[13]), 
        .A4(Rx_link_in[5]), .ZN(n132) );
  NAND4_X1 U144 ( .A1(n135), .A2(n134), .A3(n133), .A4(n132), .ZN(n136) );
  NOR4_X1 U145 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[9]), .A3(Rx_link_in[1]), 
        .A4(n136), .ZN(n137) );
  NOR2_X1 U146 ( .A1(Rx_dut_Rx_fsm_N8), .A2(n137), .ZN(Rx_dut_Rx_fsm_N20) );
  NOR3_X1 U147 ( .A1(Rx_dut_Rx_fsm_cs), .A2(n139), .A3(n138), .ZN(
        Rx_dut_Rx_fsm_ns) );
  NAND2_X1 U148 ( .A1(n97), .A2(n98), .ZN(Tx_busy) );
  AND2_X1 U149 ( .A1(Tx_start), .A2(n97), .ZN(Tx_dut_get_data) );
  XNOR2_X1 U150 ( .A(n15), .B(Tx_dut_framing_PAYLOAD_1_), .ZN(n143) );
  XNOR2_X1 U151 ( .A(n20), .B(Tx_dut_framing_PAYLOAD_0_), .ZN(n155) );
  XNOR2_X1 U152 ( .A(n16), .B(Tx_dut_framing_PAYLOAD_5_), .ZN(n151) );
  XOR2_X1 U153 ( .A(n21), .B(n151), .Z(n140) );
  XNOR2_X1 U154 ( .A(n155), .B(n140), .ZN(n142) );
  NOR2_X1 U155 ( .A1(n143), .A2(n142), .ZN(n141) );
  AOI211_X1 U156 ( .C1(n143), .C2(n142), .A(n158), .B(n141), .ZN(
        Tx_link_out[0]) );
  OAI21_X1 U157 ( .B1(n19), .B2(n158), .A(n11), .ZN(Tx_link_out[10]) );
  OAI21_X1 U158 ( .B1(n20), .B2(n158), .A(n11), .ZN(Tx_link_out[11]) );
  OAI21_X1 U159 ( .B1(n21), .B2(n158), .A(n11), .ZN(Tx_link_out[12]) );
  OAI21_X1 U160 ( .B1(n22), .B2(n158), .A(n11), .ZN(Tx_link_out[13]) );
  OAI21_X1 U161 ( .B1(n23), .B2(n158), .A(n11), .ZN(Tx_link_out[14]) );
  XNOR2_X1 U162 ( .A(n22), .B(n21), .ZN(n145) );
  XNOR2_X1 U163 ( .A(n17), .B(n19), .ZN(n144) );
  XNOR2_X1 U164 ( .A(n144), .B(n143), .ZN(n154) );
  XNOR2_X1 U165 ( .A(n145), .B(n154), .ZN(n146) );
  XOR2_X1 U166 ( .A(n146), .B(n16), .Z(n147) );
  OAI21_X1 U167 ( .B1(n147), .B2(n158), .A(n11), .ZN(Tx_link_out[1]) );
  XOR2_X1 U168 ( .A(n20), .B(n23), .Z(n149) );
  XNOR2_X1 U169 ( .A(n17), .B(n15), .ZN(n148) );
  XNOR2_X1 U170 ( .A(n149), .B(n148), .ZN(n150) );
  XNOR2_X1 U171 ( .A(n22), .B(n150), .ZN(n152) );
  XNOR2_X1 U172 ( .A(n152), .B(n151), .ZN(n153) );
  OAI21_X1 U173 ( .B1(n158), .B2(n153), .A(n11), .ZN(Tx_link_out[2]) );
  XNOR2_X1 U174 ( .A(n23), .B(n154), .ZN(n156) );
  XNOR2_X1 U175 ( .A(n156), .B(n155), .ZN(n157) );
  OAI21_X1 U176 ( .B1(n157), .B2(n158), .A(n11), .ZN(Tx_link_out[3]) );
  OAI21_X1 U177 ( .B1(n158), .B2(n99), .A(n11), .ZN(Tx_link_out[4]) );
  OAI21_X1 U178 ( .B1(n158), .B2(n100), .A(n11), .ZN(Tx_link_out[5]) );
  NOR2_X1 U179 ( .A1(n15), .A2(n158), .ZN(Tx_link_out[6]) );
  OAI21_X1 U180 ( .B1(n16), .B2(n158), .A(n11), .ZN(Tx_link_out[7]) );
  NOR2_X1 U181 ( .A1(n17), .A2(n158), .ZN(Tx_link_out[8]) );
  OAI21_X1 U182 ( .B1(n158), .B2(n101), .A(n11), .ZN(Tx_link_out[9]) );
endmodule



module Transceiver ( clk, rst_n, Tx_start, Tx_data, Tx_busy, Tx_link_out, 
        Rx_link_in, Rx_data, Rx_valid, Rx_error );
  input [10:0] Tx_data;
  output [14:0] Tx_link_out;
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n, Tx_start;
  output Tx_busy, Rx_valid, Rx_error;
  wire   Tx_dut_framing_PAYLOAD_0_, Tx_dut_framing_PAYLOAD_1_,
         Tx_dut_framing_PAYLOAD_4_, Tx_dut_framing_PAYLOAD_5_,
         Tx_dut_framing_PAYLOAD_8_, Rx_dut_Rx_fsm_N20, Rx_dut_Rx_fsm_N19,
         Rx_dut_Rx_fsm_N8, Rx_dut_Rx_fsm_ns, Rx_dut_Rx_fsm_cs, n21, n25, n26,
         n29, n30, n32, n33, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95,
         n96, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108,
         n109, n110, n111, n112, n113, n114, n115, n116, n117, n118, n119,
         n120, n121, n122, n123, n124, n125, n126, n127, n128, n129, n130,
         n131, n132, n133, n134, n135, n136, n137, n138, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n148, n149, n150, n151, n152,
         n153, n154, n155, n156, n157, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n180;
  wire   [1:0] Tx_dut_frame_sel;

  DFFR_X1 Tx_dut_fsm_cs_reg_0_ ( .D(n110), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_frame_sel[0]), .QN(n111) );
  DFFS_X1 Tx_dut_fsm_cs_reg_1_ ( .D(n21), .CK(clk), .SN(rst_n), .Q(n112), .QN(
        Tx_dut_frame_sel[1]) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_0_ ( .D(n96), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_0_), .QN(n116) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_1_ ( .D(n95), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_1_), .QN(n115) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_2_ ( .D(n94), .CK(clk), .RN(rst_n), .QN(
        n25) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_3_ ( .D(n93), .CK(clk), .RN(rst_n), .QN(
        n26) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_4_ ( .D(n92), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_4_), .QN(n113) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_5_ ( .D(n91), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_5_), .QN(n117) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_6_ ( .D(n90), .CK(clk), .RN(rst_n), .QN(
        n29) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_7_ ( .D(n89), .CK(clk), .RN(rst_n), .QN(
        n30) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_8_ ( .D(n88), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_8_), .QN(n114) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_9_ ( .D(n87), .CK(clk), .RN(rst_n), .QN(
        n32) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_10_ ( .D(n86), .CK(clk), .RN(rst_n), .QN(
        n33) );
  DFFR_X1 Rx_dut_Rx_fsm_cs_reg ( .D(Rx_dut_Rx_fsm_ns), .CK(clk), .RN(rst_n), 
        .Q(Rx_dut_Rx_fsm_cs), .QN(n118) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_10_ ( .D(Rx_dut_Rx_fsm_N19), .CK(clk), 
        .RN(rst_n), .Q(Rx_data[10]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_valid_reg ( .D(Rx_dut_Rx_fsm_N8), .CK(clk), .RN(
        rst_n), .Q(Rx_valid) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_error_reg ( .D(Rx_dut_Rx_fsm_N20), .CK(clk), .RN(
        rst_n), .Q(Rx_error) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_0_ ( .D(n108), .CK(clk), .RN(rst_n), .Q(
        Rx_data[0]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_1_ ( .D(n107), .CK(clk), .RN(rst_n), .Q(
        Rx_data[1]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_6_ ( .D(n106), .CK(clk), .RN(rst_n), .Q(
        Rx_data[6]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_5_ ( .D(n105), .CK(clk), .RN(rst_n), .Q(
        Rx_data[5]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_2_ ( .D(n104), .CK(clk), .RN(rst_n), .Q(
        Rx_data[2]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_7_ ( .D(n103), .CK(clk), .RN(rst_n), .Q(
        Rx_data[7]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_8_ ( .D(n102), .CK(clk), .RN(rst_n), .Q(
        Rx_data[8]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_9_ ( .D(n101), .CK(clk), .RN(rst_n), .Q(
        Rx_data[9]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_4_ ( .D(n100), .CK(clk), .RN(rst_n), .Q(
        Rx_data[4]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_3_ ( .D(n99), .CK(clk), .RN(rst_n), .Q(
        Rx_data[3]) );
  XOR2_X1 U106 ( .A(Rx_link_in[11]), .B(Rx_link_in[13]), .Z(n125) );
  XNOR2_X1 U107 ( .A(Rx_link_in[7]), .B(Rx_link_in[9]), .ZN(n141) );
  NAND2_X1 U108 ( .A1(Tx_start), .A2(n111), .ZN(n98) );
  AND2_X1 U109 ( .A1(Rx_link_in[7]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n99) );
  AND2_X1 U110 ( .A1(Rx_link_in[8]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n100) );
  AND2_X1 U111 ( .A1(Rx_link_in[13]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n101) );
  AND2_X1 U112 ( .A1(Rx_link_in[12]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n102) );
  AND2_X1 U113 ( .A1(Rx_link_in[11]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n103) );
  AND2_X1 U114 ( .A1(Rx_link_in[6]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n104) );
  AND2_X1 U115 ( .A1(Rx_link_in[9]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n105) );
  AND2_X1 U116 ( .A1(Rx_link_in[10]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n106) );
  AND2_X1 U117 ( .A1(Rx_link_in[5]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n107) );
  AND2_X1 U118 ( .A1(Rx_link_in[4]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n108) );
  INV_X1 U119 ( .A(n98), .ZN(n109) );
  INV_X1 U120 ( .A(n98), .ZN(n110) );
  NAND2_X1 U121 ( .A1(Tx_dut_frame_sel[0]), .A2(n112), .ZN(n21) );
  NAND2_X1 U122 ( .A1(Tx_dut_frame_sel[1]), .A2(n111), .ZN(n174) );
  INV_X1 U123 ( .A(Rx_link_in[14]), .ZN(n127) );
  NOR2_X1 U124 ( .A1(n127), .A2(n118), .ZN(Rx_dut_Rx_fsm_N19) );
  NAND2_X1 U125 ( .A1(Rx_link_in[11]), .A2(Rx_link_in[4]), .ZN(n121) );
  NAND4_X1 U126 ( .A1(Rx_link_in[14]), .A2(Rx_link_in[13]), .A3(Rx_link_in[10]), .A4(Rx_link_in[12]), .ZN(n119) );
  NOR4_X1 U127 ( .A1(Rx_link_in[8]), .A2(Rx_link_in[6]), .A3(n121), .A4(n119), 
        .ZN(n120) );
  NAND4_X1 U128 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[9]), .A3(Rx_link_in[5]), 
        .A4(n120), .ZN(n154) );
  OAI21_X1 U129 ( .B1(Rx_link_in[11]), .B2(Rx_link_in[4]), .A(n121), .ZN(n122)
         );
  XOR2_X1 U130 ( .A(Rx_link_in[6]), .B(Rx_link_in[5]), .Z(n134) );
  XOR2_X1 U131 ( .A(n122), .B(n134), .Z(n147) );
  XNOR2_X1 U132 ( .A(Rx_link_in[8]), .B(Rx_link_in[10]), .ZN(n138) );
  XNOR2_X1 U133 ( .A(n127), .B(n138), .ZN(n123) );
  XNOR2_X1 U134 ( .A(n123), .B(Rx_link_in[3]), .ZN(n143) );
  NOR2_X1 U135 ( .A1(Rx_link_in[12]), .A2(Rx_link_in[0]), .ZN(n151) );
  AOI21_X1 U136 ( .B1(Rx_link_in[0]), .B2(Rx_link_in[12]), .A(n151), .ZN(n124)
         );
  XNOR2_X1 U137 ( .A(n124), .B(n141), .ZN(n142) );
  AND2_X1 U138 ( .A1(n143), .A2(n142), .ZN(n146) );
  XOR2_X1 U139 ( .A(n125), .B(Rx_link_in[2]), .Z(n130) );
  INV_X1 U140 ( .A(Rx_link_in[8]), .ZN(n126) );
  AOI22_X1 U141 ( .A1(Rx_link_in[8]), .A2(Rx_link_in[14]), .B1(n127), .B2(n126), .ZN(n128) );
  XNOR2_X1 U142 ( .A(n128), .B(Rx_link_in[6]), .ZN(n129) );
  XNOR2_X1 U143 ( .A(n130), .B(n129), .ZN(n140) );
  INV_X1 U144 ( .A(Rx_link_in[12]), .ZN(n132) );
  INV_X1 U145 ( .A(Rx_link_in[7]), .ZN(n131) );
  AOI22_X1 U146 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[12]), .B1(n132), .B2(n131), .ZN(n133) );
  XOR2_X1 U147 ( .A(Rx_link_in[1]), .B(n133), .Z(n136) );
  XNOR2_X1 U148 ( .A(Rx_link_in[13]), .B(n134), .ZN(n135) );
  XNOR2_X1 U149 ( .A(n136), .B(n135), .ZN(n139) );
  OAI22_X1 U150 ( .A1(n141), .A2(n140), .B1(n138), .B2(n139), .ZN(n137) );
  AOI221_X1 U151 ( .B1(n141), .B2(n140), .C1(n139), .C2(n138), .A(n137), .ZN(
        n145) );
  OAI21_X1 U152 ( .B1(n143), .B2(n142), .A(n147), .ZN(n144) );
  OAI211_X1 U153 ( .C1(n147), .C2(n146), .A(n145), .B(n144), .ZN(n155) );
  AOI21_X1 U154 ( .B1(n118), .B2(n154), .A(n155), .ZN(Rx_dut_Rx_fsm_N8) );
  NOR2_X1 U155 ( .A1(Rx_link_in[11]), .A2(Rx_link_in[4]), .ZN(n150) );
  NOR4_X1 U156 ( .A1(Rx_link_in[8]), .A2(Rx_link_in[6]), .A3(Rx_link_in[10]), 
        .A4(Rx_link_in[3]), .ZN(n149) );
  NOR4_X1 U157 ( .A1(Rx_link_in[14]), .A2(Rx_link_in[2]), .A3(Rx_link_in[13]), 
        .A4(Rx_link_in[5]), .ZN(n148) );
  NAND4_X1 U158 ( .A1(n151), .A2(n150), .A3(n149), .A4(n148), .ZN(n152) );
  NOR4_X1 U159 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[9]), .A3(Rx_link_in[1]), 
        .A4(n152), .ZN(n153) );
  NOR2_X1 U160 ( .A1(Rx_dut_Rx_fsm_N8), .A2(n153), .ZN(Rx_dut_Rx_fsm_N20) );
  NOR3_X1 U161 ( .A1(Rx_dut_Rx_fsm_cs), .A2(n155), .A3(n154), .ZN(
        Rx_dut_Rx_fsm_ns) );
  NAND2_X1 U162 ( .A1(n111), .A2(n112), .ZN(Tx_busy) );
  XNOR2_X1 U163 ( .A(n25), .B(Tx_dut_framing_PAYLOAD_1_), .ZN(n159) );
  XOR2_X1 U164 ( .A(n30), .B(Tx_dut_framing_PAYLOAD_0_), .Z(n170) );
  XOR2_X1 U165 ( .A(Tx_dut_framing_PAYLOAD_8_), .B(n170), .Z(n156) );
  XNOR2_X1 U166 ( .A(n159), .B(n156), .ZN(n158) );
  XNOR2_X1 U167 ( .A(Tx_dut_framing_PAYLOAD_5_), .B(n26), .ZN(n166) );
  NOR2_X1 U168 ( .A1(n158), .A2(n166), .ZN(n157) );
  AOI211_X1 U169 ( .C1(n158), .C2(n166), .A(n174), .B(n157), .ZN(
        Tx_link_out[0]) );
  OAI21_X1 U170 ( .B1(n29), .B2(n174), .A(n21), .ZN(Tx_link_out[10]) );
  OAI21_X1 U171 ( .B1(n30), .B2(n174), .A(n21), .ZN(Tx_link_out[11]) );
  OAI21_X1 U172 ( .B1(n174), .B2(n114), .A(n21), .ZN(Tx_link_out[12]) );
  OAI21_X1 U173 ( .B1(n32), .B2(n174), .A(n21), .ZN(Tx_link_out[13]) );
  OAI21_X1 U174 ( .B1(n33), .B2(n174), .A(n21), .ZN(Tx_link_out[14]) );
  XNOR2_X1 U175 ( .A(n32), .B(Tx_dut_framing_PAYLOAD_8_), .ZN(n161) );
  XNOR2_X1 U176 ( .A(Tx_dut_framing_PAYLOAD_4_), .B(n29), .ZN(n160) );
  XNOR2_X1 U177 ( .A(n160), .B(n159), .ZN(n171) );
  XNOR2_X1 U178 ( .A(n161), .B(n171), .ZN(n162) );
  XOR2_X1 U179 ( .A(n162), .B(n26), .Z(n163) );
  OAI21_X1 U180 ( .B1(n163), .B2(n174), .A(n21), .ZN(Tx_link_out[1]) );
  XOR2_X1 U181 ( .A(n32), .B(n33), .Z(n165) );
  XNOR2_X1 U182 ( .A(n30), .B(Tx_dut_framing_PAYLOAD_4_), .ZN(n164) );
  XNOR2_X1 U183 ( .A(n165), .B(n164), .ZN(n167) );
  XNOR2_X1 U184 ( .A(n167), .B(n166), .ZN(n168) );
  XOR2_X1 U185 ( .A(n168), .B(n25), .Z(n169) );
  OAI21_X1 U186 ( .B1(n169), .B2(n174), .A(n21), .ZN(Tx_link_out[2]) );
  XNOR2_X1 U187 ( .A(n33), .B(n170), .ZN(n172) );
  XNOR2_X1 U188 ( .A(n172), .B(n171), .ZN(n173) );
  OAI21_X1 U189 ( .B1(n174), .B2(n173), .A(n21), .ZN(Tx_link_out[3]) );
  OAI21_X1 U190 ( .B1(n174), .B2(n116), .A(n21), .ZN(Tx_link_out[4]) );
  OAI21_X1 U191 ( .B1(n174), .B2(n115), .A(n21), .ZN(Tx_link_out[5]) );
  NOR2_X1 U192 ( .A1(n25), .A2(n174), .ZN(Tx_link_out[6]) );
  OAI21_X1 U193 ( .B1(n26), .B2(n174), .A(n21), .ZN(Tx_link_out[7]) );
  NOR2_X1 U194 ( .A1(n174), .A2(n113), .ZN(Tx_link_out[8]) );
  OAI21_X1 U195 ( .B1(n174), .B2(n117), .A(n21), .ZN(Tx_link_out[9]) );
  MUX2_X1 U196 ( .A(Tx_dut_framing_PAYLOAD_0_), .B(Tx_data[0]), .S(n109), .Z(
        n96) );
  MUX2_X1 U197 ( .A(Tx_dut_framing_PAYLOAD_1_), .B(Tx_data[1]), .S(n110), .Z(
        n95) );
  NAND2_X1 U198 ( .A1(n109), .A2(Tx_data[2]), .ZN(n175) );
  OAI21_X1 U199 ( .B1(n110), .B2(n25), .A(n175), .ZN(n94) );
  NAND2_X1 U200 ( .A1(n110), .A2(Tx_data[3]), .ZN(n176) );
  OAI21_X1 U201 ( .B1(n109), .B2(n26), .A(n176), .ZN(n93) );
  MUX2_X1 U202 ( .A(Tx_dut_framing_PAYLOAD_4_), .B(Tx_data[4]), .S(n109), .Z(
        n92) );
  MUX2_X1 U203 ( .A(Tx_dut_framing_PAYLOAD_5_), .B(Tx_data[5]), .S(n110), .Z(
        n91) );
  NAND2_X1 U204 ( .A1(n109), .A2(Tx_data[6]), .ZN(n177) );
  OAI21_X1 U205 ( .B1(n110), .B2(n29), .A(n177), .ZN(n90) );
  NAND2_X1 U206 ( .A1(n110), .A2(Tx_data[7]), .ZN(n178) );
  OAI21_X1 U207 ( .B1(n109), .B2(n30), .A(n178), .ZN(n89) );
  MUX2_X1 U208 ( .A(Tx_dut_framing_PAYLOAD_8_), .B(Tx_data[8]), .S(n109), .Z(
        n88) );
  NAND2_X1 U209 ( .A1(n109), .A2(Tx_data[9]), .ZN(n179) );
  OAI21_X1 U210 ( .B1(n110), .B2(n32), .A(n179), .ZN(n87) );
  NAND2_X1 U211 ( .A1(n110), .A2(Tx_data[10]), .ZN(n180) );
  OAI21_X1 U212 ( .B1(n109), .B2(n33), .A(n180), .ZN(n86) );
endmodule



module Transceiver ( clk, rst_n, Tx_start, Tx_data, Tx_busy, Tx_link_out, 
        Rx_link_in, Rx_data, Rx_valid, Rx_error );
  input [10:0] Tx_data;
  output [14:0] Tx_link_out;
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n, Tx_start;
  output Tx_busy, Rx_valid, Rx_error;
  wire   Tx_dut_fsm_ns_0_, Tx_dut_framing_PAYLOAD_0_,
         Tx_dut_framing_PAYLOAD_1_, Tx_dut_framing_PAYLOAD_4_,
         Tx_dut_framing_PAYLOAD_5_, Tx_dut_framing_PAYLOAD_8_,
         Rx_dut_Rx_fsm_N20, Rx_dut_Rx_fsm_N19, Rx_dut_Rx_fsm_N8,
         Rx_dut_Rx_fsm_ns, Rx_dut_Rx_fsm_cs, n21, n25, n26, n29, n30, n32, n33,
         n86, n87, n88, n89, n90, n91, n92, n93, n95, n96, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133,
         n134, n135, n136, n137, n138, n139, n140, n141, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n162, n163, n164, n165, n166,
         n167, n168, n169, n170, n171, n172, n173, n174, n175, n176, n177,
         n178, n179, n180, n181, n182, n183, n184, n185, n186, n187, n188,
         n189, n190, n191, n192;
  wire   [1:0] Tx_dut_frame_sel;

  DFFR_X1 Tx_dut_fsm_cs_reg_0_ ( .D(n110), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_frame_sel[0]), .QN(n118) );
  DFFS_X1 Tx_dut_fsm_cs_reg_1_ ( .D(n21), .CK(clk), .SN(rst_n), .Q(n119), .QN(
        Tx_dut_frame_sel[1]) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_0_ ( .D(n96), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_0_), .QN(n155) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_1_ ( .D(n95), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_1_), .QN(n152) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_3_ ( .D(n93), .CK(clk), .RN(rst_n), .QN(
        n26) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_5_ ( .D(n91), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_5_), .QN(n124) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_6_ ( .D(n90), .CK(clk), .RN(rst_n), .QN(
        n29) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_7_ ( .D(n89), .CK(clk), .RN(rst_n), .QN(
        n30) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_8_ ( .D(n88), .CK(clk), .RN(rst_n), .Q(
        Tx_dut_framing_PAYLOAD_8_), .QN(n123) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_9_ ( .D(n87), .CK(clk), .RN(rst_n), .QN(
        n32) );
  DFFR_X1 Tx_dut_framing_PAYLOAD_reg_10_ ( .D(n86), .CK(clk), .RN(rst_n), .QN(
        n33) );
  DFFR_X1 Rx_dut_Rx_fsm_cs_reg ( .D(Rx_dut_Rx_fsm_ns), .CK(clk), .RN(rst_n), 
        .Q(Rx_dut_Rx_fsm_cs), .QN(n120) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_10_ ( .D(Rx_dut_Rx_fsm_N19), .CK(clk), 
        .RN(rst_n), .Q(Rx_data[10]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_error_reg ( .D(Rx_dut_Rx_fsm_N20), .CK(clk), .RN(
        rst_n), .Q(Rx_error) );
  DFFS_X1 Tx_dut_framing_PAYLOAD_reg_2_ ( .D(n149), .CK(clk), .SN(rst_n), .Q(
        n25), .QN(n151) );
  DFFS_X1 Tx_dut_framing_PAYLOAD_reg_4_ ( .D(n111), .CK(clk), .SN(rst_n), .Q(
        n150), .QN(Tx_dut_framing_PAYLOAD_4_) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_valid_reg ( .D(Rx_dut_Rx_fsm_N8), .CK(clk), .RN(
        rst_n), .Q(Rx_valid) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_0_ ( .D(n108), .CK(clk), .RN(rst_n), .Q(
        Rx_data[0]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_6_ ( .D(n107), .CK(clk), .RN(rst_n), .Q(
        Rx_data[6]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_5_ ( .D(n106), .CK(clk), .RN(rst_n), .Q(
        Rx_data[5]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_7_ ( .D(n105), .CK(clk), .RN(rst_n), .Q(
        Rx_data[7]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_8_ ( .D(n104), .CK(clk), .RN(rst_n), .Q(
        Rx_data[8]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_9_ ( .D(n103), .CK(clk), .RN(rst_n), .Q(
        Rx_data[9]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_3_ ( .D(n102), .CK(clk), .RN(rst_n), .Q(
        Rx_data[3]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_1_ ( .D(n101), .CK(clk), .RN(rst_n), .Q(
        Rx_data[1]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_4_ ( .D(n100), .CK(clk), .RN(rst_n), .Q(
        Rx_data[4]) );
  DFFR_X1 Rx_dut_Rx_fsm_Rx_data_reg_2_ ( .D(n99), .CK(clk), .RN(rst_n), .Q(
        Rx_data[2]) );
  XNOR2_X1 U106 ( .A(Rx_link_in[7]), .B(Rx_link_in[9]), .ZN(n166) );
  XOR2_X1 U107 ( .A(Rx_link_in[7]), .B(Rx_link_in[12]), .Z(n164) );
  XOR2_X1 U108 ( .A(Rx_link_in[11]), .B(Rx_link_in[13]), .Z(n162) );
  NOR2_X1 U109 ( .A1(n110), .A2(n25), .ZN(n98) );
  AOI21_X1 U110 ( .B1(Tx_data[2]), .B2(n109), .A(n98), .ZN(n149) );
  AND2_X1 U111 ( .A1(n116), .A2(Rx_dut_Rx_fsm_cs), .ZN(n99) );
  AND2_X1 U112 ( .A1(Rx_link_in[8]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n100) );
  AND2_X1 U113 ( .A1(n114), .A2(Rx_dut_Rx_fsm_cs), .ZN(n101) );
  AND2_X1 U114 ( .A1(Rx_link_in[7]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n102) );
  AND2_X1 U115 ( .A1(Rx_link_in[13]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n103) );
  AND2_X1 U116 ( .A1(Rx_link_in[12]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n104) );
  AND2_X1 U117 ( .A1(Rx_link_in[11]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n105) );
  AND2_X1 U118 ( .A1(Rx_link_in[9]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n106) );
  AND2_X1 U119 ( .A1(Rx_link_in[10]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n107) );
  AND2_X1 U120 ( .A1(Rx_link_in[4]), .A2(Rx_dut_Rx_fsm_cs), .ZN(n108) );
  NAND2_X1 U121 ( .A1(Tx_start), .A2(n118), .ZN(Tx_dut_fsm_ns_0_) );
  INV_X1 U122 ( .A(Tx_dut_fsm_ns_0_), .ZN(n109) );
  INV_X1 U123 ( .A(Tx_dut_fsm_ns_0_), .ZN(n110) );
  BUF_X2 U124 ( .A(Rx_link_in[5]), .Z(n114) );
  INV_X1 U125 ( .A(n92), .ZN(n111) );
  XNOR2_X1 U126 ( .A(n113), .B(n112), .ZN(n132) );
  INV_X1 U127 ( .A(Rx_link_in[8]), .ZN(n112) );
  XNOR2_X1 U128 ( .A(Rx_link_in[14]), .B(Rx_link_in[6]), .ZN(n113) );
  BUF_X1 U129 ( .A(Rx_link_in[6]), .Z(n115) );
  BUF_X1 U130 ( .A(n115), .Z(n116) );
  NAND4_X1 U131 ( .A1(n127), .A2(n169), .A3(n128), .A4(n137), .ZN(n117) );
  NAND2_X1 U132 ( .A1(Tx_dut_frame_sel[0]), .A2(n119), .ZN(n21) );
  NAND2_X1 U133 ( .A1(Tx_dut_frame_sel[1]), .A2(n118), .ZN(n187) );
  XNOR2_X1 U134 ( .A(n179), .B(n123), .ZN(n147) );
  OR2_X1 U135 ( .A1(n177), .A2(Rx_dut_Rx_fsm_cs), .ZN(n135) );
  XNOR2_X1 U136 ( .A(n145), .B(n143), .ZN(n183) );
  XNOR2_X1 U137 ( .A(n144), .B(Tx_dut_framing_PAYLOAD_4_), .ZN(n143) );
  XNOR2_X1 U138 ( .A(n32), .B(n33), .ZN(n144) );
  XNOR2_X1 U139 ( .A(n182), .B(n146), .ZN(n145) );
  XNOR2_X1 U140 ( .A(n25), .B(n30), .ZN(n146) );
  XNOR2_X1 U141 ( .A(n162), .B(Rx_link_in[2]), .ZN(n121) );
  XOR2_X1 U142 ( .A(n164), .B(Rx_link_in[1]), .Z(n122) );
  NOR2_X1 U143 ( .A1(n125), .A2(n187), .ZN(Tx_link_out[0]) );
  XNOR2_X1 U144 ( .A(n147), .B(n126), .ZN(n125) );
  XNOR2_X1 U145 ( .A(n182), .B(n184), .ZN(n126) );
  XNOR2_X1 U146 ( .A(n155), .B(n30), .ZN(n184) );
  XNOR2_X1 U147 ( .A(Tx_dut_framing_PAYLOAD_5_), .B(n26), .ZN(n182) );
  NAND4_X1 U148 ( .A1(n128), .A2(n127), .A3(n137), .A4(n169), .ZN(n178) );
  XNOR2_X1 U149 ( .A(n129), .B(n122), .ZN(n127) );
  XNOR2_X1 U150 ( .A(n131), .B(n121), .ZN(n128) );
  XNOR2_X1 U151 ( .A(n130), .B(n165), .ZN(n129) );
  XNOR2_X1 U152 ( .A(n154), .B(Rx_link_in[13]), .ZN(n130) );
  XNOR2_X1 U153 ( .A(n132), .B(n166), .ZN(n131) );
  OAI21_X1 U154 ( .B1(n133), .B2(n187), .A(n21), .ZN(Tx_link_out[3]) );
  XNOR2_X1 U155 ( .A(n153), .B(n134), .ZN(n133) );
  XNOR2_X1 U156 ( .A(n184), .B(n33), .ZN(n134) );
  NOR2_X1 U157 ( .A1(n117), .A2(n135), .ZN(Rx_dut_Rx_fsm_ns) );
  NOR2_X1 U158 ( .A1(n178), .A2(n136), .ZN(Rx_dut_Rx_fsm_N8) );
  AND2_X1 U159 ( .A1(n177), .A2(n120), .ZN(n136) );
  NAND2_X1 U160 ( .A1(n139), .A2(n138), .ZN(n137) );
  NAND2_X1 U161 ( .A1(n167), .A2(n168), .ZN(n138) );
  INV_X1 U162 ( .A(n170), .ZN(n139) );
  XNOR2_X1 U163 ( .A(n140), .B(n142), .ZN(n181) );
  INV_X1 U164 ( .A(n185), .ZN(n140) );
  XNOR2_X1 U165 ( .A(n141), .B(n179), .ZN(n185) );
  XNOR2_X1 U166 ( .A(n151), .B(n152), .ZN(n179) );
  XNOR2_X1 U167 ( .A(Tx_dut_framing_PAYLOAD_4_), .B(n29), .ZN(n141) );
  XNOR2_X1 U168 ( .A(n180), .B(n26), .ZN(n142) );
  XNOR2_X1 U169 ( .A(n165), .B(n148), .ZN(n168) );
  XNOR2_X1 U170 ( .A(n163), .B(Rx_link_in[3]), .ZN(n148) );
  BUF_X1 U171 ( .A(n185), .Z(n153) );
  XNOR2_X1 U172 ( .A(Rx_link_in[6]), .B(Rx_link_in[5]), .ZN(n154) );
  XOR2_X1 U173 ( .A(n115), .B(n114), .Z(n156) );
  INV_X1 U174 ( .A(Rx_link_in[14]), .ZN(n163) );
  NOR2_X1 U175 ( .A1(n163), .A2(n120), .ZN(Rx_dut_Rx_fsm_N19) );
  NAND2_X1 U176 ( .A1(Rx_link_in[11]), .A2(Rx_link_in[4]), .ZN(n159) );
  NAND4_X1 U177 ( .A1(Rx_link_in[14]), .A2(Rx_link_in[13]), .A3(Rx_link_in[10]), .A4(Rx_link_in[12]), .ZN(n157) );
  NOR4_X1 U178 ( .A1(Rx_link_in[8]), .A2(n115), .A3(n159), .A4(n157), .ZN(n158) );
  NAND4_X1 U179 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[9]), .A3(n114), .A4(n158), 
        .ZN(n177) );
  OAI21_X1 U180 ( .B1(Rx_link_in[11]), .B2(Rx_link_in[4]), .A(n159), .ZN(n160)
         );
  XOR2_X1 U181 ( .A(n160), .B(n156), .Z(n170) );
  XNOR2_X1 U182 ( .A(Rx_link_in[8]), .B(Rx_link_in[10]), .ZN(n165) );
  NOR2_X1 U183 ( .A1(Rx_link_in[12]), .A2(Rx_link_in[0]), .ZN(n174) );
  AOI21_X1 U184 ( .B1(Rx_link_in[0]), .B2(Rx_link_in[12]), .A(n174), .ZN(n161)
         );
  XNOR2_X1 U185 ( .A(n161), .B(n166), .ZN(n167) );
  OAI21_X1 U186 ( .B1(n168), .B2(n167), .A(n170), .ZN(n169) );
  NOR2_X1 U187 ( .A1(Rx_link_in[11]), .A2(Rx_link_in[4]), .ZN(n173) );
  NOR4_X1 U188 ( .A1(Rx_link_in[8]), .A2(n116), .A3(Rx_link_in[10]), .A4(
        Rx_link_in[3]), .ZN(n172) );
  NOR4_X1 U189 ( .A1(Rx_link_in[14]), .A2(Rx_link_in[2]), .A3(Rx_link_in[13]), 
        .A4(n114), .ZN(n171) );
  NAND4_X1 U190 ( .A1(n174), .A2(n173), .A3(n172), .A4(n171), .ZN(n175) );
  NOR4_X1 U191 ( .A1(Rx_link_in[7]), .A2(Rx_link_in[9]), .A3(Rx_link_in[1]), 
        .A4(n175), .ZN(n176) );
  NOR2_X1 U192 ( .A1(Rx_dut_Rx_fsm_N8), .A2(n176), .ZN(Rx_dut_Rx_fsm_N20) );
  NAND2_X1 U193 ( .A1(n118), .A2(n119), .ZN(Tx_busy) );
  OAI21_X1 U194 ( .B1(n29), .B2(n187), .A(n21), .ZN(Tx_link_out[10]) );
  OAI21_X1 U195 ( .B1(n30), .B2(n187), .A(n21), .ZN(Tx_link_out[11]) );
  OAI21_X1 U196 ( .B1(n187), .B2(n123), .A(n21), .ZN(Tx_link_out[12]) );
  OAI21_X1 U197 ( .B1(n32), .B2(n187), .A(n21), .ZN(Tx_link_out[13]) );
  OAI21_X1 U198 ( .B1(n33), .B2(n187), .A(n21), .ZN(Tx_link_out[14]) );
  XNOR2_X1 U199 ( .A(n32), .B(Tx_dut_framing_PAYLOAD_8_), .ZN(n180) );
  OAI21_X1 U200 ( .B1(n181), .B2(n187), .A(n21), .ZN(Tx_link_out[1]) );
  OAI21_X1 U201 ( .B1(n183), .B2(n187), .A(n21), .ZN(Tx_link_out[2]) );
  OAI21_X1 U202 ( .B1(n187), .B2(n155), .A(n21), .ZN(Tx_link_out[4]) );
  INV_X1 U203 ( .A(Tx_dut_framing_PAYLOAD_1_), .ZN(n186) );
  OAI21_X1 U204 ( .B1(n187), .B2(n186), .A(n21), .ZN(Tx_link_out[5]) );
  NOR2_X1 U205 ( .A1(n25), .A2(n187), .ZN(Tx_link_out[6]) );
  OAI21_X1 U206 ( .B1(n26), .B2(n187), .A(n21), .ZN(Tx_link_out[7]) );
  NOR2_X1 U207 ( .A1(n187), .A2(n150), .ZN(Tx_link_out[8]) );
  OAI21_X1 U208 ( .B1(n187), .B2(n124), .A(n21), .ZN(Tx_link_out[9]) );
  MUX2_X1 U209 ( .A(Tx_dut_framing_PAYLOAD_0_), .B(Tx_data[0]), .S(n110), .Z(
        n96) );
  MUX2_X1 U210 ( .A(Tx_dut_framing_PAYLOAD_1_), .B(Tx_data[1]), .S(n109), .Z(
        n95) );
  NAND2_X1 U211 ( .A1(n109), .A2(Tx_data[3]), .ZN(n188) );
  OAI21_X1 U212 ( .B1(n109), .B2(n26), .A(n188), .ZN(n93) );
  MUX2_X1 U213 ( .A(Tx_dut_framing_PAYLOAD_4_), .B(Tx_data[4]), .S(n110), .Z(
        n92) );
  MUX2_X1 U214 ( .A(Tx_dut_framing_PAYLOAD_5_), .B(Tx_data[5]), .S(n110), .Z(
        n91) );
  NAND2_X1 U215 ( .A1(n110), .A2(Tx_data[6]), .ZN(n189) );
  OAI21_X1 U216 ( .B1(n110), .B2(n29), .A(n189), .ZN(n90) );
  NAND2_X1 U217 ( .A1(n109), .A2(Tx_data[7]), .ZN(n190) );
  OAI21_X1 U218 ( .B1(n109), .B2(n30), .A(n190), .ZN(n89) );
  MUX2_X1 U219 ( .A(Tx_dut_framing_PAYLOAD_8_), .B(Tx_data[8]), .S(n109), .Z(
        n88) );
  NAND2_X1 U220 ( .A1(n110), .A2(Tx_data[9]), .ZN(n191) );
  OAI21_X1 U221 ( .B1(n110), .B2(n32), .A(n191), .ZN(n87) );
  NAND2_X1 U222 ( .A1(n109), .A2(Tx_data[10]), .ZN(n192) );
  OAI21_X1 U223 ( .B1(n109), .B2(n33), .A(n192), .ZN(n86) );
endmodule


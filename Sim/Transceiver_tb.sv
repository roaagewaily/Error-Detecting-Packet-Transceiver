//============================================================================
// transceiver_tb.v -- Self-checking testbench for the Hamming(15,11)
//                     Transceiver, driven by the MATLAB golden vectors.
//
// Golden files (golden_vectors/, written by the MATLAB script):
//   msg.txt         11-bit message per line
//   rx_<case>.txt   30-bit Rx input per line = {header word, payload word}
//   exp_<case>.txt  "<11-bit data> <err flag>" per line
//   <case> = correct | header_err | data_err | 2bit_err | data_eq_header
//
// Tests
//   1. TX       : drive msg.txt, compare the 2 Tx_link_out words with rx_correct
//   2. RX       : drive each rx_<case>.txt, compare with exp_<case>.txt
//   3. Loopback : Tx_link_out -> Rx_link_in, expect Rx_data == msg
//
// Run from the folder that holds golden_vectors/:
//   iverilog -g2005 -o tb.vvp transceiver_tb.v <rtl files> && vvp tb.vvp > sim.log
// Options: +define+DUMP (writes transceiver_tb.vcd)
//============================================================================
`timescale 1ns/1ps

`define GV_DIR "golden_vectors/"

module transceiver_tb ();

  parameter CLK_PERIOD = 10;   // ns
  parameter TX_TIMEOUT = 20;   // cycles to wait for the first Tx word
  parameter RX_WINDOW  = 6;    // idle cycles watched after the payload word
  parameter MAX_VEC    = 1024; // max lines per golden file

  //--------------------------------------------------------------------------
  // DUT signals
  //--------------------------------------------------------------------------
  reg         clk;
  reg         rst_n;
  // tx
  reg         Tx_start;
  reg  [10:0] Tx_data;
  wire        Tx_busy;
  wire [14:0] Tx_link_out;
  // rx
  reg  [14:0] Rx_link_drv;     // value driven by the TB
  reg         loopback;        // 1: Rx_link_in <- Tx_link_out
  wire [14:0] Rx_link_in = loopback ? Tx_link_out : Rx_link_drv;
  wire [10:0] Rx_data;         // DUT output -> wire
  wire        Rx_valid;
  wire        Rx_error;

  Transceiver dut (
    .clk        (clk),
    .rst_n      (rst_n),
    // tx
    .Tx_start   (Tx_start),
    .Tx_data    (Tx_data),
    .Tx_busy    (Tx_busy),
    .Tx_link_out(Tx_link_out),
    // rx
    .Rx_link_in (Rx_link_in),
    .Rx_data    (Rx_data),
    .Rx_valid   (Rx_valid),
    .Rx_error   (Rx_error)
  );

  initial clk = 1'b0;
  always #(CLK_PERIOD/2) clk = ~clk;

`ifdef DUMP
  initial begin
    $dumpfile("transceiver_tb.vcd");
    $dumpvars(0, transceiver_tb);
  end
`endif

  //--------------------------------------------------------------------------
  // Golden data and scores
  //--------------------------------------------------------------------------
  reg  [10:0] msg_mem  [0:MAX_VEC-1];
  reg  [29:0] gold_mem [0:MAX_VEC-1];   // rx_correct = expected Tx output
  integer     n_msg;
  integer     total_pass, total_fail, sec_pass, sec_fail;

  task sec_begin(input [8*24-1:0] name);
    begin
      sec_pass = 0;
      sec_fail = 0;
      $display("\n---------------- %0s ----------------", name);
    end
  endtask

  task sec_end(input [8*24-1:0] name);
    begin
      $display("  %0s : %0d passed, %0d failed", name, sec_pass, sec_fail);
      total_pass = total_pass + sec_pass;
      total_fail = total_fail + sec_fail;
    end
  endtask

  task do_reset;
    begin
      loopback    = 1'b0;
      Tx_start    = 1'b0;
      Tx_data     = 11'd0;
      Rx_link_drv = 15'd0;
      rst_n       = 1'b0;
      repeat (3) @(negedge clk);
      rst_n       = 1'b1;
      repeat (2) @(negedge clk);
    end
  endtask

  //--------------------------------------------------------------------------
  // Rx monitor: sampled once per cycle at the negedge
  //--------------------------------------------------------------------------
  reg        rx_err_seen, rx_val_seen;
  reg [10:0] rx_last_data;

  task rx_clear;
    begin
      rx_err_seen  = 1'b0;
      rx_val_seen  = 1'b0;
      rx_last_data = 11'd0;
    end
  endtask

  task rx_sample;
    begin
      if (Rx_error === 1'b1) rx_err_seen = 1'b1;
      if (Rx_valid === 1'b1) begin
        rx_val_seen  = 1'b1;
        rx_last_data = Rx_data;
      end
    end
  endtask

  // exp_err = 0 : no Rx_error, and the data on the last Rx_valid == exp_data
  //               (a payload equal to the header that falsely re-triggers the
  //               RX makes the next idle word look like data 0, so this fails)
  // exp_err = 1 : Rx_error asserted at least once
  task rx_judge(input [8*24-1:0] name, input integer idx,
                input [10:0] exp_data, input exp_err);
    reg ok;
    begin
      if (exp_err) ok = rx_err_seen;
      else         ok = !rx_err_seen && rx_val_seen && (rx_last_data === exp_data);
      if (ok) sec_pass = sec_pass + 1;
      else begin
        sec_fail = sec_fail + 1;
        $display("  FAIL %0s #%0d: expected data=%b err=%b | got valid=%b data=%b err=%b",
                 name, idx, exp_data, exp_err, rx_val_seen, rx_last_data, rx_err_seen);
      end
    end
  endtask

  //--------------------------------------------------------------------------
  // 1. TX test
  //--------------------------------------------------------------------------
  task tx_test;
    integer i, c;
    reg [14:0] w0, w1;
    reg        got, busy0, busy1;
    begin
      sec_begin("1. TX");
      do_reset;
      for (i = 0; i < n_msg; i = i + 1) begin
        @(negedge clk) begin Tx_data = msg_mem[i]; Tx_start = 1'b1; end
        got = 1'b0;
        for (c = 0; c < TX_TIMEOUT && !got; c = c + 1)
          @(negedge clk) begin
            Tx_start = 1'b0;
            if (Tx_link_out !== 15'd0) begin w0 = Tx_link_out; busy0 = Tx_busy; got = 1'b1; end
          end
        @(negedge clk) begin w1 = Tx_link_out; busy1 = Tx_busy; end

        if (got && {w0, w1} === gold_mem[i] && busy0 === 1'b1 && busy1 === 1'b1)
          sec_pass = sec_pass + 1;
        else begin
          sec_fail = sec_fail + 1;
          $display("  FAIL TX #%0d msg=%b: got=%b_%b busy=%b%b, expected=%b_%b busy=11",
                   i, msg_mem[i], w0, w1, busy0, busy1, gold_mem[i][29:15], gold_mem[i][14:0]);
        end

        // wait for Tx to finish, then the link must be idle (15'h0000)
        for (c = 0; c < TX_TIMEOUT && Tx_busy === 1'b1; c = c + 1) @(negedge clk);
        @(negedge clk);
        if (Tx_link_out !== 15'd0) begin
          sec_fail = sec_fail + 1;
          $display("  FAIL TX #%0d: link not idle after frame (Tx_link_out=%h)", i, Tx_link_out);
        end
      end
      sec_end("1. TX");
    end
  endtask

  //--------------------------------------------------------------------------
  // 2. RX test for one case
  //--------------------------------------------------------------------------
  task rx_test(input integer fd_rx, input integer fd_exp, input [8*24-1:0] name);
    integer    idx, c;
    reg [29:0] frame;
    reg [10:0] exp_d;
    reg        exp_e;
    begin
      sec_begin(name);
      do_reset;
      idx = 0;
      while ($fscanf(fd_rx, "%b\n", frame) == 1 &&
             $fscanf(fd_exp, "%b %b\n", exp_d, exp_e) == 2) begin
        rx_clear;
        @(negedge clk) Rx_link_drv = frame[29:15];                         // header
        @(negedge clk) begin rx_sample; Rx_link_drv = frame[14:0]; end     // payload
        for (c = 0; c < RX_WINDOW; c = c + 1)
          @(negedge clk) begin rx_sample; Rx_link_drv = 15'd0; end         // idle
        rx_judge(name, idx, exp_d, exp_e);
        idx = idx + 1;
      end
      $fclose(fd_rx);
      $fclose(fd_exp);
      sec_end(name);
    end
  endtask

  //--------------------------------------------------------------------------
  // 3. Loopback test
  //--------------------------------------------------------------------------
  task loopback_test;
    integer i, c;
    begin
      sec_begin("3. loopback");
      do_reset;
      loopback = 1'b1;
      for (i = 0; i < n_msg; i = i + 1) begin
        rx_clear;
        @(negedge clk) begin Tx_data = msg_mem[i]; Tx_start = 1'b1; end
        @(negedge clk) begin rx_sample; Tx_start = 1'b0; end
        for (c = 0; c < TX_TIMEOUT; c = c + 1) @(negedge clk) rx_sample;
        rx_judge("loopback", i, msg_mem[i], 1'b0);
      end
      loopback = 1'b0;
      sec_end("3. loopback");
    end
  endtask

  //--------------------------------------------------------------------------
  // Main
  //--------------------------------------------------------------------------
  integer fd_rx, fd_exp, i;

  initial begin
    total_pass = 0;
    total_fail = 0;
    do_reset;

    // load messages and the clean frames (expected Tx output)
    for (i = 0; i < MAX_VEC; i = i + 1) msg_mem[i] = 11'bx;
    $readmemb({`GV_DIR, "msg.txt"},        msg_mem);
    $readmemb({`GV_DIR, "rx_correct.txt"}, gold_mem);
    n_msg = 0;
    while (n_msg < MAX_VEC && ^msg_mem[n_msg] !== 1'bx) n_msg = n_msg + 1;
    $display("=== %0d test messages loaded from %0s ===", n_msg, `GV_DIR);

    tx_test;

    fd_rx = $fopen({`GV_DIR, "rx_correct.txt"}, "r");
    fd_exp = $fopen({`GV_DIR, "exp_correct.txt"}, "r");
    rx_test(fd_rx, fd_exp, "2a. RX correct");

    fd_rx = $fopen({`GV_DIR, "rx_header_err.txt"}, "r");
    fd_exp = $fopen({`GV_DIR, "exp_header_err.txt"}, "r");
    rx_test(fd_rx, fd_exp, "2b. RX header_err");

    fd_rx = $fopen({`GV_DIR, "rx_data_err.txt"}, "r");
    fd_exp = $fopen({`GV_DIR, "exp_data_err.txt"}, "r");
    rx_test(fd_rx, fd_exp, "2c. RX data_err");

    fd_rx = $fopen({`GV_DIR, "rx_2bit_err.txt"}, "r");
    fd_exp = $fopen({`GV_DIR, "exp_2bit_err.txt"}, "r");
    rx_test(fd_rx, fd_exp, "2d. RX 2bit_err");

    fd_rx = $fopen({`GV_DIR, "rx_data_eq_header.txt"}, "r");
    fd_exp = $fopen({`GV_DIR, "exp_data_eq_header.txt"}, "r");
    rx_test(fd_rx, fd_exp, "2e. RX data_eq_header");

    loopback_test;

    $display("\n==================================================");
    $display("  TOTAL: %0d passed, %0d failed", total_pass, total_fail);
    if (total_fail == 0) $display("  RESULT: ALL TESTS PASSED");
    else                 $display("  RESULT: TESTS FAILED");
    $display("==================================================");
    $finish;
  end

endmodule



/* module transceiver_tb ();
    
    reg clk;
    reg rst_n;
    //tx
    reg Tx_start;
    reg [10:0] Tx_data;
    wire Tx_busy;
    wire [14:0] Tx_link_out;
    //rx
    reg [14:0] Rx_link_in;
    wire [10:0] Rx_data;
    wire Rx_valid;
    wire Rx_error;

Transceiver dut(
    .clk(clk),
    .rst_n(rst_n),
    //tx
    .Tx_start(Tx_start),
    .Tx_data(Tx_data),
    .Tx_busy(Tx_busy),
    .Tx_link_out(Tx_link_out),
    //rx
    .Rx_link_in(Rx_link_in),
    .Rx_data(Rx_data),
    .Rx_valid(Rx_valid),
    .Rx_error(Rx_error)
);



endmodule
 */
/* //============================================================================
// transceiver_tb.v  --  Self-checking testbench for the Hamming(15,11)
//                       Transceiver, driven by the MATLAB golden vectors.
//
// Golden files (written by the MATLAB script into golden_vectors/):
//   msg.txt                 11-bit messages, one per line
//   rx_<case>.txt           30-bit Rx input per line = {header word, payload word}
//   exp_<case>.txt          "<11-bit decoded data> <err flag>" per line
//   <case> = correct | header_err | data_err | 2bit_err | data_eq_header
//
// Test sections
//   0. Golden sanity check : rx_correct must equal {ENC(11'h7EB), ENC(msg)}
//                            computed from the spec's parity equations. This
//                            catches MATLAB bit-ordering problems before the
//                            DUT is blamed for them.
//   1. TX test             : drive msg.txt, compare Tx_link_out (2 words)
//                            against rx_correct.txt, and check Tx_busy.
//   2. RX tests            : drive each rx_<case>.txt and compare
//                            Rx_data / Rx_valid / Rx_error with exp_<case>.txt.
//   3. Loopback test       : Tx_link_out -> Rx_link_in, expect Rx_data == msg.
//
// Bit order: every 0/1 string is read MSB first, so the first character of
// a line lands in the top bit (bit 29 of a frame, bit 10 of a message). This
// matches Codeword[14:0] = {DATA[10:0], P3, P2, P1, P0} if the MATLAB Tx()
// builds each row as [data(MSB..LSB) parity(P3..P0)]. If your MATLAB rows
// are LSB first instead, run with +define+REVERSE_BITS (Section 0 will tell
// you which one is needed).
//
// Compile/run (any simulator), from the folder that holds golden_vectors/:
//   iverilog -g2005 -o tb.vvp transceiver_tb.v <your RTL files> && vvp tb.vvp
//   vcs  -full64 transceiver_tb.v <rtl> +define+DUMP && ./simv
// Options: +define+GV_DIR=\"path/\"  +define+REVERSE_BITS  +define+DUMP
//============================================================================
`timescale 1ns/1ps

`ifndef GV_DIR
  `define GV_DIR "golden_vectors/"
`endif

// open a golden file or stop the simulation with a clear message
`define OPEN_GV(fd, name) \
  begin \
    fd = $fopen({`GV_DIR, name}, "r"); \
    if (fd == 0) begin \
      $display("FATAL: cannot open %0s%0s", `GV_DIR, name); \
      $finish; \
    end \
  end

module transceiver_tb ();

  //--------------------------------------------------------------------------
  // Parameters
  //--------------------------------------------------------------------------
  parameter  CLK_PERIOD = 10;     // ns
  parameter  TX_TIMEOUT = 20;     // cycles to wait for the first Tx word
  parameter  RX_WINDOW  = 6;      // cycles watched after the payload word
  parameter  MAX_VEC    = 1024;   // max lines per golden file
  localparam [10:0] HDR_DATA = 11'h7EB;

  //--------------------------------------------------------------------------
  // DUT signals
  //--------------------------------------------------------------------------
  reg         clk;
  reg         rst_n;
  // tx
  reg         Tx_start;
  reg  [10:0] Tx_data;
  wire        Tx_busy;
  wire [14:0] Tx_link_out;
  // rx
  reg  [14:0] Rx_link_drv;        // value driven by the TB
  reg         loopback;           // 1: Rx_link_in <- Tx_link_out
  wire [14:0] Rx_link_in = loopback ? Tx_link_out : Rx_link_drv;
  wire [10:0] Rx_data;            // DUT output -> must be a wire
  wire        Rx_valid;
  wire        Rx_error;

  Transceiver dut (
    .clk        (clk),
    .rst_n      (rst_n),
    // tx
    .Tx_start   (Tx_start),
    .Tx_data    (Tx_data),
    .Tx_busy    (Tx_busy),
    .Tx_link_out(Tx_link_out),
    // rx
    .Rx_link_in (Rx_link_in),
    .Rx_data    (Rx_data),
    .Rx_valid   (Rx_valid),
    .Rx_error   (Rx_error)
  );

  //--------------------------------------------------------------------------
  // Clock, optional waveform dump, watchdog
  //--------------------------------------------------------------------------
  initial clk = 1'b0;
  always #(CLK_PERIOD/2) clk = ~clk;

`ifdef DUMP
  initial begin
    $dumpfile("transceiver_tb.vcd");
    $dumpvars(0, transceiver_tb);
  end
`endif

  initial begin
    #(CLK_PERIOD * 500000);
    $display("FATAL: watchdog timeout, simulation hung");
    $finish;
  end

  //--------------------------------------------------------------------------
  // Reference model from the spec (used only for the golden sanity check)
  //--------------------------------------------------------------------------
  function [3:0] parity;
    input [10:0] d;
    begin
      parity[3] = d[0]^d[1]^d[2]^d[4]^d[6]^d[7]^d[10];
      parity[2] = d[2]^d[3]^d[4]^d[5]^d[7]^d[9]^d[10];
      parity[1] = d[1]^d[2]^d[3]^d[4]^d[6]^d[8]^d[9];
      parity[0] = d[0]^d[1]^d[2]^d[3]^d[5]^d[7]^d[8];
    end
  endfunction

  function [14:0] encode;
    input [10:0] d;
    encode = {d, parity(d)};
  endfunction

  // reverse the lowest n bits of v (used for +define+REVERSE_BITS)
  function [63:0] rev_n;
    input [63:0] v;
    input integer n;
    integer k;
    begin
      rev_n = 64'd0;
      for (k = 0; k < n; k = k + 1) rev_n[k] = v[n-1-k];
    end
  endfunction

  // bit-reverse each 15-bit word of a 2-word frame separately
  function [29:0] rev_frame;
    input [29:0] f;
    reg   [63:0] hi, lo;
    begin
      hi = rev_n({34'd0, f}  >> 15, 15);
      lo = rev_n({49'd0, f[14:0]},  15);
      rev_frame = {hi[14:0], lo[14:0]};
    end
  endfunction

  //--------------------------------------------------------------------------
  // Golden-file reader: reads one whitespace-separated 0/1 token.
  // bits[0] = last character of the token (MSB-first string).
  //--------------------------------------------------------------------------
  reg [8*64-1:0] tok;

  task read_bits;
    input  integer fd;
    output [63:0]  bits;
    output integer len;     // number of characters read, -1 at end of file
    integer r, k;
    reg [7:0] ch;
    begin
      bits = 64'd0;
      len  = 0;
      tok  = 0;
      r = $fscanf(fd, "%s", tok);
      if (r != 1) len = -1;
      else begin
        for (k = 0; k < 64; k = k + 1) begin
          ch = tok[8*k +: 8];
          if (ch == "1")      begin bits[k] = 1'b1; len = len + 1; end
          else if (ch == "0") begin bits[k] = 1'b0; len = len + 1; end
          else if (ch != 8'd0) begin
            $display("ERROR: illegal character '%c' in golden file", ch);
            len = len + 1;
          end
        end
      end
    end
  endtask

  //--------------------------------------------------------------------------
  // Storage and score-keeping
  //--------------------------------------------------------------------------
  reg  [10:0] msg_mem  [0:MAX_VEC-1];
  reg  [29:0] gold_mem [0:MAX_VEC-1];   // rx_correct = expected Tx output
  integer     n_msg, n_gold;

  integer total_pass, total_fail;
  integer sec_pass,   sec_fail;

  task sec_begin;
    input [8*24-1:0] name;
    begin
      sec_pass = 0;
      sec_fail = 0;
      $display("");
      $display("---------------- %0s ----------------", name);
    end
  endtask

  task sec_end;
    input [8*24-1:0] name;
    begin
      $display("  %-18s : %0d passed, %0d failed", name, sec_pass, sec_fail);
      total_pass = total_pass + sec_pass;
      total_fail = total_fail + sec_fail;
    end
  endtask

  //--------------------------------------------------------------------------
  // Basic stimulus tasks
  //--------------------------------------------------------------------------
  task do_reset;
    begin
      loopback    = 1'b0;
      Tx_start    = 1'b0;
      Tx_data     = 11'd0;
      Rx_link_drv = 15'd0;
      rst_n       = 1'b0;
      repeat (3) @(negedge clk);
      rst_n       = 1'b1;
      repeat (2) @(negedge clk);
    end
  endtask

  // Watch the Rx outputs once per cycle (at the negedge, after the DUT's
  // registered outputs have settled).
  reg         rx_err_seen, rx_val_seen;
  reg  [10:0] rx_last_data;
  integer     rx_n_valid;

  task rx_monitor_clear;
    begin
      rx_err_seen  = 1'b0;
      rx_val_seen  = 1'b0;
      rx_last_data = 11'd0;
      rx_n_valid   = 0;
    end
  endtask

  task rx_sample;
    begin
      if (Rx_error === 1'b1) rx_err_seen = 1'b1;
      if (Rx_valid === 1'b1) begin
        rx_val_seen  = 1'b1;
        rx_last_data = Rx_data;
        rx_n_valid   = rx_n_valid + 1;
      end
    end
  endtask

  // Pass rule for one received frame
  //   exp_err = 0 : Rx_error never asserted, Rx_valid asserted, and the data
  //                 shown with the last Rx_valid pulse equals exp_data.
  //                 (A payload that equals the header and is mistaken for a
  //                 new header makes the following idle word 0x000 look like
  //                 data, so the last valid data becomes 0 and this fails.)
  //   exp_err = 1 : Rx_error asserted at least once. Data is not compared.
  task rx_judge;
    input [8*24-1:0] name;
    input integer    idx;
    input [29:0]     frame;
    input [10:0]     exp_data;
    input            exp_err;
    reg ok;
    begin
      if (exp_err)
        ok = rx_err_seen;
      else
        ok = !rx_err_seen && rx_val_seen && (rx_last_data === exp_data);

      if (ok) sec_pass = sec_pass + 1;
      else begin
        sec_fail = sec_fail + 1;
        $display("  FAIL %0s #%0d  frame=%b_%b  expected data=%b err=%b | got valid=%b(x%0d) data=%b err=%b",
                 name, idx, frame[29:15], frame[14:0], exp_data, exp_err,
                 rx_val_seen, rx_n_valid, rx_last_data, rx_err_seen);
      end
    end
  endtask

  // Drive one 2-word frame on Rx_link_in, then idle for RX_WINDOW cycles
  task rx_send_frame;
    input [29:0] frame;
    integer c;
    begin
      rx_monitor_clear;
      @(negedge clk) Rx_link_drv = frame[29:15];      // header word
      @(negedge clk) begin rx_sample; Rx_link_drv = frame[14:0]; end  // payload
      for (c = 0; c < RX_WINDOW; c = c + 1)
        @(negedge clk) begin rx_sample; Rx_link_drv = 15'd0; end      // idle
    end
  endtask

  //--------------------------------------------------------------------------
  // Section 0: load msg.txt + rx_correct.txt and sanity-check the golden data
  //--------------------------------------------------------------------------
  task load_and_check_golden;
    integer fd_m, fd_g, len_m, len_g, i;
    integer ok_direct, ok_reversed;
    reg [63:0] b;
    reg [10:0] m;
    reg [29:0] g, spec_frame, alt_frame;
    reg [63:0] alt_m;
    begin
      sec_begin("0. golden sanity check");
      `OPEN_GV(fd_m, "msg.txt")
      `OPEN_GV(fd_g, "rx_correct.txt")
      n_msg = 0;
      ok_direct = 0;
      ok_reversed = 0;
      len_m = 0;
      while (len_m >= 0 && n_msg < MAX_VEC) begin
        read_bits(fd_m, b, len_m);
        if (len_m >= 0) begin
          if (len_m != 11)
            $display("  WARNING: msg.txt line %0d has %0d bits (expected 11)", n_msg+1, len_m);
`ifdef REVERSE_BITS
          b = rev_n(b, 11);
`endif
          m = b[10:0];
          read_bits(fd_g, b, len_g);
          if (len_g != 30)
            $display("  WARNING: rx_correct.txt line %0d has %0d bits (expected 30 = 2 x 15)", n_msg+1, len_g);
`ifdef REVERSE_BITS
          b = {34'd0, rev_frame(b[29:0])};
`endif
          g = b[29:0];
          msg_mem[n_msg]  = m;
          gold_mem[n_msg] = g;

          spec_frame = {encode(HDR_DATA), encode(m)};
          // what the line would look like if MATLAB wrote every field LSB first
          alt_m      = rev_n(m, 11);
          alt_frame  = rev_frame({encode(HDR_DATA), encode(alt_m[10:0])});
          if (g === spec_frame) begin
            ok_direct = ok_direct + 1;
            sec_pass  = sec_pass + 1;
          end else begin
            sec_fail = sec_fail + 1;
            if (g === alt_frame) ok_reversed = ok_reversed + 1;
            $display("  MISMATCH line %0d: msg=%b  MATLAB=%b_%b  spec=%b_%b",
                     n_msg+1, m, g[29:15], g[14:0], spec_frame[29:15], spec_frame[14:0]);
          end
          n_msg = n_msg + 1;
        end
      end
      $fclose(fd_m);
      $fclose(fd_g);
      n_gold = n_msg;
      $display("  %0d messages loaded", n_msg);
      if (ok_reversed > 0)
        $display("  NOTE: %0d line(s) match the spec only with each word bit-reversed: toggle +define+REVERSE_BITS",
                 ok_reversed);
      else if (sec_fail > 0)
        $display("  NOTE: MATLAB encoding disagrees with the spec parity equations: fix Tx()/Rx() in MATLAB first");
      sec_end("0. golden sanity check");
    end
  endtask

  //--------------------------------------------------------------------------
  // Section 1: TX test
  //--------------------------------------------------------------------------
  task tx_test;
    integer i, c;
    reg [14:0] w0, w1;
    reg        got, busy0, busy1, ok;
    begin
      sec_begin("1. TX vs rx_correct");
      do_reset;
      for (i = 0; i < n_msg; i = i + 1) begin
        // pulse Tx_start for one cycle with the message
        @(negedge clk) begin Tx_data = msg_mem[i]; Tx_start = 1'b1; end
        got = 1'b0;
        c   = 0;
        while (!got && c < TX_TIMEOUT) begin
          @(negedge clk) begin
            Tx_start = 1'b0;
            if (Tx_link_out !== 15'd0) begin
              w0 = Tx_link_out; busy0 = Tx_busy; got = 1'b1;
            end
          end
          c = c + 1;
        end
        @(negedge clk) begin w1 = Tx_link_out; busy1 = Tx_busy; end

        ok = got && ({w0, w1} === gold_mem[i]) && (busy0 === 1'b1) && (busy1 === 1'b1);
        if (ok) sec_pass = sec_pass + 1;
        else begin
          sec_fail = sec_fail + 1;
          if (!got)
            $display("  FAIL TX #%0d msg=%b: no frame on Tx_link_out within %0d cycles",
                     i, msg_mem[i], TX_TIMEOUT);
          else
            $display("  FAIL TX #%0d msg=%b  got=%b_%b busy=%b%b  expected=%b_%b busy=11",
                     i, msg_mem[i], w0, w1, busy0, busy1,
                     gold_mem[i][29:15], gold_mem[i][14:0]);
        end

        // wait for the transmitter to go idle, check the link returns to 0
        c = 0;
        while (Tx_busy === 1'b1 && c < TX_TIMEOUT) begin
          @(negedge clk);
          c = c + 1;
        end
        @(negedge clk);
        if (Tx_link_out !== 15'd0) begin
          $display("  FAIL TX #%0d: link not idle (15'h0000) after frame, Tx_link_out=%h",
                   i, Tx_link_out);
          sec_fail = sec_fail + 1;
        end
      end
      sec_end("1. TX vs rx_correct");
    end
  endtask

  //--------------------------------------------------------------------------
  // Section 2: one RX case = rx_<case>.txt + exp_<case>.txt
  //--------------------------------------------------------------------------
  task rx_test;
    input integer    fd_rx;
    input integer    fd_exp;
    input [8*24-1:0] name;
    integer    idx, len_rx, len_d, len_e;
    reg [63:0] b;
    reg [29:0] frame;
    reg [10:0] exp_d;
    reg        exp_e;
    begin
      sec_begin(name);
      do_reset;
      idx    = 0;
      len_rx = 0;
      while (len_rx >= 0 && idx < MAX_VEC) begin
        read_bits(fd_rx, b, len_rx);
        if (len_rx >= 0) begin
          if (len_rx != 30)
            $display("  WARNING: %0s line %0d has %0d bits (expected 30)", name, idx+1, len_rx);
`ifdef REVERSE_BITS
          b = {34'd0, rev_frame(b[29:0])};
`endif
          frame = b[29:0];

          read_bits(fd_exp, b, len_d);
          if (len_d != 11)
            $display("  WARNING: exp line %0d data field has %0d bits (expected 11)", idx+1, len_d);
`ifdef REVERSE_BITS
          b = rev_n(b, 11);
`endif
          exp_d = b[10:0];
          read_bits(fd_exp, b, len_e);
          if (len_e != 1)
            $display("  WARNING: exp line %0d error flag has %0d chars (expected 1)", idx+1, len_e);
          exp_e = b[0];

          rx_send_frame(frame);
          rx_judge(name, idx, frame, exp_d, exp_e);
          idx = idx + 1;
        end
      end
      $fclose(fd_rx);
      $fclose(fd_exp);
      sec_end(name);
    end
  endtask

  //--------------------------------------------------------------------------
  // Section 3: loopback Tx -> Rx
  //--------------------------------------------------------------------------
  task loopback_test;
    integer i, c;
    begin
      sec_begin("3. loopback Tx->Rx");
      do_reset;
      loopback = 1'b1;
      for (i = 0; i < n_msg; i = i + 1) begin
        rx_monitor_clear;
        @(negedge clk) begin Tx_data = msg_mem[i]; Tx_start = 1'b1; end
        @(negedge clk) begin rx_sample; Tx_start = 1'b0; end
        for (c = 0; c < TX_TIMEOUT; c = c + 1)
          @(negedge clk) rx_sample;
        rx_judge("loopback", i, gold_mem[i], msg_mem[i], 1'b0);
      end
      loopback = 1'b0;
      sec_end("3. loopback Tx->Rx");
    end
  endtask

  //--------------------------------------------------------------------------
  // Main sequence
  //--------------------------------------------------------------------------
  integer fd_rx, fd_exp;

  initial begin
    total_pass = 0;
    total_fail = 0;
    loopback   = 1'b0;
    Tx_start   = 1'b0;
    Tx_data    = 11'd0;
    Rx_link_drv= 15'd0;
    rst_n      = 1'b0;

    $display("=== Transceiver testbench, golden vectors from %0s ===", `GV_DIR);

    load_and_check_golden;
    tx_test;

    `OPEN_GV(fd_rx,  "rx_correct.txt")
    `OPEN_GV(fd_exp, "exp_correct.txt")
    rx_test(fd_rx, fd_exp, "2a. RX correct");

    `OPEN_GV(fd_rx,  "rx_header_err.txt")
    `OPEN_GV(fd_exp, "exp_header_err.txt")
    rx_test(fd_rx, fd_exp, "2b. RX header_err");

    `OPEN_GV(fd_rx,  "rx_data_err.txt")
    `OPEN_GV(fd_exp, "exp_data_err.txt")
    rx_test(fd_rx, fd_exp, "2c. RX data_err");

    `OPEN_GV(fd_rx,  "rx_2bit_err.txt")
    `OPEN_GV(fd_exp, "exp_2bit_err.txt")
    rx_test(fd_rx, fd_exp, "2d. RX 2bit_err");

    `OPEN_GV(fd_rx,  "rx_data_eq_header.txt")
    `OPEN_GV(fd_exp, "exp_data_eq_header.txt")
    rx_test(fd_rx, fd_exp, "2e. RX data_eq_header");

    loopback_test;

    $display("");
    $display("==================================================");
    $display("  TOTAL: %0d passed, %0d failed", total_pass, total_fail);
    if (total_fail == 0) $display("  RESULT: ALL TESTS PASSED");
    else                 $display("  RESULT: TESTS FAILED");
    $display("==================================================");
    $finish;
  end

endmodule
 */


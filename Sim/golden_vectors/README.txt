Golden Reference Vectors
========================
Generated: 28-Dec-2026 16:59:45

Format: one test case per line, bits concatenated as 0/1 string.
Rx input rows = Tx_out flattened row-major (header row then data row).
Expected rows = decoded data bits followed by err flag.

Files:
  msg_tests.txt              original 11-bit messages
  rx_correct.txt             clean Rx input
  rx_header_err.txt          1-bit flips in header row
  rx_data_err.txt            1-bit flips in data row
  rx_2bit_err.txt            2 random bit flips
  rx_data_eq_header.txt      header bits forced = data bits
  exp_*.txt                  golden expected Rx output

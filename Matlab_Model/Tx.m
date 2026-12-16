function Tx_Out = Tx(Data)
%TX Summary of this function goes here
%   Detailed explanation goes here
msg = Data;
HDR = [ 1 1 1 1 1 1 0 1 0 1 1 ];
HDR_enc = encode(HDR, 15, 11, 'hamming');
HDR_enc_rtl = [HDR_enc(5:end), HDR_enc(1:4) ];


msg_enc = encode(msg, 15, 11, 'hamming');
msg_enc_rtl = [msg_enc(5:end), msg_enc(1:4) ];

Tx_Out = [HDR_enc_rtl ;msg_enc_rtl ];

end




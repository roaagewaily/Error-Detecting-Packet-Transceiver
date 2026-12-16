clc; clear; close all;
%% Tx
HDR = [ 1 1 1 1 1 1 0 1 0 1 1 ];
HDR_enc = encode(HDR, 15, 11, 'hamming');
HDR_enc_rtl = [HDR_enc(5:end), HDR_enc(1:4) ];
p_3_H = mod (HDR(11)+HDR(10)+HDR(9)+HDR(7)+HDR(5)+HDR(4)+HDR(1),2);
p_2_H = mod (HDR(9)+HDR(8)+HDR(7)+HDR(6)+HDR(4)+HDR(2)+HDR(1),2);
p_1_H = mod (HDR(10)+HDR(9)+HDR(8)+HDR(7)+HDR(5)+HDR(3)+HDR(2),2);
p_0_H = mod (HDR(11)+HDR(10)+HDR(9)+HDR(8)+HDR(6)+HDR(4)+HDR(3),2);

msg = randi([0 1],1,11);
encoded = encode(msg, 15, 11, 'hamming');
p_3_M = mod (msg(11)+msg(10)+msg(9)+msg(7)+msg(5)+msg(4)+msg(1),2);
p_2_M = mod (msg(9)+msg(8)+msg(7)+msg(6)+msg(4)+msg(2)+msg(1),2);
p_1_M = mod (msg(10)+msg(9)+msg(8)+msg(7)+msg(5)+msg(3)+msg(2),2);
p_0_M = mod (msg(11)+msg(10)+msg(9)+msg(8)+msg(6)+msg(4)+msg(3),2);

msg_enc_rtl = [encoded(5:end), encoded(1:4) ];

Tx_Out = [HDR_enc_rtl ;msg_enc_rtl ];

%% Rx
Rx_in = Tx_Out;
Rx_encoded = encode(encoded(5:end), 15, 11, 'hamming');
Rx_parity =  Rx_encoded(1:4);
Tx_parity = encoded(1:4);
parity_comp = bitxor(Tx_parity,Rx_parity);
if (parity_comp == [0 0 0 0])
Rx_valid = 1;
Rx_err = 0;
else 
    Rx_valid = 0;
    Rx_err =1;
end


%% 
%p_3 = mod (msg(1)+msg(2)+msg(3)+msg(5)+msg(7)+msg(8)+msg(11),2);
%p_2 = mod (msg(3)+msg(4)+msg(5)+msg(6)+msg(8)+msg(10)+msg(11),2);
%p_1 = mod (msg(2)+msg(3)+msg(4)+msg(5)+msg(7)+msg(9)+msg(10),2);
%p_0 = mod (msg(1)+msg(2)+msg(3)+msg(4)+msg(6)+msg(8)+msg(9),2);
function [Data,Rx_err] = Rx(Tx_out)
%RX Summary of this function goes here
%   Detailed explanation goes here
HDR = Tx_out(1, :);
HDR_encoded = encode(HDR(1:11), 15, 11, 'hamming');
HDR_parity_Rx =  HDR_encoded(1:4);
HDR_parity_Tx = HDR(12:end);
HDR_parity_comp = bitxor(HDR_parity_Tx,HDR_parity_Rx);
if all(HDR_parity_comp == 0,'all')
    HDR_det  = 1;
else 
    HDR_det  = 0;
end

if (HDR_det)
    Data_Rx = Tx_out(2, :);
    Data_enc_Rx = encode(Data_Rx(1:11), 15, 11, 'hamming');
    Data_Parity_Rx= Data_enc_Rx(1:4);
    Data_Parity_Tx= Data_Rx(12:end);
    Data_parity_comp = bitxor(Data_Parity_Tx,Data_Parity_Rx);
    if all( Data_parity_comp == 0, 'all')
    
        Data = Data_Rx(1:11);
        Rx_err = 0;

    else
        Data = Data_Rx(1:11);
        Rx_err = 1;
    end
else 
    Data = zeros(1,11);
    Rx_err = 1;
end



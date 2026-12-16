clc; clear; close all;

msg = randi([0 1],1,11);




Tx_out = Tx(msg);
%Tx_out(1,1) = ~Tx_out(1,1);
%Tx_out(2,10) = ~Tx_out(2,10);


[Data,err] = Rx(Tx_out);

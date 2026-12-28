clc; clear; close all;

%% ===================== USER CONFIG =====================
N       = 20;                  % number of test cases
out_dir = 'golden_vectors';
if ~exist(out_dir,'dir'), mkdir(out_dir); end
% =======================================================

%% ---- Open all files ----
file_tags = {'msg', ...
             'rx_correct', 'rx_header_err', 'rx_data_err', ...
             'rx_2bit_err', 'rx_data_eq_header', ...
             'exp_correct','exp_header_err','exp_data_err', ...
             'exp_2bit_err','exp_data_eq_header'};
fid = struct();
for k = 1:numel(file_tags)
    fid.(file_tags{k}) = fopen(fullfile(out_dir,[file_tags{k} '.txt']),'w');
end
flatten    = @(m) reshape(m.', 1, []);          % row-major
write_bits = @(f,bits) fprintf(f, '%s\n', sprintf('%d', flatten(bits)));

%% ---- Build deterministic + random message list ----
msg_list = zeros(N, 11);
msg_list(1,:) = zeros(1,11);                       % all zeros
msg_list(2,:) = ones(1,11);                        % all ones
msg_list(3,:) = [1 0 1 0 1 0 1 0 1 0 1];           % alternating 1010…
msg_list(4,:) = [0 1 0 1 0 1 0 1 0 1 0];           % alternating 0101…
for i = 5:N
    msg_list(i,:) = randi([0 1],1,11);
end

%% ---- Generate all variants ----
for i = 1:N
    msg    = msg_list(i,:);
    Tx_out = Tx(msg);
    [~, n_cols] = size(Tx_out);

    % ---- Variant 1: correct ----
    v1 = Tx_out;                   [d1,e1] = Rx(v1);

    % ---- Variant 2: 1-bit header error ----
    v2 = Tx_out;
    p  = randi(n_cols);  v2(1,p) = ~v2(1,p);
    [d2,e2] = Rx(v2);

    % ---- Variant 3: 1-bit data error ----
    v3 = Tx_out;
    p  = randi(n_cols);  v3(2,p) = ~v3(2,p);
    [d3,e3] = Rx(v3);

    % ---- Variant 4: 2-bit error (random positions across both rows) ----
    v4  = Tx_out;
    r   = randi(2);                    % 1 = header row, 2 = payload row
    pos = randperm(n_cols,2);
    v4(r,pos) = ~v4(r,pos);
    [d4,e4] = Rx(v4);
    % ---- Variant 5: data bits == header bits ----
    v5 = Tx_out;
    if size(v5,1) >= 2
        v5(2,:) = v5(1,:);          % force data = header
    end
    [d5,e5] = Rx(v5);

    % ---- Write msg ----
    write_bits(fid.msg, msg);

    % ---- Write Rx inputs (row-major flatten: header row then data row) ----
    write_bits(fid.rx_correct,        v1);
    write_bits(fid.rx_header_err,     v2);
    write_bits(fid.rx_data_err,       v3);
    write_bits(fid.rx_2bit_err,       v4);
    write_bits(fid.rx_data_eq_header, v5);
    

    % ---- Write expected outputs (decoded data + err flag) ----
    fprintf(fid.exp_correct,        '%s %d\n', sprintf('%d',d1), e1);
    fprintf(fid.exp_header_err,     '%s %d\n', sprintf('%d',d2), e2);
    fprintf(fid.exp_data_err,       '%s %d\n', sprintf('%d',d3), e3);
    fprintf(fid.exp_2bit_err,       '%s %d\n', sprintf('%d',d4), e4);
    fprintf(fid.exp_data_eq_header, '%s %d\n', sprintf('%d',d5), e5);
end

fclose('all');

%% ---- Write a README for the RTL engineer ----
fid = fopen(fullfile(out_dir,'README.txt'),'w');
fprintf(fid,'Golden Reference Vectors\n');
fprintf(fid,'========================\n');
fprintf(fid,'Generated: %s\n\n', datestr(now));
fprintf(fid,'Format: one test case per line, bits concatenated as 0/1 string.\n');
fprintf(fid,'Rx input rows = Tx_out flattened row-major (header row then data row).\n');
fprintf(fid,'Expected rows = decoded data bits followed by err flag.\n\n');
fprintf(fid,'Files:\n');
fprintf(fid,'  msg_tests.txt              original 11-bit messages\n');
fprintf(fid,'  rx_correct.txt             clean Rx input\n');
fprintf(fid,'  rx_header_err.txt          1-bit flips in header row\n');
fprintf(fid,'  rx_data_err.txt            1-bit flips in data row\n');
fprintf(fid,'  rx_2bit_err.txt            2 random bit flips\n');
fprintf(fid,'  rx_data_eq_header.txt      header bits forced = data bits\n');
fprintf(fid,'  exp_*.txt                  golden expected Rx output\n');
fclose(fid);

%% ---- Summary ----
fprintf('Golden vectors written to: %s\n', out_dir);
fprintf('  %d test cases per file (%d files)\n', N, numel(file_tags));
fprintf('  Deterministic cases: all-0s, all-1s, 1010…, 0101…\n');
function snr_evaluation(S_original, S_est)
% Permutation-safe SNR & SIR evaluation for ICA

% -------- Length synchronization --------
L = min(size(S_original,2), size(S_est,2));
S_original = S_original(:,1:L);
S_est      = S_est(:,1:L);

% -------- Normalize signals --------
S_original = S_original ./ max(abs(S_original),[],2);
S_est      = S_est ./ max(abs(S_est),[],2);

% -------- Correlation matrix --------
C = abs(corrcoef([S_original' S_est']));
C = C(1:2, 3:4);   % Correlation between original & estimated

% -------- Permutation resolution --------
[~, idx] = max(C, [], 2);

S_est_matched = zeros(size(S_est));
for k = 1:2
    S_est_matched(k,:) = S_est(idx(k),:);
end

% -------- SNR calculation --------
for k = 1:2
    signal = S_original(k,:);
    error  = signal - S_est_matched(k,:);
    SNR(k) = 10*log10(sum(signal.^2) / sum(error.^2));
end

% -------- SIR calculation --------
interf = S_est_matched(1,:) - S_original(1,:);
SIR = 10*log10(sum(S_original(1,:).^2) / sum(interf.^2));

% -------- Display --------
disp(['SNR Source 1 (dB): ', num2str(SNR(1))]);
disp(['SNR Source 2 (dB): ', num2str(SNR(2))]);
disp(['SIR (dB): ', num2str(SIR)]);

end

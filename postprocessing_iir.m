function S_clean = postprocessing_iir(S_est, fs, N)
% IIR Speech Enhancement Filter (Module 5)

lowF  = max(200, 0.01*fs);
highF = min(4000, 0.45*fs);

[b,a] = butter(N, [lowF highF]/(fs/2), 'bandpass');

S_clean(1,:) = filter(b,a,S_est(1,:));
S_clean(2,:) = filter(b,a,S_est(2,:));

figure;
freqz(b,a,1024,fs);
title('Butterworth IIR Filter');

end

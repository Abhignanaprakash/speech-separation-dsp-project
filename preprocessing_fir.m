function y = preprocessing_fir(x, fs, N)
% Adaptive FIR Bandpass Filter (Module 4)

lowF  = max(200, 0.01*fs);
highF = min(4000, 0.45*fs);

fc = [lowF highF] / (fs/2);
w  = hamming(N);

b = fir1(N-1, fc, 'bandpass', w);
y = filter(b,1,x);

figure;
freqz(b,1,1024,fs);
title('Adaptive FIR Bandpass Filter');

end

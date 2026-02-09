function fft_analysis(Xmix, fs)
% FREQUENCY DOMAIN ANALYSIS (MODULE 3)

N = length(Xmix(1,:));
f = linspace(0,fs,N);

Xf1 = abs(fft(Xmix(1,:)));
Xf2 = abs(fft(Xmix(2,:)));

figure;
subplot(2,1,1);
plot(f,Xf1);
title('FFT of Mixed Signal 1');

subplot(2,1,2);
plot(f,Xf2);
title('FFT of Mixed Signal 2');

end

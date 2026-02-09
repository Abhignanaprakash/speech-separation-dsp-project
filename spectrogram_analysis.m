function spectrogram_analysis(Xmix, S_clean, fs)
% STFT ANALYSIS (MODULE 3)

figure;
spectrogram(Xmix(1,:),256,200,256,fs,'yaxis');
title('Spectrogram of Mixed Signal');

figure;
spectrogram(S_clean(1,:),256,200,256,fs,'yaxis');
title('Spectrogram of Separated Signal');

end

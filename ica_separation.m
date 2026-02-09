function S_est = ica_separation(Xmix)
% Independent Component Analysis (Module 8)

Xmix = Xmix - mean(Xmix,2);

[icasig,~,~] = fastica(Xmix, ...
    'approach','symm', ...
    'g','tanh', ...
    'numOfIC',2);

S_est = icasig;

figure;
plot(S_est(1,:));
title('ICA Separated Signal');

end

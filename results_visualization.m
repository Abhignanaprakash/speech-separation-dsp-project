function results_visualization(x, Xmix, S_clean, fs)
% FINAL COMPARATIVE VISUALIZATION

t = (0:length(x)-1)/fs;

figure;
subplot(3,1,1);
plot(t,x);
title('Original Signal');

subplot(3,1,2);
plot(t,Xmix(1,:));
title('Mixed Signal');

subplot(3,1,3);
plot(t,S_clean(1,:));
title('Separated Signal');

soundsc(S_clean(1,:), fs);

end

function [Xmix, A] = mixing_model(x1, x2, A)
% LTI Mixing System (Modules 1 & 2)

L = min(length(x1), length(x2));
x1 = x1(1:L);
x2 = x2(1:L);

S = [x1'; x2'];
Xmix = A * S;

figure;
plot(Xmix(1,:)); hold on;
plot(Xmix(2,:));
title('Mixed Signals (Time Domain)');
legend('Mix-1','Mix-2');

end

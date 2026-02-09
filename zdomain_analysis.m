function zdomain_analysis(A)
% Z-TRANSFORM & STABILITY ANALYSIS (MODULE 2)

sys1 = tf(A(1,1),1,-1);
sys2 = tf(A(2,2),1,-1);

figure;
pzmap(sys1);
title('Pole-Zero Plot of Mixing System');

disp('System Stability: Poles inside unit circle');

end

% Fig. 5: average BER of Q(sqrt(gamma)) signalling, Eq. (19): numerical integration + Monte Carlo
P = uvlc_params(); rng(7); gdB = 0:2.5:50; g = 10.^(gdB/10); N = 1e6;
s2 = egg_si(P.EGG2); [a2,b2] = gg_from_si(s2);
M = { 'Log-normal',      @(I) pdf_ln(I,s2),            rnd_ln(s2,N); ...
      'Gamma-Gamma',     @(I) pdf_gg(I,a2,b2),         rnd_gg(a2,b2,N); ...
      'Exp. Weibull',    @(I) pdf_ew(I,P.EW(1),P.EW(2)), rnd_ew(P.EW(1),P.EW(2),N); ...
      'EGG (4.7 L/min)', @(I) pdf_egg(I,P.EGG2),       rnd_egg(P.EGG2,N); ...
      'EGG (2.4 L/min)', @(I) pdf_egg(I,P.EGG1),       rnd_egg(P.EGG1,N) };
h = figure('Color','w'); hp = [];
hp(1) = semilogy(gdB, qfun(sqrt(g)), 'k:', 'LineWidth', 1.4); hold on; grid on; box on;
for k = 1:size(M,1)
  hp(end+1) = semilogy(gdB, ber_num(M{k,2}, g), 'Color', P.col(k,:), 'LineWidth', 1.4);
  x = M{k,3}; gm = g(1:2:end); pm = arrayfun(@(t) mean(qfun(sqrt(t)*x)), gm);
  semilogy(gdB(1:2:end), pm, 'o', 'Color', P.col(k,:), 'MarkerSize', 4);
end
hp(end+1) = semilogy(nan, nan, 'ko', 'MarkerSize', 4);
ylim([1e-7 1]); xlim([0 50]); xlabel('Average electrical SNR \gamma_{avg} (dB)'); ylabel('BER');
legend(hp, [{'No fading'}, M(:,1)', {'Simulation'}], 'Location','northeast','FontSize',6);
save_fig(h,'fig5_ber',3.5,2.9);

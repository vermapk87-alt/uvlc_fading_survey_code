% Fig. 7: ergodic capacity, Eq. (21) with tau = 1.
% Lines: numerical integration  C = int log2(1+g I^2) f_I(I) dI  (and an extra
%        average over u in (0,1) for pointing error, hp = U^(1/xi^2)).
% Markers: Monte Carlo simulation (1e6 samples).
P = uvlc_params(); rng(7); N = 1e6;
gdB = 0:0.5:40; g = 10.^(gdB/10); gdBs = 0:4:40; gs = 10.^(gdBs/10);
I = igrid(); xi = 1.5; u = linspace(1e-6,1,600); hpu = u.^(1/xi^2);
f1 = pdf_egg(I,P.EGG1); f2 = pdf_egg(I,P.EGG2);
C1 = zeros(size(g)); C2 = C1; C3 = C1;
for n = 1:numel(g)
  C1(n) = trapz(I, log2(1+g(n)*I.^2).*f1);
  C2(n) = trapz(I, log2(1+g(n)*I.^2).*f2);
  inner = trapz(I, log2(1+g(n)*(hpu(:)*I).^2).*repmat(f2,numel(u),1), 2);   % E_I[.] for each u
  C3(n) = trapz(u, inner.');
end
X = { rnd_egg(P.EGG1,N), rnd_egg(P.EGG2,N), rnd_egg(P.EGG2,N).*rnd_pe(xi,1,N) };
Cs = {C1, C2, C3};
lab = {'No fading','EGG (2.4 L/min)','EGG (4.7 L/min)','EGG (4.7) x pointing, \xi = 1.5','Simulation'};
h = figure('Color','w'); hp = plot(gdB, log2(1+g), 'k:', 'LineWidth', 1.4); hold on; grid on; box on;
for k = 1:3
  hp(end+1) = plot(gdB, Cs{k}, 'Color', P.col(k+1,:), 'LineWidth', 1.4);
  plot(gdBs, arrayfun(@(t) mean(log2(1+t*X{k}.^2)), gs), 'o', 'Color', P.col(k+1,:), 'MarkerSize', 4);
end
hp(end+1) = plot(nan, nan, 'ko', 'MarkerSize', 4);
xlabel('Average electrical SNR \gamma_{avg} (dB)'); ylabel('Ergodic capacity (bit/s/Hz)');
ylim([0 18]); legend(hp, lab, 'Location','northwest','FontSize',6); save_fig(h,'fig7_capacity',3.5,2.9);

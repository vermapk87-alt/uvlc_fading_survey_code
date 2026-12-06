% Fig. 8: BER with L receive apertures under independent EGG fading (total received power fixed).
% MRC lines: exact, via Craig's form Q(sqrt(x)) = (1/pi) int_0^{pi/2} exp(-x/(2 sin^2 t)) dt, so
%   BER = (1/pi) int_0^{pi/2} [ M(t) ]^L dt,  M(t) = E[ exp(-g I^2 / (2 L sin^2 t)) ].
% EGC lines: Monte Carlo simulation with 1e7 samples (no product form exists).
% Markers: Monte Carlo simulation of MRC (1e6 samples).
P = uvlc_params(); rng(7); Ls = [1 2 4];
gdB = 0:0.5:40; g = 10.^(gdB/10); gdBs = 0:4:40; gs = 10.^(gdBs/10);
I = igrid(); f = pdf_egg(I,P.EGG2); t = linspace(1e-4, pi/2, 300).';
h = figure('Color','w'); hp = []; lab = {};
for k = 1:3
  L = Ls(k); B = zeros(size(g));
  for n = 1:numel(g)
    s = g(n)./(2*L*sin(t).^2);                       % 300 x 1
    M = zeros(size(t));
    for j = 1:numel(t), M(j) = trapz(I, exp(-s(j)*I.^2).*f); end
    B(n) = trapz(t, M.^L)/pi;
  end
  hp(end+1) = semilogy(gdB, B, 'Color', P.col(k,:), 'LineWidth', 1.4); hold on;
  lab{end+1} = sprintf('MRC, L = %d', L);
  X = zeros(1e6, L); for l = 1:L, X(:,l) = rnd_egg(P.EGG2, 1e6); end
  mrc = sum(X.^2,2)/L;
  semilogy(gdBs, arrayfun(@(x) mean(qfun(sqrt(x*mrc))), gs), 'o', 'Color', P.col(k,:), 'MarkerSize', 4);
  if L > 1
    Ne = 1e7; S = zeros(Ne,1); for l = 1:L, S = S + rnd_egg(P.EGG2, Ne); end
    egc = S.^2/L^2;
    hp(end+1) = semilogy(gdB, arrayfun(@(x) mean(qfun(sqrt(x*egc))), g), '--', 'Color', P.col(k,:), 'LineWidth', 1.4);
    lab{end+1} = sprintf('EGC, L = %d (sim.)', L);
  end
end
hp(end+1) = semilogy(nan, nan, 'ko', 'MarkerSize', 4); lab{end+1} = 'Simulation';
grid on; box on; ylim([1e-10 1]); set(gca,'YTick',10.^(-10:2:0),'YMinorGrid','off','YMinorTick','off'); xlabel('Average electrical SNR \gamma_{avg} (dB)'); ylabel('BER');
legend(hp, lab, 'Location','southwest','FontSize',5.8,'NumColumns',2); save_fig(h,'fig8_diversity',3.5,2.9);

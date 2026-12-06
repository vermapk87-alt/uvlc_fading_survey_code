% Fig. 6: outage probability, Eq. (20), under EGG fading with and without pointing error.
% Lines: analytical/numerical  P_out = Pr(I*hp < x),  x = sqrt(gth/g),  hp = A0*U^(1/xi^2):
%        P_out = int_0^1 F_I( x / u^(1/xi^2) ) du   (A0 = 1), with F_I the EGG CDF, Eq. (15).
% Markers: Monte Carlo simulation (2e6 samples).
P = uvlc_params(); rng(7); gth = 10^(5/10); N = 2e6;
gdB = 0:0.5:60; g = 10.^(gdB/10); gdBs = 0:4:60; gs = 10.^(gdBs/10);
xis = [inf 6 1.5 0.8]; u = linspace(1e-6,1,4000);
base = rnd_egg(P.EGG2, N);
h = figure('Color','w'); hp = []; lab = {};
for k = 1:4
  x = sqrt(gth./g);
  if isinf(xis(k))
    po = cdf_egg(x, P.EGG2); hh = base; lab{end+1} = 'EGG, no pointing error';
  else
    po = zeros(size(g));
    for n = 1:numel(g), po(n) = trapz(u, cdf_egg(x(n)./u.^(1/xis(k)^2), P.EGG2)); end
    hh = base.*rnd_pe(xis(k),1,N); lab{end+1} = sprintf('EGG x pointing, \\xi = %.1f', xis(k));
  end
  hp(end+1) = semilogy(gdB, po, 'Color', P.col(k,:), 'LineWidth', 1.4); hold on;
  ps = arrayfun(@(t) mean(hh.^2 < gth/t), gs); ps(ps==0) = nan;
  semilogy(gdBs, ps, 'o', 'Color', P.col(k,:), 'MarkerSize', 4);
end
hp(end+1) = semilogy(nan, nan, 'ko', 'MarkerSize', 4); lab{end+1} = 'Simulation';
grid on; box on; ylim([1e-5 1.2]); xlim([0 60]);
xlabel('Average electrical SNR \gamma_{avg} (dB)'); ylabel('Outage probability');
legend(hp, lab, 'Location','southwest','FontSize',6.5); save_fig(h,'fig6_outage',3.5,2.9);

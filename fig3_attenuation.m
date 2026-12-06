% Fig. 3: Beer-Lambert extinction loss, Eq. (4), for four water types (Table III)
P = uvlc_params(); c = [0.056 0.150 0.305 2.170];
names = {'Pure sea, c = 0.056 m^{-1}','Clear ocean, c = 0.150 m^{-1}','Coastal, c = 0.305 m^{-1}','Turbid harbour, c = 2.170 m^{-1}'};
L = linspace(0,60,400); h = figure('Color','w'); hold on; box on; grid on;
for k = 1:4, plot(L, -10*log10(exp(-c(k)*L)), 'Color', P.col(k,:), 'LineWidth', 1.4); end
ylim([0 80]); xlabel('Link distance L (m)'); ylabel('Extinction loss (dB)');
legend(names,'Location','northwest','FontSize',7);
set(gca,'FontSize',9); save_fig(h,'fig3_attenuation',3.5,2.7);

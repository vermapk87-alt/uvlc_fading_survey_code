% Fig. 4: PDFs of fading models with E[I]=1, Eqs. (9), (10), (12), (14)
P = uvlc_params(); rng(7); I = linspace(1e-3,3.2,800);
h = figure('Color','w');
s1 = egg_si(P.EGG1); [a1,b1] = gg_from_si(s1);
subplot(1,2,1); hold on; box on; grid on;
plot(I,pdf_ln(I,s1),'Color',P.col(1,:),'LineWidth',1.4);
plot(I,pdf_gg(I,a1,b1),'--','Color',P.col(2,:),'LineWidth',1.4);
plot(I,pdf_egg(I,P.EGG1),'Color',P.col(3,:),'LineWidth',1.4);
legend({sprintf('Log-normal (\\sigma_I^2=%.3f)',s1), sprintf('Gamma-Gamma (\\alpha=%.1f, \\beta=%.1f)',a1,b1), ...
        'EGG, 2.4 L/min'},'FontSize',6.5);
xlabel({'Normalised irradiance I','(a) equal scintillation index'}); ylabel('f_I(I)'); ylim([0 inf]);
s2 = egg_si(P.EGG2); [a2,b2] = gg_from_si(s2);
subplot(1,2,2); hold on; box on; grid on;
plot(I,pdf_ln(I,s2),'Color',P.col(1,:),'LineWidth',1.4);
plot(I,pdf_gg(I,a2,b2),'--','Color',P.col(2,:),'LineWidth',1.4);
plot(I,pdf_egg(I,P.EGG2),'Color',P.col(3,:),'LineWidth',1.4);
plot(I,pdf_ew(I,P.EW(1),P.EW(2)),'-.','Color',P.col(4,:),'LineWidth',1.4);
legend({sprintf('Log-normal (\\sigma_I^2=%.3f)',s2), sprintf('Gamma-Gamma (\\alpha=%.1f, \\beta=%.1f)',a2,b2), ...
        'EGG, 4.7 L/min', sprintf('Exp. Weibull (\\alpha=%.1f, \\beta=%.1f)',P.EW(1),P.EW(2))},'FontSize',6.5);
xlabel({'Normalised irradiance I','(b) stronger bubble-induced fading'}); ylabel('f_I(I)'); ylim([0 inf]);
save_fig(h,'fig4_pdfs',7.16,3.0);

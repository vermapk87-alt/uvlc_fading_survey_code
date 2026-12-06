% Fig. 2: taxonomy of fading in UVLC channels
h = figure('Color','w'); axes('Position',[0 0 1 1]); hold on; axis([-1 101 0 60]); axis off;
bx = @(x,y,w,hh,s,fc,fs) drawbox(x-w/2,y-hh/2,w,hh,s,fc,fs);
bx(50,56,30,5.5,'Fading in UVLC channels',[0.74 0.84 0.93],9);
X = [12 37.5 63 88.5]; T = {'Physical causes','Statistical models','Performance metrics','Mitigation'};
items = { {{'Absorption / scattering','(Beer-Lambert, VRTE, MC)'},{'Temperature & salinity','turbulence'},{'Air bubbles','(blockage, bimodal)'},{'Pointing error /','AoA fluctuation'},{'Sea-surface waves','(cross-boundary)'}}, ...
          {{'Weak: log-normal'},{'Moderate-strong:','Gamma-Gamma, Malaga'},{'Bubbles: Exp. Weibull,','Generalized Gamma'},{'Unified: EGG / mixture','models (measured)'},{'Composite: turbulence x','pointing (Meijer G / Fox H)'}}, ...
          {{'BER / SER'},{'Outage probability'},{'Ergodic capacity'},{'Diversity order,','asymptotics'},{'Secrecy, energy','harvesting'}}, ...
          {{'Aperture averaging'},{'Spatial diversity','(SIMO / MIMO)'},{'Relaying','(multihop, DF/AF)'},{'Coding, adaptive','modulation'},{'Tracking, RIS,','ML receivers'}} };
for j = 1:4
  plot([50 50 X(j) X(j)],[53 50 50 47.8],'k-','LineWidth',0.6);
  bx(X(j),45,21,5.5,T{j},[0.87 0.92 0.97],8.5);
  for i = 1:5
    y = 37 - (i-1)*7.4;
    % vertical spine starts at the bottom edge of the category box (y = 45 - 2.75)
    plot([X(j)-9.5 X(j)-9.5 X(j)-8],[(i==1)*42.25+(i>1)*(y+7.4) y y],'k-','LineWidth',0.6);
    bx(X(j)+2,y,20,5.8,items{j}{i},'w',6.8);
  end
end
save_fig(h,'fig2_taxonomy',7.16,3.7);

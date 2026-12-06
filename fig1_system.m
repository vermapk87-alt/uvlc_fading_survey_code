% Fig. 1: generic UVLC link and impairments (schematic drawn in MATLAB)
P = uvlc_params(); h = figure('Color','w');
ax = axes('Position',[0 0 1 1]); hold on; axis([0 100 0 42]); axis off;
fill([0 100 100 0],[0 0 34 34],[0.84 0.92 0.96],'EdgeColor','none');
xs = linspace(0,100,300); fill([xs fliplr(xs)],[34+0.8*sin(xs/3) 34*ones(1,300)],[0.61 0.78 0.89],'EdgeColor','none');
text(50,38.5,'Sea surface (waves, solar background)','HorizontalAlignment','center','FontSize',9);
drawbox(1,23,13,6,{'Data source','+ encoder'},'w',7.5); drawbox(1,14,13,6,{'Modulator','(OOK/PAM/OFDM)'},'w',7.5); drawbox(1,5,13,6,{'Driver +','LED / LD'},[1 0.95 0.8],7.5);
drawbox(86,5,13,6,{'PIN / APD /','SiPM / SPAD'},[0.89 0.94 0.85],7.5); drawbox(86,14,13,6,{'TIA, filter,','equaliser'},'w',7.5); drawbox(86,23,13,6,{'Detector +','decoder'},'w',7.5);
arr = @(x1,y1,x2,y2,c) drawarrow(x1,y1,x2,y2,c,'-',1);
arr(7.5,22.8,7.5,20.3,'k'); arr(7.5,13.8,7.5,11.3,'k'); arr(92.5,11.2,92.5,13.7,'k'); arr(92.5,20.2,92.5,22.7,'k');
fill([15 85 85],[8 4 12],[0.672 0.811 0.918],'EdgeColor','none');
arr(15.5,8,84.5,8,[0.12 0.31 0.47]);
for x0 = [30 48 63], drawarrow(x0,8.5,x0+6,15,[0.5 0.5 0.5],'--',0.8); end
text(33,16,'scattering','FontSize',7.5,'Color',[0.33 0.33 0.33]);
E = [40 22 3; 46 25 2.2; 52 21 2.8; 58 24.5 2];
for k = 1:4
  t = linspace(0,1.7*pi,60); r = E(k,3)*linspace(1,0.3,60);
  plot(E(k,1)+r.*cos(t), E(k,2)+r.*sin(t), 'Color', P.col(2,:), 'LineWidth', 0.9);
end
text(47,29.5,{'temperature/salinity','turbulence (eddies)'},'HorizontalAlignment','center','FontSize',7.5,'Color',P.col(2,:));
B = [66 9 0.8; 68 13 0.6; 70 6 0.9; 72 11 0.5; 69 17 0.7; 74 15 0.6; 71 20 0.8];
for k = 1:size(B,1)
  rectangle('Position',[B(k,1)-B(k,3) B(k,2)-B(k,3) 2*B(k,3) 2*B(k,3)],'Curvature',[1 1],'FaceColor','w','EdgeColor',P.col(3,:));
end
text(66,26,{'air bubbles','(blockage)'},'FontSize',7.5,'Color',P.col(3,:));
text(22,1.8,'absorption + scattering:  h_l = e^{-c(\lambda)L}','FontSize',8);
drawarrow(85.5,8,85.5,13.5,P.col(4,:),'-',0.8); drawarrow(85.5,8,85.5,2.5,P.col(4,:),'-',0.8); text(78,1.2,'pointing error h_p','FontSize',7.5,'Color',P.col(4,:));
text(1,31,'h = h_l h_a h_p,    y = \eta h x + n','FontSize',9);
save_fig(h,'fig1_system',7.16,3.0);

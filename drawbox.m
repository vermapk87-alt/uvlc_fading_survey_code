function drawbox(x, y, w, hh, s, fc, fs)
% Rounded box with centred text; (x,y) is the lower-left corner
rectangle('Position',[x y w hh],'Curvature',0.15,'FaceColor',fc,'EdgeColor','k');
text(x+w/2, y+hh/2, s, 'HorizontalAlignment','center','VerticalAlignment','middle','FontSize',fs);
end

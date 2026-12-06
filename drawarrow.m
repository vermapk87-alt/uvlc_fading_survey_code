function drawarrow(x1, y1, x2, y2, c, ls, lw)
% Straight arrow from (x1,y1) to (x2,y2) with a filled head (data units, equal-aspect axes not required)
if nargin < 6, ls = '-'; end
if nargin < 7, lw = 1; end
d = [x2-x1, y2-y1]; L = norm(d); u = d/L; n = [-u(2) u(1)];
hl = min(1.4, 0.35*L); hw = 0.55;
plot([x1 x2-u(1)*hl], [y1 y2-u(2)*hl], 'Color', c, 'LineStyle', ls, 'LineWidth', lw);
tip = [x2 y2]; base = tip - u*hl;
patch([tip(1) base(1)+n(1)*hw base(1)-n(1)*hw], [tip(2) base(2)+n(2)*hw base(2)-n(2)*hw], c, 'EdgeColor', c);
end

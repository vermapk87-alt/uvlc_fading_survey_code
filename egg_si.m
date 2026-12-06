function s = egg_si(p)
% Scintillation index of the EGG distribution from its moments, Eq. (16)
w=p(1); l=p(2); a=p(3); b=p(4); c=p(5);
m1 = egg_mean(p);
m2 = 2*w*l^2 + (1-w)*b^2*gamma(a+2/c)/gamma(a);
s = m2/m1^2 - 1;
end

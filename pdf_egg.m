function f = pdf_egg(I, p)
% Mixture exponential-generalized Gamma PDF, Eq. (14), normalised to E[I]=1
w=p(1); l=p(2); a=p(3); b=p(4); c=p(5);
m = egg_mean(p); x = I*m;
f = m*( w/l*exp(-x/l) + (1-w)*c*x.^(a*c-1).*exp(-(x/b).^c)/(b^(a*c)*gamma(a)) );
end

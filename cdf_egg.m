function F = cdf_egg(I, p)
% EGG CDF, Eq. (15), normalised to E[I]=1 (gammainc = regularised lower incomplete Gamma)
w=p(1); l=p(2); a=p(3); b=p(4); c=p(5);
x = I*egg_mean(p);
F = w*(1-exp(-x/l)) + (1-w)*gammainc((x/b).^c, a);
end

function m = egg_mean(p)
% Mean of the EGG distribution, Eq. (16) with n = 1. p = [omega lambda a b c]
w=p(1); l=p(2); a=p(3); b=p(4); c=p(5);
m = w*l + (1-w)*b*gamma(a+1/c)/gamma(a);
end

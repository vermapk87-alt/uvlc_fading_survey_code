function x = rnd_egg(p, n)
% EGG samples: exponential with prob. omega, generalized Gamma otherwise; unit mean
w=p(1); l=p(2); a=p(3); b=p(4); c=p(5);
k = rand(n,1) < w;
x = b*rnd_gamma(a,n).^(1/c);
x(k) = -l*log(rand(nnz(k),1));
x = x / egg_mean(p);
end

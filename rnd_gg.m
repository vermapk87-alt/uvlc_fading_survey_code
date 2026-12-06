function x = rnd_gg(a, b, n)
% Gamma-Gamma samples as product of two unit-mean Gamma variables
x = (rnd_gamma(a,n)/a) .* (rnd_gamma(b,n)/b);
end

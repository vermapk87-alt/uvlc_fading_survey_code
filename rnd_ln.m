function x = rnd_ln(si2, n)
s2 = log(1+si2); x = exp(-s2/2 + sqrt(s2)*randn(n,1));
end

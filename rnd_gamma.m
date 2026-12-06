function x = rnd_gamma(k, n)
% Gamma(k,1) random numbers, Marsaglia-Tsang method (no toolbox needed)
if k < 1
    x = rnd_gamma(k+1, n) .* rand(n,1).^(1/k); return
end
d = k - 1/3; c = 1/sqrt(9*d);
x = zeros(n,1); filled = 0;
while filled < n
    m = ceil(1.3*(n-filled));
    z = randn(m,1); v = (1 + c*z).^3; u = rand(m,1);
    ok = v > 0 & log(u) < 0.5*z.^2 + d - d*v + d*log(max(v,eps));
    acc = d*v(ok); t = min(numel(acc), n-filled);
    x(filled+1:filled+t) = acc(1:t); filled = filled + t;
end
end

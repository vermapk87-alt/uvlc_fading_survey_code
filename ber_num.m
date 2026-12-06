function P = ber_num(pdffun, g)
% Average BER of Q(sqrt(gamma)) signalling, Eq. (19), by numerical integration over I
I = igrid(); f = pdffun(I); f(~isfinite(f)) = 0;
P = zeros(size(g));
for k = 1:numel(g), P(k) = trapz(I, qfun(sqrt(g(k))*I).*f); end
end

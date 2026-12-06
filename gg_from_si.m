function [a, b] = gg_from_si(si2)
% Gamma-Gamma parameters with alpha = 2*beta giving scintillation index si2:
% 1/a + 1/b + 1/(a b) = si2 with a = 2b  ->  quadratic in 1/b
% (3/2) x + (1/2) x^2 = si2,  x = 1/b
x = (-1.5 + sqrt(2.25 + 2*si2));
b = 1/x; a = 2*b;
end

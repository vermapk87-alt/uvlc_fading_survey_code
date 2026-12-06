function f = pdf_gg(I, a, b)
% Gamma-Gamma irradiance PDF with E[I]=1, Eq. (10)
f = 2*(a*b)^((a+b)/2)/(gamma(a)*gamma(b)) .* I.^((a+b)/2-1) .* besselk(a-b, 2*sqrt(a*b*I));
end

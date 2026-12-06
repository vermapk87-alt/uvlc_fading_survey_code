function f = pdf_ln(I, si2)
% Log-normal irradiance PDF with E[I]=1 and scintillation index si2, Eq. (9)
s2 = log(1+si2);
f = exp(-(log(I)+s2/2).^2/(2*s2))./(I*sqrt(2*pi*s2));
end

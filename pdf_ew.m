function f = pdf_ew(I, al, be)
% Exponentiated Weibull PDF normalised to E[I]=1
m = ew_mean(al, be);
f = m*pdf_ew_raw(I*m, al, be, 1);
end

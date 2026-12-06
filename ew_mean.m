function m = ew_mean(al, be)
% Mean of the exponentiated Weibull distribution with eta = 1 (numerical)
x = linspace(1e-9, 40, 400000);
m = trapz(x, x.*pdf_ew_raw(x, al, be, 1));
end

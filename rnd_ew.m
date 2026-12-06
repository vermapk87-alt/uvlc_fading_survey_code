function x = rnd_ew(al, be, n)
% Exponentiated Weibull samples by inversion, normalised to unit mean
u = rand(n,1); x = (-log(1-u.^(1/al))).^(1/be) / ew_mean(al, be);
end

function f = pdf_ew_raw(I, al, be, eta)
% Exponentiated Weibull PDF, Eq. (12)
z = (I/eta).^be;
f = al*be/eta .* (I/eta).^(be-1) .* exp(-z) .* (1-exp(-z)).^(al-1);
end

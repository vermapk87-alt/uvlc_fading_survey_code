function hp = rnd_pe(xi, A0, n)
% Pointing-error gain, Eq. (8): hp = A0*exp(-2r^2/w^2), r Rayleigh  <=>  hp = A0*U^(1/xi^2)
hp = A0 * rand(n,1).^(1/xi^2);
end

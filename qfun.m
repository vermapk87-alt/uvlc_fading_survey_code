function y = qfun(x)
% Gaussian Q-function, Q(x) = 0.5*erfc(x/sqrt(2)) (no toolbox needed)
y = 0.5*erfc(x/sqrt(2));
end

function I = igrid()
% Integration grid for normalised irradiance: dense near 0 and fine enough
% to resolve the narrow generalized-Gamma peak of the EGG model
I = [logspace(-10,-1,3000), linspace(0.1+1e-4, 15, 60000)];
end

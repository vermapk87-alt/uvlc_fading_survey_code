function P = uvlc_params()
% Parameters shared by all figures
% EGG parameters: Zedini et al., IEEE TCOM 2019, Table I (fresh water, 0.05 C/cm gradient)
P.EGG1 = [0.2130 0.3291 1.4299 1.1817 17.1984];   % 2.4 L/min bubbles
P.EGG2 = [0.4589 0.3449 1.0421 1.5768 35.9424];   % 4.7 L/min bubbles
P.EW   = [2.5 1.1];                                % illustrative exponentiated Weibull
P.col  = [0.122 0.306 0.475; 0.753 0.314 0.302; 0.310 0.541 0.227; ...
          0.502 0.392 0.635; 0.878 0.541 0.118; 0.165 0.624 0.690];
P.outdir = 'figs';
if ~exist(P.outdir,'dir'), mkdir(P.outdir); end
end

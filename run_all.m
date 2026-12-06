% Generates all 8 figures of the manuscript, shows each one on screen and
% saves it into ./figs as PNG (300 dpi) and PDF (vector).
% MATLAB R2016b+ or GNU Octave 6+. No toolboxes are required.
% Run time: about a minute for Figs. 1-5 and several minutes each for
% Figs. 6-8, which include 1e6-1e7-sample simulations.
close all;
here = fileparts(mfilename('fullpath'));
cd(here); addpath(here);
scripts = {'fig1_system','fig2_taxonomy','fig3_attenuation','fig4_pdfs', ...
           'fig5_ber','fig6_outage','fig7_capacity','fig8_diversity'};
for k = 1:numel(scripts)
    fprintf('Running %s ...\n', scripts{k});
    run_one(fullfile(here, [scripts{k} '.m']));
    drawnow;
end
P = uvlc_params();
fprintf('EGG scintillation index: %.4f (2.4 L/min), %.4f (4.7 L/min)\n', egg_si(P.EGG1), egg_si(P.EGG2));
fprintf('Done. The figures are open on screen and saved in %s\n', fullfile(here, 'figs'));

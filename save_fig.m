function save_fig(h, name, w_in, h_in)
% Show the figure on screen and save it into ./figs as
%   <name>.png : 300-dpi bitmap (Word file, quick viewing)
%   <name>.pdf : vector PDF (journal submission, LaTeX)
% Works in MATLAB (R2016b or later) and GNU Octave. No toolboxes needed.
outdir = fullfile(fileparts(mfilename('fullpath')), 'figs');
if ~exist(outdir, 'dir'), mkdir(outdir); end
set(h, 'PaperUnits','inches', 'PaperPosition',[0 0 w_in h_in], 'PaperSize',[w_in h_in]);
figure(h); drawnow;
print(h, fullfile(outdir, [name '.png']), '-dpng', '-r300');
if exist('OCTAVE_VERSION', 'builtin')
    print(h, fullfile(outdir, [name '.pdf']), '-dpdf');
else
    print(h, fullfile(outdir, [name '.pdf']), '-dpdf', '-painters');
end
fprintf('  saved %s.png and %s.pdf in %s\n', name, name, outdir);
end

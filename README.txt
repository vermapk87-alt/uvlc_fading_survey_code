MATLAB code for the figures of
"Fading Channels in Underwater Visible Light Communication: A Survey of Statistical Models,
 Performance Analysis, and Mitigation Techniques"

How to run (MATLAB)
  1. Unzip the folder (or clone the GitHub repository) and open MATLAB.
  2. In MATLAB, go to the folder that contains run_all.m, for example
       >> cd('C:\Users\<you>\Downloads\matlab_code')
  3. Type
       >> run_all
     Each figure opens in its own window as soon as it is computed, and the
     progress is printed in the Command Window ("Running fig1_system ...",
     "saved fig1_system.png and fig1_system.pdf ...").
  4. The files are written to the subfolder figs (created automatically):
       figN_*.png  300-dpi bitmap (Word file)
       figN_*.pdf  vector PDF (journal submission, LaTeX)
  To make a single figure, type its script name, e.g. >> fig5_ber
  Figs. 1-5 take about a minute in total; Figs. 6-8 take several minutes each
  because they run 1e6-1e7-sample simulations. Please wait for "Done." at the end.
  No toolboxes are needed (Q-function, Gamma sampler, etc. are implemented here).
  Runs in MATLAB R2016b or later; tested with GNU Octave 8.4 (same .m files).

Figure scripts (file name -> figure number in the manuscript and submission file name)
  fig1_system.m        system model schematic                      -> Fig. 1 (Figure_1)
  fig3_attenuation.m   Beer-Lambert loss, Eq. (4), Table 3 waters  -> Fig. 2 (Figure_2)
  fig2_taxonomy.m      taxonomy of fading causes and models        -> Fig. 3 (Figure_3)
  fig4_pdfs.m          LN, GG, EW, EGG PDFs                        -> Fig. 4 (Figure_4)
  fig5_ber.m           average BER, numerical integration + 1e6-sample simulation -> Fig. 5 (Figure_5)
  fig6_outage.m        outage, EGG with/without pointing error, analytical + simulation -> Fig. 6 (Figure_6)
  fig7_capacity.m      ergodic capacity, numerical + simulation    -> Fig. 7 (Figure_7)
  fig8_diversity.m     MRC (exact, Craig) and EGC (simulation), L = 1, 2, 4 -> Fig. 8 (Figure_8)

Model functions
  pdf_ln, pdf_gg, pdf_ew, pdf_egg, cdf_egg, egg_mean, egg_si, gg_from_si, ew_mean
  rnd_ln, rnd_gg, rnd_ew, rnd_egg, rnd_pe, rnd_gamma, qfun, ber_num
  uvlc_params.m  shared parameters. EGG sets are from Zedini et al., IEEE TCOM 2019, Table I
                 (fresh water, 0.05 C/cm gradient, 2.4 and 4.7 L/min bubbles).
  The simulations use rng(7) so results are reproducible.

Analytical vs simulation (v2)
  Lines are analytical/numerical results; markers are simulation results.
  fig6: outage = int_0^1 F_EGG(x/u^(1/xi^2)) du ; fig7: capacity by numerical integration;
  fig8: exact MRC BER via Craig's Q-function form (product of per-branch MGFs), EGC by simulation (1e7).
  igrid.m gives the integration grid that resolves the narrow EGG peak. Figs 6-8 take a few minutes each.

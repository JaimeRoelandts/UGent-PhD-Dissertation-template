$show_time=1;

# Add the ugent-thesis folder to TEXINPUTS for all runs
$ENV{'TEXINPUTS'} = "./ugent-thesis:" . ($ENV{'TEXINPUTS'} // "");

$pdf_mode = 4;

push @generated_exts, 'acn', 'acr', 'alg', 'glg', 'glo', 'gls', 'ist',
                      'bbl', 'run.xml', 'bcf', 'lof', 'lot', 'toc';

$bibtex_use = 1.5;

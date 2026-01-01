$show_time=1;

# Add the ugent-thesis folder to TEXINPUTS for all runs
$ENV{'TEXINPUTS'} = "./ugent-thesis:" . ($ENV{'TEXINPUTS'} // "");
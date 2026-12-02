use Cwd qw(abs_path);
use File::Basename qw(dirname);

my $root = dirname(abs_path(__FILE__));
ensure_path('TEXINPUTS', "$root/styles//");

$pdf_mode  = 5; # XeLaTeX
$xelatex   = 'xelatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S';
$makeindex = 'makeindex %O -o %D %S';
$out_dir   = 'build';
$aux_dir   = 'build';

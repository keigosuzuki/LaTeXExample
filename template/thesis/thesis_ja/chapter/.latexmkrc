#!/usr/bin/env perl
use Cwd 'abs_path';
$out_dir = 'build';
ensure_path('BIBINPUTS', abs_path('..'));
ensure_path('TEXINPUTS', abs_path('../main'));

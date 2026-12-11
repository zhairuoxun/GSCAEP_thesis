# Some macOS Biber bundles call a lipo option missing from newer Xcode tools.
# Use the native slice of the installed binary when its launcher fails.
if ($^O eq 'darwin' && system('biber --version >/dev/null 2>&1') != 0) {
    require File::Temp;
    chomp(my $installed_biber = `command -v biber`);
    chomp(my $architecture = `uname -m`);
    if (-f $installed_biber) {
        my $dir = File::Temp::tempdir('gscaep-biber-XXXXXX', TMPDIR => 1, CLEANUP => 1);
        if (system('/usr/bin/lipo', $installed_biber, '-thin', $architecture,
                   '-output', "$dir/biber") == 0) {
            $ENV{PATH} = "$dir:$ENV{PATH}";
        }
    }
}

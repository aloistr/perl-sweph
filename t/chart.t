# runs the examples of the POD (chart and built-in asteroids) and compares
# their output with the output printed in the POD
use strict;
use warnings;
use Test::More;
use File::Temp qw(tempfile);
use FindBin;
my $pmfile = "$FindBin::Bin/../lib/SwissEph.pm";
open(my $fh, '<', $pmfile) or die "$pmfile: $!";
my $s = do { local $/; <$fh> };
close $fh;
$s =~ s/\r\n/\n/g;
for my $title ('Example: a complete chart', 'Example: the six built-in asteroids') {
  my $pp = {title => $title, pod => $s};
  my $ex = get_example($pp);
  ok(defined $ex, "$title: program and output found in the POD") or next;
  my ($tfh, $tfile) = tempfile(SUFFIX => '.pl', UNLINK => 1);
  print $tfh $ex->{program};
  close $tfh;
  # the example runs with the module of this build (blib)
  my $got = `"$^X" -Mblib "$tfile" 2>&1`;
  is($?, 0, "$title: program runs");
  is($got, $ex->{output}, "$title: output as in the POD");
}
done_testing();

# returns {program, output} of the example under =head2 $pp->{title}:
# the verbatim text after =head3 Program and after =head3 Output
sub get_example {
  my ($pp) = @_;
  my ($sec) = $pp->{pod} =~ /^=head2 \Q$pp->{title}\E\n(.*?)(?=^=head[12] )/ms;
  return undef unless defined $sec;
  my ($prog) = $sec =~ /^=head3 Program\n(.*?)(?=^=head3 )/ms;
  my ($out) = $sec =~ /^=head3 Output\n(.*?)(?=^\S)/ms;
  return undef unless defined $prog && defined $out;
  my $verbatim = sub {
    my ($text) = @_;
    my @lines = grep { /^  / || /^$/ } split /\n/, $text;
    shift @lines while @lines && $lines[0] eq '';
    pop @lines while @lines && $lines[-1] eq '';
    return join('', map { (length($_) > 2 ? substr($_, 2) : '') . "\n" } @lines);
  };
  return {program => $verbatim->($prog), output => $verbatim->($out)};
}

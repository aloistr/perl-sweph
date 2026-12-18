# Tests for Swiss Ephemeris 3 (module 3.00.01 and later): version, constants, exports and the
# functions added in perl-sweph 3.00.01.
# The expected values were computed in C with libswe 3.00.01 (13 Dec 2026).
use strict;
use warnings;
use Test::More;
BEGIN { use_ok("SwissEph", qw(:all)) };
SwissEph::swe_set_ephe_path("");
#------------------------------------------------------------------------
# versions
#------------------------------------------------------------------------
my $v = swe_version();
is($v->{version_sweperl}, "3.02.00_01", "swe_version()->version_sweperl");
like($v->{version_swisseph}, qr/^3\./, "swe_version()->version_swisseph is SE3");
#------------------------------------------------------------------------
# every exported name must be defined (an exported but undefined
# constant was a bug before 3.00.01)
#------------------------------------------------------------------------
my @undefined = grep { !SwissEph->can($_) } (@SwissEph::SWE_FUNCTIONS, @SwissEph::SWE_CONSTANTS);
is(scalar(@undefined), 0, "all exported names are defined") or diag("undefined: @undefined");
#------------------------------------------------------------------------
# constants that changed with SE3 or were wrong before
#------------------------------------------------------------------------
is(SEFLG_MOSEPH, SEFLG_SWIEPH, "SEFLG_MOSEPH == SEFLG_SWIEPH");
is(SE_SIDM_ARYABHATA_MSUN, 24, "SE_SIDM_ARYABHATA_MSUN");
is(SE_SIDM_TRUE_SHEORAN, 39, "SE_SIDM_TRUE_SHEORAN");
is(SE_SIDM_GALCENT_COCHRANE, 40, "SE_SIDM_GALCENT_COCHRANE");
is(SE_SIDM_GALEQU_FIORENZA, 41, "SE_SIDM_GALEQU_FIORENZA");
is(SE_SIDM_GALCENT_RGILBRAND, 30, "SE_SIDM_GALCENT_RGILBRAND");
is(SE_TIDAL_DEFAULT, -25.936, "SE_TIDAL_DEFAULT (DE441)");
is(SE_DE_NUMBER, 441, "SE_DE_NUMBER");
is(SE_FNAME_DFT, "de441.eph", "SE_FNAME_DFT");
is(SEMOD_PREC_DEFAULT, SEMOD_PREC_VONDRAK_OWEN, "SEMOD_PREC_DEFAULT");
is(SEMOD_DELTAT_DEFAULT, SEMOD_DELTAT_STEPHENSON_ETC_2020, "SEMOD_DELTAT_DEFAULT");
is(SE_AUNIT_TO_KM, 149597870.700, "SE_AUNIT_TO_KM");
#------------------------------------------------------------------------
# swe_get_denum()
#------------------------------------------------------------------------
#------------------------------------------------------------------------
# swe_get_current_file_data(): no data yet -> fnam undef
# (until 3.00.01 the module crashed here with a segmentation fault)
#------------------------------------------------------------------------
my $fd = swe_get_current_file_data(3);
ok(!defined($fd->{fnam}), "swe_get_current_file_data(3) without data -> fnam undef");
swe_calc(2451545.0, SE_SUN, 0);
$fd = swe_get_current_file_data(0);
like($fd->{fnam}, qr/sepl_18\.se3$/, "swe_get_current_file_data(0) after swe_calc(2000) -> sepl_18.se3");
is($fd->{denum}, 441, "swe_get_current_file_data(0)->denum");
is(swe_get_denum(), 441, "swe_get_denum()");
#------------------------------------------------------------------------
# swe_date_conversion()
#------------------------------------------------------------------------
my $ref = swe_date_conversion(2000, 1, 1, 12.0, 'g');
is($ref->{retval}, 0, "swe_date_conversion(2000-1-1)->retval");
is($ref->{tjd}, 2451545.0, "swe_date_conversion(2000-1-1)->tjd");
$ref = swe_date_conversion(2000, 2, 30, 12.0, 'g');
is($ref->{retval}, -1, "swe_date_conversion(2000-2-30)->retval (illegal date)");
$ref = swe_date_conversion(1582, 10, 4, 0.0, 'j');
is($ref->{tjd}, 2299159.5, "swe_date_conversion(1582-10-4 julian)->tjd");
#------------------------------------------------------------------------
# centisecond functions
#------------------------------------------------------------------------
is(swe_csnorm(-100), 129599900, "swe_csnorm(-100)");
is(swe_difcsn(100, 200), 129599900, "swe_difcsn(100, 200)");
is(swe_difcs2n(100, 200), -100, "swe_difcs2n(100, 200)");
is(swe_csroundsec(1234567), 1234600, "swe_csroundsec(1234567)");
is(swe_d2l(2.5), 3, "swe_d2l(2.5)");
is(swe_d2l(-2.5), -3, "swe_d2l(-2.5)");
is(swe_cs2timestr(4512345, ':', 0), "12:32:03", "swe_cs2timestr(4512345, ':', 0)");
is(swe_cs2timestr(4500000, ':', 1), "12:30", "swe_cs2timestr(4500000, ':', 1)");
is(swe_cs2lonlatstr(3060000, 'E', 'W'), "8E30", "swe_cs2lonlatstr(3060000, 'E', 'W')");
is(swe_cs2lonlatstr(-3060000, 'E', 'W'), "8W30", "swe_cs2lonlatstr(-3060000, 'E', 'W')");
is(swe_cs2degstr(4512345), "12\302\26032'03", "swe_cs2degstr(4512345)");
#------------------------------------------------------------------------
# heliacal helper functions
#------------------------------------------------------------------------
$ref = swe_heliacal_angle(2460000.0, [8.55, 47.38, 400], [1013.25, 15, 40, 0], [36, 1, 0, 0, 0, 0], 0, -4.0, 270, 280, 100, -10);
is($ref->{retval}, 0, "swe_heliacal_angle()->retval");
is(sprintf("%.6f", $ref->{dret}->[0]), "2.968750", "swe_heliacal_angle()->dret[0]");
is(sprintf("%.6f", $ref->{dret}->[1]), "8.211250", "swe_heliacal_angle()->dret[1]");
is(sprintf("%.6f", $ref->{dret}->[2]), "-5.242500", "swe_heliacal_angle()->dret[2]");
$ref = swe_topo_arcus_visionis(2460000.0, [8.55, 47.38, 400], [1013.25, 15, 40, 0], [36, 1, 0, 0, 0, 0], 0, -4.0, 270, 5, 280, 100, -10);
is($ref->{retval}, 0, "swe_topo_arcus_visionis()->retval");
is(sprintf("%.6f", $ref->{dret}), "8.761940", "swe_topo_arcus_visionis()->dret");
#------------------------------------------------------------------------
# astronomical models
#------------------------------------------------------------------------
my $sdet = swe_get_astro_models(undef, 0);
like($sdet, qr/Precession: /, "swe_get_astro_models(undef, 0) describes the precession model");
like($sdet, qr/JPL eph\. 441/, "swe_get_astro_models(undef, 0) names DE441");
swe_set_interpolate_nut(1);
swe_set_interpolate_nut(0);
pass("swe_set_interpolate_nut()");
#------------------------------------------------------------------------
# swe_get_ayanamsa_name() with an unknown mode returns undef (crashed until 3.02.00)
#------------------------------------------------------------------------
is(swe_get_ayanamsa_name(-1), undef, "swe_get_ayanamsa_name(-1) is undef");
is(swe_get_ayanamsa_name(999), undef, "swe_get_ayanamsa_name(999) is undef");
#------------------------------------------------------------------------
# since 3.02.00 sefstars.txt and seorbel.txt are built into the library:
# fixed stars and fictitious bodies work with an empty ephemeris directory
#------------------------------------------------------------------------
{
  use File::Temp qw(tempdir);
  my $emptydir = tempdir(CLEANUP => 1);
  swe_close();
  swe_set_ephe_path($emptydir);
  my $st = swe_fixstar2("Aldebaran", 2451545.0, 0);
  is($st->{retval}, 0, "swe_fixstar2(Aldebaran) without star file") or diag($st->{serr});
  is(sprintf("%.4f", $st->{xx}[0]), "69.7903", "swe_fixstar2(Aldebaran)->xx[0] from built-in stars");
  is(swe_get_current_file_data(4)->{fnam}, "sefstars.txt", "swe_get_current_file_data(4) names the built-in stars");
  is(swe_get_planet_name(SE_FICT_OFFSET + 20), "Planet_9", "swe_get_planet_name(Planet_9) without seorbel.txt");
  my $p9 = swe_calc(2451545.0, SE_FICT_OFFSET + 20, 0);
  ok($p9->{retval} >= 0, "swe_calc(Planet_9) without seorbel.txt") or diag($p9->{serr});
  is(sprintf("%.4f", $p9->{xx}[0]), "19.9886", "swe_calc(Planet_9)->xx[0] from built-in elements");
  swe_close();
  swe_set_ephe_path("");
}
#------------------------------------------------------------------------
# hash keys stored with a wrong length until 3.02.00 (iyear_ou ... dtru)
#------------------------------------------------------------------------
{
  my $u = swe_utc_time_zone(2000, 1, 1, 12, 0, 0, 1);
  is(join(",", sort keys %$u), "dsec_out,iday_out,ihour_out,imin_out,imonth_out,iyear_out", "swe_utc_time_zone() keys");
  is("$u->{iyear_out}-$u->{imonth_out}-$u->{iday_out} $u->{ihour_out}:$u->{imin_out}:$u->{dsec_out}", "2000-1-1 11:0:0", "swe_utc_time_zone(12:00, +1) is 11:00 UTC");
  my $d = swe_orbit_max_min_true_distance(2451545.0, SE_MARS, 0);
  ok(exists $d->{dtrue} && $d->{dtrue} > 0, "swe_orbit_max_min_true_distance()->dtrue");
}
done_testing();

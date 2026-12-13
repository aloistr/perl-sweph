#* Copyright (C) 1997 - 2021 Astrodienst AG, Switzerland.  All rights reserved.
#
# License conditions
# ------------------
#
# This file is part of Swiss Ephemeris.
#
# Swiss Ephemeris is distributed with NO WARRANTY OF ANY KIND.  No author
# or distributor accepts any responsibility for the consequences of using it,
# or for whether it serves any particular purpose or works at all, unless he
# or she says so in writing.  
#
# Swiss Ephemeris is made available by its authors under a dual licensing
# system. The software developer, who uses any part of Swiss Ephemeris
# in his or her software, must choose between one of the two license models,
# which are
# a) GNU Affero General Public License (AGPL)
# b) Swiss Ephemeris Professional License
#
# The choice must be made before the software developer distributes software
# containing parts of Swiss Ephemeris to others, and before any public
# service using the developed software is activated.
#
# If the developer choses the AGPL software license, he or she must fulfill
# the conditions of that license, which includes the obligation to place his
# or her whole software project under the AGPL or a compatible license.
# See https://www.gnu.org/licenses/agpl-3.0.html
#
# If the developer choses the Swiss Ephemeris Professional license,
# he must follow the instructions as found in http://www.astro.com/swisseph/ 
# and purchase the Swiss Ephemeris Professional Edition from Astrodienst
# and sign the corresponding license contract.
#
# The License grants you the right to use, copy, modify and redistribute
# Swiss Ephemeris, but only under certain conditions described in the License.
# Among other things, the License requires that the copyright notices and
# this notice be preserved on all copies.
#
# Authors of the Swiss Ephemeris: Dieter Koch and Alois Treindl
#
# The authors of Swiss Ephemeris have no control or influence over any of
# the derived works, i.e. over software or services created by other
# programmers which use Swiss Ephemeris functions.
#
# The names of the authors or of the copyright holder (Astrodienst) must not
# be used for promoting any software, product or service which uses or contains
# the Swiss Ephemeris. This copyright notice is the ONLY place where the
# names of the authors can legally appear, except in cases where they have
# given special permission in writing.
#
# The trademarks 'Swiss Ephemeris' and 'Swiss Ephemeris inside' may be used
# for promoting such software, products or services.
#/

package SwissEph;

use 5.008007;
use strict;
use warnings;

require Exporter;

our $VERSION = "3.01.00";

our @ISA = qw(Exporter);

our @SWE_FUNCTIONS = qw(
	swe_azalt swe_azalt_rev swe_calc swe_calc_ut swe_calc_pctr
	swe_close 
	swe_cotrans swe_cotrans_sp swe_day_of_week swe_deg_midp 
	swe_degnorm swe_deltat swe_deltat_ex swe_difdegn swe_difdeg2n swe_difrad2n
	swe_fixstar swe_fixstar_mag swe_fixstar_ut 
	swe_fixstar2 swe_fixstar2_mag swe_fixstar2_ut 
	swe_gauquelin_sector
	swe_get_ayanamsa_ex swe_get_ayanamsa_ex_ut
	swe_get_ayanamsa swe_get_ayanamsa_ut swe_get_ayanamsa_name
	swe_get_current_file_data
	swe_get_library_path swe_get_orbital_elements swe_orbit_max_min_true_distance
	swe_get_planet_name swe_get_tid_acc
	swe_heliacal_ut swe_heliacal_pheno_ut swe_vis_limit_mag
	swe_helio_cross swe_helio_cross_ut
	swe_houses swe_houses_armc swe_houses_ex swe_houses_armc_ex2 swe_houses_ex2
	swe_house_pos swe_julday 
	swe_house_name
	swe_lat_to_lmt swe_lmt_to_lat
	swe_lun_eclipse_when swe_lun_eclipse_when_loc swe_lun_eclipse_how
	swe_lun_occult_when_glob swe_lun_occult_when_loc 
	swe_lun_occult_where
	swe_mooncross swe_mooncross_ut
	swe_mooncross_node swe_mooncross_node_ut
	swe_nod_aps swe_nod_aps_ut swe_pheno swe_pheno_ut 
	swe_rad_midp swe_radnorm 
	swe_refrac swe_refrac_extended swe_revjul 
	swe_rise_trans swe_rise_trans_true_hor
	swe_set_ephe_path swe_set_jpl_file swe_set_sid_mode
	swe_set_delta_t_userdef
	swe_set_tid_acc swe_set_topo swe_sidtime swe_sidtime0
	swe_solcross swe_solcross_ut
	swe_sol_eclipse_how swe_sol_eclipse_when_glob 
	swe_sol_eclipse_when_loc swe_sol_eclipse_where swe_time_equ
        swe_utc_time_zone
	swe_utc_to_jd swe_jdet_to_utc swe_jdut1_to_utc
	swe_version swe_version0
	swe_split_deg
	swe_cs2degstr swe_cs2lonlatstr swe_cs2timestr swe_csnorm swe_csroundsec
	swe_d2l swe_date_conversion swe_difcs2n swe_difcsn
	swe_get_astro_models swe_set_astro_models swe_get_denum
	swe_heliacal_angle swe_topo_arcus_visionis
	swe_set_interpolate_nut swe_set_lapse_rate
	);

our @SWE_CONSTANTS = qw(
	    SE_AUNIT_TO_KM SE_AUNIT_TO_LIGHTYEAR SE_AUNIT_TO_PARSEC SE_JUL_CAL
	    SE_GREG_CAL SE_ECL_NUT SE_SUN SE_MOON SE_MERCURY SE_VENUS SE_MARS
	    SE_JUPITER SE_SATURN SE_URANUS SE_NEPTUNE SE_PLUTO SE_MEAN_NODE
	    SE_TRUE_NODE SE_MEAN_APOG SE_OSCU_APOG SE_EARTH SE_CHIRON SE_PHOLUS
	    SE_CERES SE_PALLAS SE_JUNO SE_VESTA SE_INTP_APOG SE_INTP_PERG SE_NPLANETS
	    SE_PLMOON_OFFSET SE_AST_OFFSET SE_VARUNA SE_FICT_OFFSET SE_FICT_OFFSET_1
	    SE_FICT_MAX SE_NFICT_ELEM SE_COMET_OFFSET SE_NALL_NAT_POINTS SE_CUPIDO
	    SE_HADES SE_ZEUS SE_KRONOS SE_APOLLON SE_ADMETOS SE_VULKANUS SE_POSEIDON
	    SE_ISIS SE_NIBIRU SE_HARRINGTON SE_NEPTUNE_LEVERRIER SE_NEPTUNE_ADAMS
	    SE_PLUTO_LOWELL SE_PLUTO_PICKERING SE_VULCAN SE_WHITE_MOON SE_PROSERPINA
	    SE_WALDEMATH SE_FIXSTAR SE_ASC SE_MC SE_ARMC SE_VERTEX SE_EQUASC
	    SE_COASC1 SE_COASC2 SE_POLASC SE_NASCMC SEFLG_JPLEPH SEFLG_SWIEPH
	    SEFLG_MOSEPH SEFLG_HELCTR SEFLG_TRUEPOS SEFLG_J2000 SEFLG_NONUT
	    SEFLG_SPEED3 SEFLG_SPEED SEFLG_NOGDEFL SEFLG_NOABERR SEFLG_ASTROMETRIC
	    SEFLG_EQUATORIAL SEFLG_XYZ SEFLG_RADIANS SEFLG_BARYCTR SEFLG_TOPOCTR
	    SEFLG_ORBEL_AA SEFLG_TROPICAL SEFLG_SIDEREAL SEFLG_ICRS
	    SEFLG_DPSIDEPS_1980 SEFLG_JPLHOR SEFLG_JPLHOR_APPROX SEFLG_CENTER_BODY
	    SEFLG_TEST_PLMOON SE_SIDBITS SE_SIDBIT_ECL_T0 SE_SIDBIT_SSY_PLANE
	    SE_SIDBIT_USER_UT SE_SIDBIT_ECL_DATE SE_SIDBIT_NO_PREC_OFFSET
	    SE_SIDBIT_PREC_ORIG SE_SIDM_FAGAN_BRADLEY SE_SIDM_LAHIRI SE_SIDM_DELUCE
	    SE_SIDM_RAMAN SE_SIDM_USHASHASHI SE_SIDM_KRISHNAMURTI SE_SIDM_DJWHAL_KHUL
	    SE_SIDM_YUKTESHWAR SE_SIDM_JN_BHASIN SE_SIDM_BABYL_KUGLER1
	    SE_SIDM_BABYL_KUGLER2 SE_SIDM_BABYL_KUGLER3 SE_SIDM_BABYL_HUBER
	    SE_SIDM_BABYL_ETPSC SE_SIDM_ALDEBARAN_15TAU SE_SIDM_HIPPARCHOS
	    SE_SIDM_SASSANIAN SE_SIDM_GALCENT_0SAG SE_SIDM_J2000 SE_SIDM_J1900
	    SE_SIDM_B1950 SE_SIDM_SURYASIDDHANTA SE_SIDM_SURYASIDDHANTA_MSUN
	    SE_SIDM_ARYABHATA SE_SIDM_ARYABHATA_MSUN SE_SIDM_SS_REVATI
	    SE_SIDM_SS_CITRA SE_SIDM_TRUE_CITRA SE_SIDM_TRUE_REVATI
	    SE_SIDM_TRUE_PUSHYA SE_SIDM_GALCENT_RGILBRAND SE_SIDM_GALEQU_IAU1958
	    SE_SIDM_GALEQU_TRUE SE_SIDM_GALEQU_MULA SE_SIDM_GALALIGN_MARDYKS
	    SE_SIDM_TRUE_MULA SE_SIDM_GALCENT_MULA_WILHELM SE_SIDM_ARYABHATA_522
	    SE_SIDM_BABYL_BRITTON SE_SIDM_TRUE_SHEORAN SE_SIDM_GALCENT_COCHRANE
	    SE_SIDM_GALEQU_FIORENZA SE_SIDM_VALENS_MOON SE_SIDM_LAHIRI_1940
	    SE_SIDM_LAHIRI_VP285 SE_SIDM_KRISHNAMURTI_VP291 SE_SIDM_LAHIRI_ICRC
	    SE_SIDM_USER SE_NSIDM_PREDEF SE_NODBIT_MEAN SE_NODBIT_OSCU
	    SE_NODBIT_OSCU_BAR SE_NODBIT_FOPOINT SEFLG_DEFAULTEPH SE_MAX_STNAME
	    SE_ECL_CENTRAL SE_ECL_NONCENTRAL SE_ECL_TOTAL SE_ECL_ANNULAR
	    SE_ECL_PARTIAL SE_ECL_ANNULAR_TOTAL SE_ECL_HYBRID SE_ECL_PENUMBRAL
	    SE_ECL_ALLTYPES_SOLAR SE_ECL_ALLTYPES_LUNAR SE_ECL_VISIBLE
	    SE_ECL_MAX_VISIBLE SE_ECL_1ST_VISIBLE SE_ECL_PARTBEG_VISIBLE
	    SE_ECL_2ND_VISIBLE SE_ECL_TOTBEG_VISIBLE SE_ECL_3RD_VISIBLE
	    SE_ECL_TOTEND_VISIBLE SE_ECL_4TH_VISIBLE SE_ECL_PARTEND_VISIBLE
	    SE_ECL_PENUMBBEG_VISIBLE SE_ECL_PENUMBEND_VISIBLE SE_ECL_OCC_BEG_DAYLIGHT
	    SE_ECL_OCC_END_DAYLIGHT SE_ECL_ONE_TRY SE_CALC_RISE SE_CALC_SET
	    SE_CALC_MTRANSIT SE_CALC_ITRANSIT SE_BIT_DISC_CENTER SE_BIT_DISC_BOTTOM
	    SE_BIT_GEOCTR_NO_ECL_LAT SE_BIT_NO_REFRACTION SE_BIT_CIVIL_TWILIGHT
	    SE_BIT_NAUTIC_TWILIGHT SE_BIT_ASTRO_TWILIGHT SE_BIT_FIXED_DISC_SIZE
	    SE_BIT_FORCE_SLOW_METHOD SE_BIT_ASTROLOGICAL_RISING SE_BIT_HINDU_RISING
	    SE_ECL2HOR SE_EQU2HOR SE_HOR2ECL SE_HOR2EQU SE_TRUE_TO_APP SE_APP_TO_TRUE
	    SE_DE_NUMBER SE_FNAME_DE200 SE_FNAME_DE403 SE_FNAME_DE404 SE_FNAME_DE405
	    SE_FNAME_DE406 SE_FNAME_DE431 SE_FNAME_DE441 SE_FNAME_DFT SE_STARFILE_OLD
	    SE_STARFILE SE_ASTNAMFILE SE_FICTFILE SE_EPHE_PATH SE_SPLIT_DEG_ROUND_SEC
	    SE_SPLIT_DEG_ROUND_MIN SE_SPLIT_DEG_ROUND_DEG SE_SPLIT_DEG_ZODIACAL
	    SE_SPLIT_DEG_NAKSHATRA SE_SPLIT_DEG_KEEP_SIGN SE_SPLIT_DEG_KEEP_DEG
	    SE_HELIACAL_RISING SE_HELIACAL_SETTING SE_MORNING_FIRST SE_EVENING_LAST
	    SE_EVENING_FIRST SE_MORNING_LAST SE_ACRONYCHAL_RISING
	    SE_ACRONYCHAL_SETTING SE_COSMICAL_SETTING SE_HELFLAG_LONG_SEARCH
	    SE_HELFLAG_HIGH_PRECISION SE_HELFLAG_OPTICAL_PARAMS SE_HELFLAG_NO_DETAILS
	    SE_HELFLAG_SEARCH_1_PERIOD SE_HELFLAG_VISLIM_DARK
	    SE_HELFLAG_VISLIM_NOMOON SE_HELFLAG_VISLIM_PHOTOPIC
	    SE_HELFLAG_VISLIM_SCOTOPIC SE_HELFLAG_AV SE_HELFLAG_AVKIND_VR
	    SE_HELFLAG_AVKIND_PTO SE_HELFLAG_AVKIND_MIN7 SE_HELFLAG_AVKIND_MIN9
	    SE_HELFLAG_AVKIND TJD_INVALID SE_PHOTOPIC_FLAG SE_SCOTOPIC_FLAG
	    SE_MIXEDOPIC_FLAG SE_TIDAL_DE200 SE_TIDAL_DE403 SE_TIDAL_DE404
	    SE_TIDAL_DE405 SE_TIDAL_DE406 SE_TIDAL_DE421 SE_TIDAL_DE422
	    SE_TIDAL_DE430 SE_TIDAL_DE431 SE_TIDAL_DE441 SE_TIDAL_26
	    SE_TIDAL_STEPHENSON_2016 SE_TIDAL_STEPHENSON_2020 SE_TIDAL_DEFAULT
	    SE_TIDAL_AUTOMATIC SE_TIDAL_SWIEPH SE_TIDAL_JPLEPH SE_DELTAT_AUTOMATIC
	    SE_MODEL_DELTAT SE_MODEL_PREC_LONGTERM SE_MODEL_PREC_SHORTTERM
	    SE_MODEL_NUT SE_MODEL_BIAS SE_MODEL_JPLHOR_MODE SE_MODEL_JPLHORA_MODE
	    SE_MODEL_SIDT NSE_MODELS SEMOD_NPREC SEMOD_PREC_IAU_1976
	    SEMOD_PREC_LASKAR_1986 SEMOD_PREC_WILL_EPS_LASK SEMOD_PREC_WILLIAMS_1994
	    SEMOD_PREC_SIMON_1994 SEMOD_PREC_IAU_2000 SEMOD_PREC_BRETAGNON_2003
	    SEMOD_PREC_IAU_2006 SEMOD_PREC_VONDRAK_2011 SEMOD_PREC_OWEN_1990
	    SEMOD_PREC_NEWCOMB SEMOD_PREC_VONDRAK_OWEN SEMOD_PREC_DEFAULT
	    SEMOD_PREC_DEFAULT_SHORT SEMOD_NNUT SEMOD_NUT_IAU_1980
	    SEMOD_NUT_IAU_CORR_1987 SEMOD_NUT_IAU_2000A SEMOD_NUT_IAU_2000B
	    SEMOD_NUT_WOOLARD SEMOD_NUT_DEFAULT SEMOD_NSIDT SEMOD_SIDT_IAU_1976
	    SEMOD_SIDT_IAU_2006 SEMOD_SIDT_IERS_CONV_2010 SEMOD_SIDT_LONGTERM
	    SEMOD_SIDT_DEFAULT SEMOD_NBIAS SEMOD_BIAS_NONE SEMOD_BIAS_IAU2000
	    SEMOD_BIAS_IAU2006 SEMOD_BIAS_DEFAULT SEMOD_NJPLHOR
	    SEMOD_JPLHOR_LONG_AGREEMENT SEMOD_JPLHOR_DEFAULT SEMOD_NJPLHORA
	    SEMOD_JPLHORA_1 SEMOD_JPLHORA_2 SEMOD_JPLHORA_3 SEMOD_JPLHORA_DEFAULT
	    SEMOD_NDELTAT SEMOD_DELTAT_STEPHENSON_MORRISON_1984
	    SEMOD_DELTAT_STEPHENSON_1997 SEMOD_DELTAT_STEPHENSON_MORRISON_2004
	    SEMOD_DELTAT_ESPENAK_MEEUS_2006 SEMOD_DELTAT_STEPHENSON_ETC_2016
	    SEMOD_DELTAT_STEPHENSON_ETC_2020 SEMOD_DELTAT_DEFAULT SE_TIDAL_MOSEPH
	    SE_SIDM_GALCENT_RGBRAND SE_SIDM_BABYL_SHEORAN SE_SIDM_BABYL_COCHRANE
	    SE_SIDM_BABYL_FIORENZA
	   );

our @EXPORT = qw();
our @EXPORT_OK = (@SWE_FUNCTIONS, @SWE_CONSTANTS);
our %EXPORT_TAGS = (
        all => [ @EXPORT_OK, @EXPORT ],
        functions => \@SWE_FUNCTIONS, 
        constants => \@SWE_CONSTANTS
        );

require XSLoader;
XSLoader::load('SwissEph', $VERSION);

sub swe_version
{
  my $hp = {version_sweperl => $VERSION,
            version_swisseph => SwissEph::swe_version0(),
  };
  return $hp;
}

# Constants, generated from swephexp.h of Swiss Ephemeris 3.01.00


# **********************************************************
# definitions for use also by non-C programmers
# *********************************************************

use constant SE_AUNIT_TO_KM => (149597870.700);
use constant SE_AUNIT_TO_LIGHTYEAR => (1.0/63241.07708427);
use constant SE_AUNIT_TO_PARSEC => (1.0/206264.8062471);

# values for gregflag in swe_julday() and swe_revjul()
use constant SE_JUL_CAL => 0;
use constant SE_GREG_CAL => 1;

#
# planet numbers for the ipl parameter in swe_calc()
# 
use constant SE_ECL_NUT => -1;

use constant SE_SUN => 0;
use constant SE_MOON => 1;
use constant SE_MERCURY => 2;
use constant SE_VENUS => 3;
use constant SE_MARS => 4;
use constant SE_JUPITER => 5;
use constant SE_SATURN => 6;
use constant SE_URANUS => 7;
use constant SE_NEPTUNE => 8;
use constant SE_PLUTO => 9;
use constant SE_MEAN_NODE => 10;
use constant SE_TRUE_NODE => 11;
use constant SE_MEAN_APOG => 12;
use constant SE_OSCU_APOG => 13;
use constant SE_EARTH => 14;
use constant SE_CHIRON => 15;
use constant SE_PHOLUS => 16;
use constant SE_CERES => 17;
use constant SE_PALLAS => 18;
use constant SE_JUNO => 19;
use constant SE_VESTA => 20;
use constant SE_INTP_APOG => 21;
use constant SE_INTP_PERG => 22;

use constant SE_NPLANETS => 23;

use constant SE_PLMOON_OFFSET => 9000;
use constant SE_AST_OFFSET => 10000;
use constant SE_VARUNA => (SE_AST_OFFSET + 20000);

use constant SE_FICT_OFFSET => 40;
use constant SE_FICT_OFFSET_1 => 39;
use constant SE_FICT_MAX => 999;
use constant SE_NFICT_ELEM => 15;

use constant SE_COMET_OFFSET => 1000;

use constant SE_NALL_NAT_POINTS => (SE_NPLANETS + SE_NFICT_ELEM);

# Hamburger or Uranian "planets"
use constant SE_CUPIDO => 40;
use constant SE_HADES => 41;
use constant SE_ZEUS => 42;
use constant SE_KRONOS => 43;
use constant SE_APOLLON => 44;
use constant SE_ADMETOS => 45;
use constant SE_VULKANUS => 46;
use constant SE_POSEIDON => 47;
# other fictitious bodies
use constant SE_ISIS => 48;
use constant SE_NIBIRU => 49;
use constant SE_HARRINGTON => 50;
use constant SE_NEPTUNE_LEVERRIER => 51;
use constant SE_NEPTUNE_ADAMS => 52;
use constant SE_PLUTO_LOWELL => 53;
use constant SE_PLUTO_PICKERING => 54;
use constant SE_VULCAN => 55;
use constant SE_WHITE_MOON => 56;
use constant SE_PROSERPINA => 57;
use constant SE_WALDEMATH => 58;

use constant SE_FIXSTAR => -10;

use constant SE_ASC => 0;
use constant SE_MC => 1;
use constant SE_ARMC => 2;
use constant SE_VERTEX => 3;
use constant SE_EQUASC => 4; # "equatorial ascendant"
use constant SE_COASC1 => 5; # "co-ascendant" (W. Koch)
use constant SE_COASC2 => 6; # "co-ascendant" (M. Munkasey)
use constant SE_POLASC => 7; # "polar ascendant" (M. Munkasey)
use constant SE_NASCMC => 8;

#
# flag bits for parameter iflag in function swe_calc()
# The flag bits are defined in such a way that iflag = 0 delivers what one
# usually wants:
#    - the default ephemeris (SWISS EPHEMERIS) is used,
#    - apparent geocentric positions referring to the true equinox of date
#      are returned.
# If not only coordinates, but also speed values are required, use
# flag = SEFLG_SPEED.
# 
# The 'L' behind the number indicates that 32-bit integers (Long) are used.
# 
use constant SEFLG_JPLEPH => 1; # use JPL ephemeris
use constant SEFLG_SWIEPH => 2; # use SWISSEPH ephemeris
use constant SEFLG_MOSEPH => SEFLG_SWIEPH; # the Moshier ephemeris was removed in SE3; defined only
# so that old programs still compile 

use constant SEFLG_HELCTR => 8; # heliocentric position
use constant SEFLG_TRUEPOS => 16; # true/geometric position, not apparent position
use constant SEFLG_J2000 => 32; # no precession, i.e. give J2000 equinox
use constant SEFLG_NONUT => 64; # no nutation, i.e. mean equinox of date
use constant SEFLG_SPEED3 => 128; # speed from 3 positions (do not use this,
# SEFLG_SPEED is faster and more precise.) 
use constant SEFLG_SPEED => 256; # high precision speed
use constant SEFLG_NOGDEFL => 512; # ignore gravitational deflection
use constant SEFLG_NOABERR => 1024; # ignore 'annual' aberration of light
use constant SEFLG_ASTROMETRIC => (SEFLG_NOABERR|SEFLG_NOGDEFL); # astrometric position,
# i.e. with light-time, but without aberration and
# light deflection 
use constant SEFLG_EQUATORIAL => (2*1024); # equatorial positions are wanted
use constant SEFLG_XYZ => (4*1024); # cartesian, not polar, coordinates
use constant SEFLG_RADIANS => (8*1024); # coordinates in radians, not degrees
use constant SEFLG_BARYCTR => (16*1024); # barycentric position
use constant SEFLG_TOPOCTR => (32*1024); # topocentric position
use constant SEFLG_ORBEL_AA => SEFLG_TOPOCTR; # used for Astronomical Almanac mode in
# calculation of Kepler elipses 
use constant SEFLG_TROPICAL => (0); # tropical position (default)
use constant SEFLG_SIDEREAL => (64*1024); # sidereal position
use constant SEFLG_ICRS => (128*1024); # ICRS (DE4** reference frame), "International Celestial Reference System"
use constant SEFLG_DPSIDEPS_1980 => (256*1024); # reproduce JPL Horizons
# 1962 - today to 0.002 arcsec. 
use constant SEFLG_JPLHOR => SEFLG_DPSIDEPS_1980;
use constant SEFLG_JPLHOR_APPROX => (512*1024); # approximate JPL Horizons 1962 - today
use constant SEFLG_CENTER_BODY => (1024*1024); # calculate position of center of body (COB)
# of planet, not barycenter of its system 
use constant SEFLG_TEST_PLMOON => (2*1024*1024 | SEFLG_J2000 | SEFLG_ICRS | SEFLG_HELCTR | SEFLG_TRUEPOS); # test raw data in files sepm9*


use constant SE_SIDBITS => 256;
# for projection onto ecliptic of t0
use constant SE_SIDBIT_ECL_T0 => 256;
# for projection onto solar system plane
use constant SE_SIDBIT_SSY_PLANE => 512;
# with user-defined ayanamsha, t0 is UT
use constant SE_SIDBIT_USER_UT => 1024;
# ayanamsha measured on ecliptic of date;
# see commentaries in sweph.c:swi_get_ayanamsa_ex(). 
use constant SE_SIDBIT_ECL_DATE => 2048;
# test feature: don't apply constant offset to ayanamsha
# see commentary above sweph.c:get_aya_correction() 
use constant SE_SIDBIT_NO_PREC_OFFSET => 4096;
# test feature: calculate ayanamsha using its original precession model
use constant SE_SIDBIT_PREC_ORIG => 8192;

# sidereal modes (ayanamsas)
use constant SE_SIDM_FAGAN_BRADLEY => 0;
use constant SE_SIDM_LAHIRI => 1;
use constant SE_SIDM_DELUCE => 2;
use constant SE_SIDM_RAMAN => 3;
use constant SE_SIDM_USHASHASHI => 4;
use constant SE_SIDM_KRISHNAMURTI => 5;
use constant SE_SIDM_DJWHAL_KHUL => 6;
use constant SE_SIDM_YUKTESHWAR => 7;
use constant SE_SIDM_JN_BHASIN => 8;
use constant SE_SIDM_BABYL_KUGLER1 => 9;
use constant SE_SIDM_BABYL_KUGLER2 => 10;
use constant SE_SIDM_BABYL_KUGLER3 => 11;
use constant SE_SIDM_BABYL_HUBER => 12;
use constant SE_SIDM_BABYL_ETPSC => 13;
use constant SE_SIDM_ALDEBARAN_15TAU => 14;
use constant SE_SIDM_HIPPARCHOS => 15;
use constant SE_SIDM_SASSANIAN => 16;
use constant SE_SIDM_GALCENT_0SAG => 17;
use constant SE_SIDM_J2000 => 18;
use constant SE_SIDM_J1900 => 19;
use constant SE_SIDM_B1950 => 20;
use constant SE_SIDM_SURYASIDDHANTA => 21;
use constant SE_SIDM_SURYASIDDHANTA_MSUN => 22;
use constant SE_SIDM_ARYABHATA => 23;
use constant SE_SIDM_ARYABHATA_MSUN => 24;
use constant SE_SIDM_SS_REVATI => 25;
use constant SE_SIDM_SS_CITRA => 26;
use constant SE_SIDM_TRUE_CITRA => 27;
use constant SE_SIDM_TRUE_REVATI => 28;
use constant SE_SIDM_TRUE_PUSHYA => 29;
use constant SE_SIDM_GALCENT_RGILBRAND => 30;
use constant SE_SIDM_GALEQU_IAU1958 => 31;
use constant SE_SIDM_GALEQU_TRUE => 32;
use constant SE_SIDM_GALEQU_MULA => 33;
use constant SE_SIDM_GALALIGN_MARDYKS => 34;
use constant SE_SIDM_TRUE_MULA => 35;
use constant SE_SIDM_GALCENT_MULA_WILHELM => 36;
use constant SE_SIDM_ARYABHATA_522 => 37;
use constant SE_SIDM_BABYL_BRITTON => 38;
use constant SE_SIDM_TRUE_SHEORAN => 39;
use constant SE_SIDM_GALCENT_COCHRANE => 40;
use constant SE_SIDM_GALEQU_FIORENZA => 41;
use constant SE_SIDM_VALENS_MOON => 42;
use constant SE_SIDM_LAHIRI_1940 => 43;
use constant SE_SIDM_LAHIRI_VP285 => 44;
use constant SE_SIDM_KRISHNAMURTI_VP291 => 45;
use constant SE_SIDM_LAHIRI_ICRC => 46;
##define SE_SIDM_MANJULA         43
use constant SE_SIDM_USER => 255; # user-defined ayanamsha, t0 is TT

use constant SE_NSIDM_PREDEF => 47;

# used for swe_nod_aps():
use constant SE_NODBIT_MEAN => 1; # mean nodes/apsides
use constant SE_NODBIT_OSCU => 2; # osculating nodes/apsides
use constant SE_NODBIT_OSCU_BAR => 4; # same, but motion about solar system barycenter is considered
use constant SE_NODBIT_FOPOINT => 256; # focal point of orbit instead of aphelion

# default ephemeris used when no ephemeris flagbit is set
use constant SEFLG_DEFAULTEPH => SEFLG_SWIEPH;

use constant SE_MAX_STNAME => 256; # maximum size of fixstar name;
# the parameter star in swe_fixstar
# must allow twice this space for
# the returned star name.
# 

# defines for eclipse computations

use constant SE_ECL_CENTRAL => 1;
use constant SE_ECL_NONCENTRAL => 2;
use constant SE_ECL_TOTAL => 4;
use constant SE_ECL_ANNULAR => 8;
use constant SE_ECL_PARTIAL => 16;
use constant SE_ECL_ANNULAR_TOTAL => 32;
use constant SE_ECL_HYBRID => 32; # = annular-total
use constant SE_ECL_PENUMBRAL => 64;
use constant SE_ECL_ALLTYPES_SOLAR => (SE_ECL_CENTRAL|SE_ECL_NONCENTRAL|SE_ECL_TOTAL|SE_ECL_ANNULAR|SE_ECL_PARTIAL|SE_ECL_ANNULAR_TOTAL);
use constant SE_ECL_ALLTYPES_LUNAR => (SE_ECL_TOTAL|SE_ECL_PARTIAL|SE_ECL_PENUMBRAL);
use constant SE_ECL_VISIBLE => 128;
use constant SE_ECL_MAX_VISIBLE => 256;
use constant SE_ECL_1ST_VISIBLE => 512; # begin of partial eclipse
use constant SE_ECL_PARTBEG_VISIBLE => 512; # begin of partial eclipse
use constant SE_ECL_2ND_VISIBLE => 1024; # begin of total eclipse
use constant SE_ECL_TOTBEG_VISIBLE => 1024; # begin of total eclipse
use constant SE_ECL_3RD_VISIBLE => 2048; # end of total eclipse
use constant SE_ECL_TOTEND_VISIBLE => 2048; # end of total eclipse
use constant SE_ECL_4TH_VISIBLE => 4096; # end of partial eclipse
use constant SE_ECL_PARTEND_VISIBLE => 4096; # end of partial eclipse
use constant SE_ECL_PENUMBBEG_VISIBLE => 8192; # begin of penumbral eclipse
use constant SE_ECL_PENUMBEND_VISIBLE => 16384; # end of penumbral eclipse
use constant SE_ECL_OCC_BEG_DAYLIGHT => 8192; # occultation begins during the day
use constant SE_ECL_OCC_END_DAYLIGHT => 16384; # occultation ends during the day
use constant SE_ECL_ONE_TRY => (32*1024);
# check if the next conjunction of the moon with
# a planet is an occultation; don't search further 

# for swe_rise_transit()
use constant SE_CALC_RISE => 1;
use constant SE_CALC_SET => 2;
use constant SE_CALC_MTRANSIT => 4;
use constant SE_CALC_ITRANSIT => 8;
use constant SE_BIT_DISC_CENTER => 256; # to be or'ed to SE_CALC_RISE/SET,
# if rise or set of disc center is
# required 
use constant SE_BIT_DISC_BOTTOM => 8192; # to be or'ed to SE_CALC_RISE/SET,
# if rise or set of lower limb of
# disc is requried 
use constant SE_BIT_GEOCTR_NO_ECL_LAT => 128; # use geocentric rather than topocentric
# position of object and
# ignore its ecliptic latitude 
use constant SE_BIT_NO_REFRACTION => 512; # to be or'ed to SE_CALC_RISE/SET,
# if refraction is to be ignored 
use constant SE_BIT_CIVIL_TWILIGHT => 1024; # to be or'ed to SE_CALC_RISE/SET
use constant SE_BIT_NAUTIC_TWILIGHT => 2048; # to be or'ed to SE_CALC_RISE/SET
use constant SE_BIT_ASTRO_TWILIGHT => 4096; # to be or'ed to SE_CALC_RISE/SET
use constant SE_BIT_FIXED_DISC_SIZE => 16384; # or'ed to SE_CALC_RISE/SET:
# neglect the effect of distance on
# disc size 
use constant SE_BIT_FORCE_SLOW_METHOD => 32768; # This is only an Astrodienst in-house
# test flag. It forces the usage
# of the old, slow calculation of
# risings and settings. 
use constant SE_BIT_ASTROLOGICAL_RISING => (SE_BIT_DISC_CENTER | SE_BIT_NO_REFRACTION);
use constant SE_BIT_HINDU_RISING => (SE_BIT_DISC_CENTER|SE_BIT_NO_REFRACTION|SE_BIT_GEOCTR_NO_ECL_LAT);

# for swe_azalt() and swe_azalt_rev()
use constant SE_ECL2HOR => 0;
use constant SE_EQU2HOR => 1;
use constant SE_HOR2ECL => 0;
use constant SE_HOR2EQU => 1;

# for swe_refrac()
use constant SE_TRUE_TO_APP => 0;
use constant SE_APP_TO_TRUE => 1;

#
# only used for experimenting with various JPL ephemeris files
# which are available at Astrodienst's internal network
# 
use constant SE_DE_NUMBER => 441;
use constant SE_FNAME_DE200 => "de200.eph";
use constant SE_FNAME_DE403 => "de403.eph";
use constant SE_FNAME_DE404 => "de404.eph";
use constant SE_FNAME_DE405 => "de405.eph";
use constant SE_FNAME_DE406 => "de406.eph";
use constant SE_FNAME_DE431 => "de431.eph";
use constant SE_FNAME_DE441 => "de441.eph";
use constant SE_FNAME_DFT => SE_FNAME_DE441; # former _DE431
use constant SE_STARFILE_OLD => "fixstars.cat";
use constant SE_STARFILE => "sefstars.txt";
use constant SE_ASTNAMFILE => "seasnam.txt";
use constant SE_FICTFILE => "seorbel.txt";

#
# ephemeris path
# this defines where ephemeris files are expected if the function
# swe_set_ephe_path() is not called by the application.
# Normally, every application should make this call to define its
# own place for the ephemeris files.
# 

use constant SE_EPHE_PATH => ".:/home/ephe/:ephe/";
# at Astrodienst, all ephemeris files are in /home/ephe (asteroids in /home/ephe/ast*)

# defines for function swe_split_deg() (in swephlib.c)
use constant SE_SPLIT_DEG_ROUND_SEC => 1;
use constant SE_SPLIT_DEG_ROUND_MIN => 2;
use constant SE_SPLIT_DEG_ROUND_DEG => 4;
use constant SE_SPLIT_DEG_ZODIACAL => 8;
use constant SE_SPLIT_DEG_NAKSHATRA => 1024;
use constant SE_SPLIT_DEG_KEEP_SIGN => 16; # don't round to next sign,
# e.g. 29.9999999 will be rounded
# to 29d59'59" (or 29d59' or 29d) 
use constant SE_SPLIT_DEG_KEEP_DEG => 32; # don't round to next degree
# e.g. 13.9999999 will be rounded
# to 13d59'59" (or 13d59' or 13d) 

# for heliacal functions
use constant SE_HELIACAL_RISING => 1;
use constant SE_HELIACAL_SETTING => 2;
use constant SE_MORNING_FIRST => SE_HELIACAL_RISING;
use constant SE_EVENING_LAST => SE_HELIACAL_SETTING;
use constant SE_EVENING_FIRST => 3;
use constant SE_MORNING_LAST => 4;
use constant SE_ACRONYCHAL_RISING => 5; # still not implemented
use constant SE_ACRONYCHAL_SETTING => 6; # still not implemented
use constant SE_COSMICAL_SETTING => SE_ACRONYCHAL_SETTING;

use constant SE_HELFLAG_LONG_SEARCH => 128;
use constant SE_HELFLAG_HIGH_PRECISION => 256;
use constant SE_HELFLAG_OPTICAL_PARAMS => 512;
use constant SE_HELFLAG_NO_DETAILS => 1024;
use constant SE_HELFLAG_SEARCH_1_PERIOD => (1 << 11); # 2048
use constant SE_HELFLAG_VISLIM_DARK => (1 << 12); # 4096
use constant SE_HELFLAG_VISLIM_NOMOON => (1 << 13); # 8192
# the following undocumented defines are for test reasons only
use constant SE_HELFLAG_VISLIM_PHOTOPIC => (1 << 14); # 16384
use constant SE_HELFLAG_VISLIM_SCOTOPIC => (1 << 15); # 32768
use constant SE_HELFLAG_AV => (1 << 16); # 65536
use constant SE_HELFLAG_AVKIND_VR => (1 << 16); # 65536
use constant SE_HELFLAG_AVKIND_PTO => (1 << 17);
use constant SE_HELFLAG_AVKIND_MIN7 => (1 << 18);
use constant SE_HELFLAG_AVKIND_MIN9 => (1 << 19);
use constant SE_HELFLAG_AVKIND => (SE_HELFLAG_AVKIND_VR|SE_HELFLAG_AVKIND_PTO|SE_HELFLAG_AVKIND_MIN7|SE_HELFLAG_AVKIND_MIN9);
use constant TJD_INVALID => 99999999.0;

use constant SE_PHOTOPIC_FLAG => 0;
use constant SE_SCOTOPIC_FLAG => 1;
use constant SE_MIXEDOPIC_FLAG => 2;

# for swe_set_tid_acc() and ephemeris-dependent delta t:
# intrinsic tidal acceleration in the mean motion of the moon,
# not given in the parameters list of the ephemeris files but computed
# by Chapront/Chapront-Touze/Francou A&A 387 (2002), p. 705.
# 
use constant SE_TIDAL_DE200 => (-23.8946);
use constant SE_TIDAL_DE403 => (-25.580); # was (-25.8) until V. 1.76.2
use constant SE_TIDAL_DE404 => (-25.580); # was (-25.8) until V. 1.76.2
use constant SE_TIDAL_DE405 => (-25.826); # was (-25.7376) until V. 1.76.2
use constant SE_TIDAL_DE406 => (-25.826); # was (-25.7376) until V. 1.76.2
use constant SE_TIDAL_DE421 => (-25.85); # JPL Interoffice Memorandum 14-mar-2008 on DE421 Lunar Orbit
use constant SE_TIDAL_DE422 => (-25.85); # JPL Interoffice Memorandum 14-mar-2008 on DE421 (sic!) Lunar Orbit
use constant SE_TIDAL_DE430 => (-25.82); # JPL Interoffice Memorandum 9-jul-2013 on DE430 Lunar Orbit
use constant SE_TIDAL_DE431 => (-25.80); # IPN Progress Report 42-196 - February 15, 2014, p. 15; was (-25.82) in V. 2.00.00
use constant SE_TIDAL_DE441 => (-25.936); # from an email by Jon Giorgini to DK on 11 Apr 2021
use constant SE_TIDAL_26 => (-26.0);
use constant SE_TIDAL_STEPHENSON_2016 => (-25.85);
use constant SE_TIDAL_STEPHENSON_2020 => (-25.82); # mail from Jon Giorgini to DK on 8-Oct-2026 (DE430)
use constant SE_TIDAL_DEFAULT => SE_TIDAL_DE441;
use constant SE_TIDAL_AUTOMATIC => 999999;
use constant SE_TIDAL_SWIEPH => SE_TIDAL_DEFAULT;
use constant SE_TIDAL_JPLEPH => SE_TIDAL_DEFAULT;

# for function swe_set_delta_t_userdef()
use constant SE_DELTAT_AUTOMATIC => (-1E-10);

use constant SE_MODEL_DELTAT => 0;
use constant SE_MODEL_PREC_LONGTERM => 1;
use constant SE_MODEL_PREC_SHORTTERM => 2;
use constant SE_MODEL_NUT => 3;
use constant SE_MODEL_BIAS => 4;
use constant SE_MODEL_JPLHOR_MODE => 5;
use constant SE_MODEL_JPLHORA_MODE => 6;
use constant SE_MODEL_SIDT => 7;
use constant NSE_MODELS => 8;

# precession models
use constant SEMOD_NPREC => 12;
use constant SEMOD_PREC_IAU_1976 => 1;
use constant SEMOD_PREC_LASKAR_1986 => 2;
use constant SEMOD_PREC_WILL_EPS_LASK => 3;
use constant SEMOD_PREC_WILLIAMS_1994 => 4;
use constant SEMOD_PREC_SIMON_1994 => 5;
use constant SEMOD_PREC_IAU_2000 => 6;
use constant SEMOD_PREC_BRETAGNON_2003 => 7;
use constant SEMOD_PREC_IAU_2006 => 8;
use constant SEMOD_PREC_VONDRAK_2011 => 9;
use constant SEMOD_PREC_OWEN_1990 => 10;
use constant SEMOD_PREC_NEWCOMB => 11;
use constant SEMOD_PREC_VONDRAK_OWEN => 12;
use constant SEMOD_PREC_DEFAULT => SEMOD_PREC_VONDRAK_OWEN;
# SE versions before 1.70 used IAU 1976 precession for
# a limited time range of 2 centuries in combination with
# the long-term precession Simon 1994.
# 
use constant SEMOD_PREC_DEFAULT_SHORT => SEMOD_PREC_VONDRAK_OWEN;

# nutation models
use constant SEMOD_NNUT => 5;
use constant SEMOD_NUT_IAU_1980 => 1;
use constant SEMOD_NUT_IAU_CORR_1987 => 2; # Herring's (1987) corrections to IAU 1980
# nutation series. AA (1996) neglects them.
use constant SEMOD_NUT_IAU_2000A => 3; # very time consuming !
use constant SEMOD_NUT_IAU_2000B => 4; # fast, but precision of milli-arcsec
use constant SEMOD_NUT_WOOLARD => 5;
use constant SEMOD_NUT_DEFAULT => SEMOD_NUT_IAU_2000B; # fast, but precision of milli-arcsec

# methods for sidereal time
use constant SEMOD_NSIDT => 4;
use constant SEMOD_SIDT_IAU_1976 => 1;
use constant SEMOD_SIDT_IAU_2006 => 2;
use constant SEMOD_SIDT_IERS_CONV_2010 => 3;
use constant SEMOD_SIDT_LONGTERM => 4;
use constant SEMOD_SIDT_DEFAULT => SEMOD_SIDT_LONGTERM;
##define SEMOD_SIDT_DEFAULT          SEMOD_SIDT_IERS_CONV_2010

# frame bias methods
use constant SEMOD_NBIAS => 3;
use constant SEMOD_BIAS_NONE => 1; # ignore frame bias
use constant SEMOD_BIAS_IAU2000 => 2; # use frame bias matrix IAU 2000
use constant SEMOD_BIAS_IAU2006 => 3; # use frame bias matrix IAU 2006
use constant SEMOD_BIAS_DEFAULT => SEMOD_BIAS_IAU2006;

# methods of JPL Horizons (iflag & SEFLG_JPLHOR),
# using daily dpsi, deps;  see explanations below 
use constant SEMOD_NJPLHOR => 2;
use constant SEMOD_JPLHOR_LONG_AGREEMENT => 1; # daily dpsi and deps from file are
# limited to 1962 - today. JPL uses the
# first and last value for all  dates
# beyond this time range. 
use constant SEMOD_JPLHOR_DEFAULT => SEMOD_JPLHOR_LONG_AGREEMENT;
# Note, currently this is the only option for SEMOD_JPLHOR..
# SEMOD_JPLHOR_LONG_AGREEMENT, if combined with SEFLG_JPLHOR provides good
# agreement with JPL Horizons for 9998 BC (-9997) until 9999 CE.
# - After 20-jan-1962 until today, Horizons uses correct dpsi and deps.
# - For dates before that, it uses dpsi and deps of 20-jan-1962, which
#   provides a continuous ephemeris, but does not make sense otherwise.
# - Before 1.1.1799 and after 1.1.2202, the precession model Owen 1990
#   is used, as in Horizons.
# An agreement with Horizons to a couple of milli arc seconds is achieved
# for the whole time range of Horizons. (BC 9998-Mar-20 to AD 9999-Dec-31 TT.)
# 

# methods of approximation of JPL Horizons (iflag & SEFLG_JPLHORA),
# without dpsi, deps; see explanations below 
use constant SEMOD_NJPLHORA => 3;
use constant SEMOD_JPLHORA_1 => 1;
use constant SEMOD_JPLHORA_2 => 2;
use constant SEMOD_JPLHORA_3 => 3;
use constant SEMOD_JPLHORA_DEFAULT => SEMOD_JPLHORA_3;
# With SEMOD_JPLHORA_1, planetary positions are always calculated
# using a recent precession/nutation model. Frame bias matrix is applied
# with some correction to RA and another correction added to epsilon.
# This provides a very good approximation of JPL Horizons positions.
# 
# With SEMOD_JPLHORA_2, frame bias as recommended by IERS Conventions 2003
# and 2010 is *not* applied. Instead, dpsi_bias and deps_bias are added to
# nutation. This procedure is found in some older astronomical software.
# Equatorial apparent positions will be close to JPL Horizons
# (within a few mas) between 1962 and current years. Ecl. longitude
# will be good, latitude bad.
# 
# With SEMOD_JPLHORA_3 works like SEMOD_JPLHORA_1 after 1962, but like
# SEFLG_JPLHOR before that. This allows EXTREMELY good agreement with JPL
# Horizons over its whole time range.
# 

use constant SEMOD_NDELTAT => 6;
use constant SEMOD_DELTAT_STEPHENSON_MORRISON_1984 => 1;
use constant SEMOD_DELTAT_STEPHENSON_1997 => 2;
use constant SEMOD_DELTAT_STEPHENSON_MORRISON_2004 => 3;
use constant SEMOD_DELTAT_ESPENAK_MEEUS_2006 => 4;
use constant SEMOD_DELTAT_STEPHENSON_ETC_2016 => 5;
use constant SEMOD_DELTAT_STEPHENSON_ETC_2020 => 6;
use constant SEMOD_DELTAT_DEFAULT => SEMOD_DELTAT_STEPHENSON_ETC_2020;


# Names kept for compatibility with older versions of this Perl module.
# They are not (or no longer) defined in swephexp.h.
use constant SE_TIDAL_MOSEPH => SE_TIDAL_DE404; # the Moshier ephemeris was removed in SE3
use constant SE_SIDM_GALCENT_RGBRAND => SE_SIDM_GALCENT_RGILBRAND;
use constant SE_SIDM_BABYL_SHEORAN => SE_SIDM_TRUE_SHEORAN;
use constant SE_SIDM_BABYL_COCHRANE => SE_SIDM_GALCENT_COCHRANE;
use constant SE_SIDM_BABYL_FIORENZA => SE_SIDM_GALEQU_FIORENZA;


1;
__END__
=pod

=encoding utf-8

=head1 NAME

SwissEph - The Swiss Ephemeris Perl Module

It is maintained on Github https://github.com/aloistr/perl-sweph

=head1 SYNOPSIS

=head2 DESCRIPTION

SwissEph is a Perl wrapper for the Swiss Ephemeris (see 
https://www.astro.com/swisseph). It is implemented as an XSUB. 

This manual only tells how to call the Swiss Ephemeris functions from Perl.
For more detailed information, use the Swiss Ephemeris Programmers' Manual 
and the general documentation: 
https://www.astro.com/swisseph/swephprg.htm and
https://www.astro.com/swisseph/swisseph.htm

For questions not answered in the  documentation, please become a member 
of the Swiss Ephemeris Mailing list: swisseph@groups.io and ask them
there.

For installation instructions, please see the README file on github
https://github.com/aloistr/perl-sweph


=head2 Simple example

  use SwissEph qw(:all);

  my $ERR = -1;
  my $day = 1;
  my $month = 1;
  my $year = 2000;
  my $hour = 2.9876;
  my $gregflag = SE_GREG_CAL; # for Gregorian calendar
  my $geolat = 47; # geographical latitude
  my $geolon =  8; # geographical longitude
  
  # Julian day number UT
  my $tjd_ut = swe_julday($year, $month, $day, $hour, $gregflag);

  # position of Sun
  my $ref = swe_calc_ut($tjd_ut, SE_SUN, SEFLG_SPEED);
  if ($ref->{retval} == $ERR) {
    print "Error: $ref->{serr}\n";
    exit;
  }
  print "Position of Sun:\n";
  print "long=$ref->{xx}->[0], lat=$ref->{xx}->[1], r=$ref->{xx}->[2], ";
  print "speed=$ref->{xx}->[3]\n";

  # House cusps, Placidus
  $ref = swe_houses($tjd_ut, $geolat, $geolon, "P");
  print "armc = $ref->{armc}\n";
  print "mc   = $ref->{mc}\n";
  print "asc  = $ref->{asc}\n";
  print "houses:\n";
  for (my $i = 1; $i <= 12; $i++) {
    print "  $i:\t$ref->{cusps}->[$i]\n";
  }

=head2 Testing functions from command line

perl -e allows testing of functions directly from the command line.
Example

perl -e 'use SwissEph qw(:all); use Data::Dumper qw( Dumper ); $r = swe_calc(2340000,SE_PLUTO,SEFLG_SPEED); print Dumper($r);'

  $VAR1 = {
          'retval' => 256,
          'xx' => [
                    '122.130807298779',
                    '4.62520037690129',
                    '39.2320159608655',
                    '0.0280505903662191',
                    '0.00160563980064327',
                    '-0.00462759291078111'
                  ]
        };


=head2 EXPORT

None by default.
Any function can be imported (all functions are included in C<@EXPORT_OK>).
All functions can be imported as follows:

use SwissEph(':all');

In addition to the functions declared in the XS file, the module SwissEph.pm 
exports all constants required for the use of the Swiss Ephemeris.

=head1 FUNCTIONS

=head2 $ref = swe_version();

=head3 Output: $ref     hash reference, which contains:

  ->version_sweperl  Version number of Perl wrapper (from SwissEph.pm)
  ->version_swisseph Version of Swiss Ephemeris (from SE_VERSION)


=head2 $lpath = swe_get_library_path();
  
Function returns path in which the dynamical Swiss Ephemeris library libswe.so resides. 
If it is running with a DLL, then it returns the path of the DLL.
If SwissEph.so is linked statically with libswe.a, the path of SwissEph.so is returned.

=head2 $denum = swe_get_denum();

Function returns the number of the JPL ephemeris on which the current
ephemeris data are based, e.g. 441 for DE441 (Swiss Ephemeris 3).

=head2 $ref = swe_get_current_file_data($ifno);

Function returns data of the ephemeris file used in the last call of
swe_calc() or swe_fixstar().

=head3 Input:  $ifno   0 planet file (sepl*.se3) or JPL file, 3 asteroid or planetary moon file, 4 star file (1 and 2 are unused in SE3)

=head3 Output: $ref     hash reference, which contains:

  ->fnam     file name; undef if there are no data for $ifno.
             The built-in ephemeris (1200 CE - 2400 CE) is returned as the
             bare file name sepl_12.se3 or sepl_18.se3, a file on disk with its directory.
  ->tfstart  start date of the file (Julian day)
  ->tfend    end date of the file (Julian day)
  ->denum    number of the JPL ephemeris the file is based on
             (tfstart, tfend and denum are 0 for a JPL file or a star file)


=head1 Opening and Closing the Ephemeris


=head2 swe_set_ephe_path($path);

  Function tells the SwissEphemeris where to finde the ephemeris files.

=head3 Input:  $path   Path of the ephemeris files


=head2 swe_set_jpl_file($filename);

Function tells the SwissEphemeris which JPL ephemeris file to use.

This function is only needed if a JPL ephemeris is used, and if
this JPL ephemeris is not the standard one.


=head2 swe_close( );
  
Function closes all open files and frees all space that was allocated
for the use of the Swiss Ephemeris.


=head1 Julian Day Number and Calendar Conversions


=head2 $tjd = swe_julday($year, $month, $day, $hour, $calflag);

Function calculates the Julian Daynumber from a calendar date.
$calflag can have two values:

  $calflag=SE_GREG_CAL; # use Gregorian calendar
  $calflag=SE_JUL_CAL;  # use Gregorian calendar

$calflag may be omitted. If so, calendar dates before 1582/10/15 are 
treated as Julian, whereas dates after 1582/10/15 are treated as 
Gregorian.

The function does no range check on input values. For example, month = 4, day = 31 will
be interpreted like monht = 5, day = 1.


=head2 $ref = swe_date_conversion($year, $month, $day, $hour, $calendar);

Function calculates the Julian day number like swe_julday() and checks
in addition whether the date is legal.

=head3 Input:

  $year, $month, $day, $hour   date; $hour in decimal hours
  $calendar  'g' for Gregorian, 'j' for Julian calendar

=head3 Output: $ref     hash reference, which contains:

  ->retval   0 (OK) if the date is legal, -1 (ERR) if not
  ->tjd      Julian day number


=head2 $ref = swe_revjul($tjd, $calflag);

Function calculates the calendar date of a given julian day number.
$calflag is optional, vide explanation of swe_julday( ).

=head3 Output: $ref     hash reference, which contains:

      ->iyar   year
      ->imon   month
      ->iday   day
      ->dhou   hour (double)
      ->ihour  hour (integer)
      ->imin   minute
      ->dsec   second (double)


=head2 $ref = swe_utc_time_zone($year, $month, $day, $hour, $min, $sec, $dtimezone);

Function converts local time to UTC, given a time zone offset,
or UTC to local time, in hours.

=head3 input

    year ... sec     date and time (sec may be a double)
    dtimezone       timezone offset, in hours

=head3 Output: $ref     hash reference, which contains:

      ->iyear_out   year
      ->imonth_out  month
      ->iday_out    day
      ->ihour_out   hour (integer)
      ->imin_out    minute
      ->dsec_out    second (double)
 
  For time zones east of Greenwich, d_timezone is positive.
  For time zones west of Greenwich, d_timezone is negative.
 
  For conversion from local time to utc, use +d_timezone.
  For conversion from utc to local time, use -d_timezone.


=head2 $ref = swe_utc_to_jd($iyar, $imon, $iday, $ihou, $imin, $dsec, $calflag);

Function calculates the Julian Daynumber from a calendar date in UTC.
As for the input, note that dsec is a double.
$calflag is optional, see explanation of swe_julday( ).
Note: 60 <= dsec < 61 is allowed, if it is a valid leap second.

=head3 Output: $ref     hash reference, which contains:

      ->retval ERR or OK
      ->serr   Error string, on error only
      ->tjd_ut Julian day UT (UT1)
      ->tjd_et Julian day ET (TT)


=head2 $ref = swe_jdet_to_utc($tjd, $calflag);

Function calculates the calendar date UTC for a given 
Julian day number, where the Julian day number is ET (TT).
$calflag is optional, see explanation of swe_julday( ).

=head3 Output: $ref     hash reference, which contains:

      ->iyar   year
      ->imon   month
      ->iday   day
      ->ihour  hour 
      ->imin   minute
      ->dsec   second
  Note: in case of a leap second, 60 <= dsec < 61


=head2 $ref = swe_jdut1_to_utc($tjd, $calflag);

Function calculates the calendar date UTC for a given 
Julian day number, where the Julian day number is UT (UT1).
$calflag is optional, see explanation of swe_julday( ).

=head3 Output: $ref     hash reference, which contains:

      ->iyar   year
      ->imon   month
      ->iday   day
      ->ihour  hour 
      ->imin   minute
      ->dsec   second
  Note: in case of a leap second, 60 <= dsec < 61


=head2 $dow = swe_day_of_week($tjd);

Function returns the day of week for a Julian day number.
Monday = 0, ... Sunday = 6.


=head1 Delta T and Tidal Acceleration of the Moon

=head2 $dt = swe_deltat($tjd_ut);
  
Function calculates Delta T for a given Julian day number in 
Ephemeris Time. 

=head3 Input:  $tjd_ut  Julian day number, Universal Time

=head3 Output: $dt      Delta T in days

Unless you use the Moshier ephemeris, do not use this
function before calling swe_set_ephe_path() or swe_set_jplfile().


=head2 $ref = swe_deltat_ex($tjd_ut, $ephe_flag);
  
Function calculates Delta T for a given Julian day number in 
Ephemeris Time. Delta T value is adjusted to ephemeris chosen.

=head3 Input: 

  $tjd_ut   Julian day number, Universal Time
  $epheflag Ephemeris flag SEFLG_SWIEPH, SEFLG_JPLEPH, or SEFLG_MOSEPH

=head3 Output:

  $dt       Delta T in days
  $serr     warning (optional)

  Unless you use the Moshier ephemeris, do not use this
  function before calling swe_set_ephe_path() or swe_set_jplfile().


=head2 swe_set_delta_t_userdef($dt);

Function sets Delta T to a fixed user-defined value. After a call
of this function, swe_deltat() and swe_deltat_ex() always return
the value set by this function. In order to return to automatic
Delta T, call swe_set_delta_t_userdef(SE_DELTAT_AUTOMATIC). 


=head2 $tacc = swe_get_tid_acc( );

Function returns the tidal acceleration on which the Swiss Ephemeris
is based.


=head2 swe_set_tid_acc($tacc);

Function sets the tidal acceleration to any other value. This is 
relevant for Delta T calculations.


=head1 Sidereal Time


=head2 $tsid = swe_sidtime($tjd_ut);

Function calculates sidereal time in hours for a given Julian 
day number in Universal Time.


=head2 $tsid = swe_sidtime0($tjd_ut, $eps, $nut);

Function calculates sidereal time in hours

=head3 Input:

$tjd_ut     Julian day number in Universal Time
$eps        Obliquity of ecliptic, degrees
$nut        Nutation in longitude, degrees

This function provides the same result as swe_sidtime(), if $eps is
the obliquity of the true ecliptic of date (mean eps + nutation in
obliquity).


=head1 Time Equation


=head2 $ref = swe_time_equ($tjd_ut);

Function calculates the time equation

=head3 Input:  $tjd_ut  Julian day number, Universal Time

=head3 Output: $ref     hash reference, which contains:

	-> retval     OK or ERR
	-> time_equ   time equation in days
	-> serr       error message (on error only)


=head2 Conversions between LMT and LAT (Local Mean/Apparent Time)

=head2 $ref = swe_lmt_to_lat($tjd_lmt, $geolon);

Function converts Local Mean Time to Local Apparent Time

=head3 Input:
	
	$tjd_lmt Julian day number, Local Mean Time
	$geolon  geographic longitude

=head3 Output: $ref     hash reference, which contains:

          -> retval     OK or ERR
          -> tjd_lat   Julian day number, Local Apparent time
          -> serr       error message (on error only)


=head2 $ref = swe_lat_to_lmt($tjd_lat, $geolon);

Function converts Local Apparent Time to Local Mean Time

=head3 Input:

	$tjd_lat Julian day number, Local Apparent Time
	$geolon  geographic longitude

=head3 Output: $ref     hash reference, which contains:

	-> retval     OK or ERR
	-> tjd_lmt   Julian day number, Local Mean time
	-> serr       error message (on error only)


=head1 Positions of Celestial Bodies

=head2 $ref = swe_calc($tjd_et, $ipl, $iflag);

Function calculates the position of a planet or asteroid.

=head3 Input:

	$tjd_et  Julian day number, Ephemeris Time
	$ipl     Planet identification number (see below)
	$iflag   Calculation specifications (see below)

=head3 Output: $ref     hash reference, which contains:

	-> retval     ERR or $iflag; $iflag may have been corrected
	-> serr  Error string, on error only
	-> xx    array reference for array of 6 doubles.
	  The content of this array depends on the calculation specifications in iflag.


=head2 $ref = swe_calc_ut($tjd_ut, $ipl, $iflag);

Function does the same as swe_calc(), but for a Universal Time
Julian day number.

=head3 Input:

	$tjd_ut  Julian day number, Universal Time
	$ipl     Planet identification number (see below)
	$iflag   Calculation specifications (see below)

=head3 Output: $ref     hash reference, which contains:

	-> retval     ERR or $iflag; $iflag may have been corrected
	-> serr  Error string, on error only
	-> xx    array reference for array of 6 doubles.
	  The content of this array depends on the calculation specifications in iflag.


=head2 $ref = swe_calc_pctr($tjd_et, $ipl, $iplctr, $iflag);

Function calculates the position of a planet or asteroid, relative to a center object iplctr

=head3 Input:

	$tjd_et  Julian day number, Ephemeris Time
	$ipl     Planet identification number (see below)
	$iplctr	 center planet number
	$iflag   Calculation specifications (see below)

=head3 Output: $ref     hash reference, which contains:

	-> retval     ERR or $iflag; $iflag may have been corrected
	-> serr  Error string, on error only
	-> xx    array reference for array of 6 doubles.
	  The content of this array depends on the calculation specifications in iflag.


=head2 Planet numbers ($ipl) for swe_calc() function family

  Many Swiss Ephemeris functions use planet numbers to identify the
  planet for which a calculation is to be done. For this, you can
  use the constants defined in SwissEph.pm:

  SE_SUN, SE_MOON, SE_MERCURY, SE_VENUS, SE_MARS, SE_JUPITER, 
  SE_SATURN, SE_URANUS, SE_NEPTUNE, SE_PLUTO, SE_MEAN_NODE, 
  SE_TRUE_NODE, SE_MEAN_APOG, SE_OSCU_APOG, SE_INTP_APOG,
  SE_INTP_PERG, SE_EARTH, SE_CHIRON, SE_PHOLUS, SE_CERES, 
  SE_PALLAS, SE_JUNO, SE_VESTA.

  For asteroids, the planet number is defined as:
  $ipl = SE_AST_OFFSET + minor_planet_catalogue_number;

  For more info, e.g. fictitious bodies, see the constants list
  in SwissEph.pm.


=head2 Calculation flags ($iflag) for swe_calc( ) 

  The function swe_calc( ) can provide different kinds of planetary 
  positions, e.g. it can provide them in different coordinate systems,
  or it can provid true or apparent positions, geocentric, heliocentric,
  or barycentric positions, etc. etc. In order to specify the result 
  you need, use the input variable $iflag. $iflag is a bit map. The
  calculation specification are or'ed as single bits to this bit map.

  SEFLG_JPLEPH = 1          # use JPL ephemeris
  SEFLG_SWIEPH = 2          # use SWISSEPH ephemeris
  SEFLG_MOSEPH = 4          # use Moshier ephemeris
  SEFLG_DEFAULTEPH = SEFLG_SWIEPH  
  SEFLG_HELCTR = 8          # return heliocentric position
  SEFLG_TRUEPOS = 16        # return true positions, not apparent
  SEFLG_J2000 = 32          # no precession, i.e. give J2000 equinox
  SEFLG_NONUT = 64          # no nutation, i.e. mean equinox of date
  SEFLG_SPEED3 = 128        # speed from 3 positions (do not use it,
		            # SEFLG_SPEED is faster and more precise.)
  SEFLG_SPEED = 256         # high precision speed
  SEFLG_NOGDEFL = 512       # turn off gravitational deflection
  SEFLG_NOABERR = 1024      # turn off 'annual' aberration of light
  SEFLG_EQUATORIAL = (2*1024) # equatorial positions are wanted
  SEFLG_XYZ = (4*1024)      # cartesian, not polar, coordinates
  SEFLG_RADIANS = (8*1024)  # coordinates in radians, not degrees
  SEFLG_BARYCTR = (16*1024) # barycentric positions
  SEFLG_TOPOCTR = (32*1024) # topocentric positions
  SEFLG_SIDEREAL = (64*1024)# sidereal positions
  SEFLG_ICRS = (128*1024)   # ICRS (DE406 reference frame)
  SEFLG_DPSIDEPS_1980 = (256*1024) # reproduce JPL Horizons
                                   # 1962 - today to 0.002 arcsec.
  SEFLG_JPLHOR = (256*1024)        # same
  SEFLG_JPLHOR_APPROX = (512*1024) # approximate JPL Horizons 1962 - today
  SEFLG_CENTER_BODY   = (1024*1024)# calculate position of center of body (COB) of planet, not barycenter of its system 


=head2 swe_set_topo($geolon, $geolat, $geoalt);

  Function sets the geographical position for topocentric calculations.
  Call this function before calling swe_calc( ) with the topocentric 
  flag (SEFLG_TOPOCTR).

  Input:  $geolon  Geographical longitude
          $geolat  Geographical latitude
          $geoalt  Height above sea level in meters


=head2 swe_set_sid_mode($isidmode, $t0, $ayan_t0);

  Function sets the ayanamsa for the calculation of sidereal positions
  of planets or fixed stars. Call this function before calling swe_calc( )
  with the sidereal flag (SEFLG_SIDEREAL).

  Input:  $isidmode Sidereal mode, s. below.
          $t0       To define your own ayanamsa: start time.
	            0, if you use a predefined ayanamsa
          $ayan_t0  To define your own ayanamsa: ayanamsa at start time
	            0, if you use a predefined ayanamsa

  Predefined ayanamsas:
  SE_SIDM_FAGAN_BRADLEY, SE_SIDM_LAHIRI, ... up to SE_NSIDM_PREDEF - 1.
  For the other predefined ayanamsas, please study the C Programmer's Manual.


=head2 $daya = swe_get_ayanamsa($tjd_et);

  Function returns the ayanamsa for a Julian day number.

  Input:  $tjd_et  Julian day number in Ephemeris Time

  Output: $daya    Ayanamsa in degrees


=head2 $daya = swe_get_ayanamsa_ut($tjd_ut);

  Function does the same as swe_get_ayanamsa( ), but input parameter
  $tjd_ut is Universal Time.


=head2 $ref = swe_get_ayanamsa_ex($tjd_et, epheflag);

  Function returns the ayanamsa for a Julian day number, depending on
  ephemeris chosen.

  Input:  $tjd_et  Julian day number in Ephemeris Time

  Output: $ref     hash reference, which contains:

          ->retval  return value, either ERR or ephemeris flag
          ->daya    Ayanamsa in degrees
	  ->serr    error message, on error only


=head2 $ref = swe_get_ayanamsa_ex_ut($tjd_ut, epheflag);

  Function does the same as swe_get_ayanamsa_ex(), but input parameter
  $tjd_ut is Universal Time.


=head2 $ayanam = swe_get_ayanamsa_name($isidmode);

  Function returns the name of the ayanamsa.


=head1 Crossings of Sun, Moon, helipcentric planets 


=head2 $ref = swe_solcross($x2cross, $jd_et, $iflag)

Function computes Sun's crossing over some longitude

=head3 Input:

	$x2cross  ecliptic longitude (or equatorial RA) to be crossed
	$jd_et    start date (ephemeris time)
	$iflag    Calculation specifications, for example
		SEFLG_HELCTR (crossing of Earth instead of Sun)
		SEFLG_TRUEPOS
		SEFLG_NONUT
		SEFLG_EQUATORIAL

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error
	-> retval	OK or ERR
	-> serr  Error string, on error only
	

=head2 $ref = swe_solcross_ut($x2cross, $jd_ut, $iflag)

Function computes Sun's crossing over some longitude

=head3 Input:

	$x2cross  ecliptic longitude (or equatorial RA) to be crossed
	$jd_ut    start date (Universal time)
	$iflag    Calculation specifications, for example
		SEFLG_HELCTR (crossing of Earth instead of Sun)
		SEFLG_TRUEPOS
		SEFLG_NONUT
		SEFLG_EQUATORIAL

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error
	-> retval	OK or ERR
	-> serr  Error string, on error only
	

=head2 $ref = swe_mooncross($x2cross, $jd_et, $iflag)

Function computes Moon's crossing over some longitude

=head3 Input:

	$x2cross  ecliptic longitude (or equatorial RA) to be crossed
	$jd_et    start date (ephemeris time)
	$iflag    Calculation specifications, for example
		SEFLG_HELCTR (crossing of Earth instead of Sun)
		SEFLG_TRUEPOS
		SEFLG_NONUT
		SEFLG_EQUATORIAL

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error
	-> retval	OK or ERR
	-> serr  Error string, on error only
	

=head2 $ref = swe_mooncross_ut($x2cross, $jd_ut, $iflag)

Function computes Moon'scrossing over some longitude

=head3 Input:

	$x2cross  ecliptic longitude (or equatorial RA) to be crossed
	$jd_ut    start date (Universal time)
	$iflag    Calculation specifications, for example
		SEFLG_HELCTR (crossing of Earth instead of Sun)
		SEFLG_TRUEPOS
		SEFLG_NONUT
		SEFLG_EQUATORIAL

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error
	-> retval	OK or ERR
	-> serr  Error string, on error only
	

=head2 $ref = swe_mooncross_node($jd_et, $iflag)

Function computes Moon's crossing its true node, i.e. through zero latitude

=head3 Input:

	$jd_et    start date (ephemeris time)
	$iflag    Calculation specifications, for example

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error
	-> xlon  longitude at crossing time
	-> xlat  latitude at crossing time (very near zero)
	-> retval	OK or ERR
	-> serr  Error string, on error only
	

=head2 $ref = swe_mooncross_node_ut($jd_et, $iflag)

Function computes Moon's crossing its true node, i.e. through zero latitude

=head3 Input:

	$jd_ut    start date (universal time)
	$iflag    Calculation specifications, for example

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error, Universal time
	-> xlon  longitude at crossing time
	-> xlat  latitude at crossing time (very near zero)
	-> retval	OK or ERR
	-> serr  Error string, on error only
	

=head2 $ref = swe_helio_cross($ipl, $x2cross, $jd_et, $iflag, $dir)

Function computes a planet's heliocentric  crossing over some longitude

=head3 Input:

	$ipl	  planet number
	$x2cross  ecliptic longitude (or equatorial RA) to be crossed
	$jd_et    start date (ephemeris time)
	$iflag    Calculation specifications, for example
		SEFLG_TRUEPOS
		SEFLG_NONUT
		SEFLG_EQUATORIAL
        $dir	direction of search
		>= 0	forward in time
		-1	backward in time

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error
	-> retval	OK or ERR
	-> serr  Error string, on error only
	

=head2 $ref = swe_helio_cross_ut($ipl, $x2cross, $jd_ut, $iflag, $dir)

Function computes a planet's heliocentric crossing over some longitude, in Universal time

=head3 Input:

	$ipl	  planet number
	$x2cross  ecliptic longitude (or equatorial RA) to be crossed
	$jd_ut    start date (Universal time)
	$iflag    Calculation specifications, for example
		SEFLG_TRUEPOS
		SEFLG_NONUT
		SEFLG_EQUATORIAL
        $dir	direction of search
		>= 0	forward in time
		-1	backward in time

=head3 Output: $ref     hash reference, which contains:

	-> jx    crossing time,if no error
	-> retval	OK or ERR
	-> serr  Error string, on error only
	


=head1 Positions of Fixed Stars

=head2 $ref = swe_fixstar($star, $tjd_et, $iflag);

=head2 $ref = swe_fixstar2($star, $tjd_et, $iflag);

  Function calculates the position of a fixed star.

  Input:  $star    Star name, e.g. "spica" or "alVir"
          $tjd_et  Julian day number, Ephemeris Time
          $iflag   Calculation specifications (see above)

  Output: $ref     hash reference, which contains:

          -> retval     ERR or $iflag; $iflag may have been corrected
          -> serr  Error string, on error only
          -> xx    hash reference. The content of this
	           array depends on the calculation specifications
		   in iflag.
          -> starname Corrected star name, e.g. like "Spica,alVir"

  Function swe_fixstar2() has better performance with great numbers
  of fixed star calculations.

=head2 $ref = swe_fixstar_ut($star, $tjd_ut, $iflag);

=head2 $ref = swe_fixstar2_ut($star, $tjd_ut, $iflag);

  Function does the same as swe_fixstar( ), but for a Universal Time
  Julian day number.

  Function swe_fixstar2_ut() has better performance with great numbers
  of fixed star calculations.


=head1 Name, Magnitude, Phase, Elongation, Disc Diameter, etc.


=head2 $name = swe_get_planet_name($ipl);

  Function returns the planet name.

  Input:  $ipl     Planet identification number

  Output: $name    Name of planet.


=head2 $ref = swe_pheno($tjd_et, $ipl, $iflag);

  Function calculates the position of a planet or asteroid.

  Input:  $tjd_et  Julian day number, Ephemeris Time
          $ipl     Planet identification number
          $iflag   Calculation specifications

  Output: $ref     hash reference, which contains:

          -> retval     ERR or $iflag; $iflag may have been corrected
          -> serr  Error string, on error only
	  -> attr  Array reference. Array contains the values 
	           of the following hash members.
          -> phase_angle Phase angle (Earth-Planet-Sun)
          -> phase Phase (illumined fraction of disc)
          -> elongation 
          -> disc_diameter
	  -> magnitude
	  -> hor_parallax   Horizontal parallax of the Moon.


=head2 $ref = swe_pheno_ut($tjd_ut, $ipl, $iflag);

  Function does the same as swe_pheno( ), but for a Universal Time
  Julian day number.


=head2 $ref = swe_fixstar_mag($star);
=head2 $ref = swe_fixstar2_mag($star);

  Function calculates the magnitude of a fixed star.

  Input:  $star    Star name, e.g. "spica" or "alVir"

  Output: $ref     hash reference, which contains:

          -> retval     ERR or OK
          -> serr  Error string, on error only
          -> dmag  Magnitude of fixed star
          -> starname Corrected star name, e.g. like "Spica,alVir"

  Function swe_fixstar2_mag() has better performance with great numbers
  of fixed star calculations.


=head1 Rising, Setting and Meridian Transits


=head2 $ref = swe_rise_trans($tjd_ut, $ipl, $star, $epheflag, $rsmi, $geopos, $atpress, $attemp);

  Function calculates the rising, setting, or meridian transit of 
  a celestial body.

  Input:  $tjd_ut  Julian day number, Universal Time
          $ipl     Planet identification number
          $star    Star name, if a star is calculated; otherwise ""
          $epheflag   Ephemeris flag, SEFLG_SWIEPH, SEFLG_JPLEPH, or
	           SEFLG_MOSEPH
          $rsmi    Calculation flag:
	           SE_CALC_RISE, SE_CALC_SET, SE_CALC_MTRANSIT,
		   SE_CALC_ITRANSIT.
		   | SE_BIT_DISC_CENTER   to calculate risings and settings
		                          for the disc center of the body
		   | SE_BIT_DISC_BOTTOM   to calculate risings and settings
		                          of lower limb of disc
		   | SE_BIT_NO_REFRACTION to neglect refraction
		   | SE_BIT_FIXED_DISC_SIZE (instead of apparent disc size)
		   | SE_BIT_CIVIL_TWILIGHT  for begin/end of twilight
		                            with $ipl = SE_SUN
		   | SE_BIT_NAUTIC_TWILIGHT dito
		   | SE_BIT_ASTRO_TWILIGHT  dito
		   | SE_BIT_HINDU_RISING    Hindu method for rising/setting
          $geopos  Pointer ot array of geogr. long., lat., height
	  $atpress Atmospheric pressure in hPa (mbar)
	  $attemp  Atmospheric temperature in degree C

  Output: $ref     hash reference, which contains:

          -> retval     ERR or OK
          -> serr  Error string, on error only
	  -> dret  Julian day number in Universal Time of rising, etc.
	  -> starname  Corrected star name


=head2 $ref = swe_rise_trans_true_hor($tjd_ut, $ipl, $star, $epheflag, $rsmi, $geopos, $atpress, $attemp, $horhgt);

  This function is similar to the function swe_rise_trans(), but
  the rising and setting can be calculated for a horizon which is 
  not flat. For this reason it has an additional parameter 
          $horhgt  height of the horizon in degrees at the point
	           where the body is expected to rise


=head1 Nodes and Apsides, orbital elements


=head2 $ref = swe_nod_aps($tjd_et, $ipl, $iflag, $method);
=head2 $ref = swe_nod_aps_ut($tjd_ut, $ipl, $iflag, $method);

  Function calculates the positions of the nodes and apsides of 
  planets.

  Input:  $tjd_et  Julian day number, Ephemeris Time
          ($tjd_ut  Julian day number, Universal Time)
          $ipl     Planet identification number
          $iflag   (same parameter as with swe_calc( ))
          $method  (see C Programmer's Manual)=

  Output: $ref     hash reference, which contains:

          -> retval     ERR or $iflag; $iflag may have been corrected
          -> serr  Error string, on error only
	  -> xnasc Array reference for position array of ascending node
	  -> xndsc Array reference for position array of descending node
	  -> xperi Array reference for position array of perihelion
	  -> xaphe Array reference for position array of aphelion


=head2 $ref = swe_get_orbital_elements($tjd_et, $ipl, $iflag);

  Function calculates osculating Kepler elements relative to the
  mean equinox J2000 and other orbital data.

  Input:  $tjd_et  Julian day number, Ephemeris Time
          $ipl     Planet identification number
          $iflag   (same parameter as with swe_calc( ), although
	           some values do not make sense)

  Output: $ref     hash reference, which contains:

          -> retval     ERR or $iflag; $iflag may have been corrected
          -> serr  Error string, on error only
          -> dret  Array reference for data array. The same data are also
	           provided as follows (same order):
          -> sema  semiaxis
	  -> ecce  eccentricity
	  -> incl  inclination
	  -> node  longitude of ascending node
	  -> parg  argument of perihelion
	  -> peri  longitude of perihelion
	  -> mean_anom    mean anomaly
	  -> true_anom    mean anomaly
	  -> ecce_anom    eccentric anomaly
	  -> sid_period   sidereal period in tropical years
	  -> daily_motion mean daily motion
	  -> trop_period  tropical period
	  -> synod_period synodic period
	  -> perihelion_time time of perihelion passage 
	  -> perihelion_distance 
	  -> aphelion_distance


=head2 $ref = swe_orbit_max_min_true_distance($tjd_et, $ipl, $iflag);

  Function calculates the maximum, minimum and true distance
  of a planet from the EMB or the Sun, based on the osculating
  ellipses of the moment.

  Input:  $tjd_et  Julian day number, Ephemeris Time
          $ipl     Planet identification number
          $iflag   (same parameter as with swe_calc( ), although
	           some values do not make sense)

  Output: $ref     hash reference, which contains:

          -> retval     ERR or $iflag; $iflag may have been corrected
          -> serr  Error string, on error only
          -> dmax  maximum distance
          -> dmin  minimum distance
          -> dtrue true distance at $tjd_et


=head1 Eclipses and Occultations by the Moon

=head2 $ref = swe_sol_eclipse_when_glob($tjd_ut, $iflag, $ifltype, $backw);

  Finds the next solar eclipse no matter where on earth.

  Input:  $tjd_ut  Julian day number, Universal Time
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $ifltype Eclipse type to be searched; 0 if any type of
	           eclipse is wanted
          $backw   Search backward in time

  Output: $ref     hash reference, which contains:

          -> retval     ERR or eclipse type
          -> serr  Error string, on error only
	  -> tret  Array reference for array, which contains the values fo the
	           following hash members:
	  -> ecl_maximum      time of maximum eclipse (UT)
	  -> ecl_local_noon   time when eclipse happens at local noon (UT)
	  -> ecl_begin
	  -> ecl_end
	  -> ecl_total_begin
	  -> ecl_total_end
	  -> ecl_central_begin
	  -> ecl_central_end

  The following bits define the eclipse type
  SE_ECL_CENTRAL, SE_ECL_NONCENTRAL, SE_ECL_TOTAL, SE_ECL_ANNULAR,
  SE_ECL_PARTIAL, SE_ECL_ANNULAR_TOTAL

=head2 $ref = swe_sol_eclipse_when_loc($tjd_ut, $iflag, $backw, $geopos);

Finds the next solar eclipse for a given place on earth.

  Input:  $tjd_ut  Julian day number, Universal Time
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $backw   Search backward in time
          $geopos  Array reference for array of geograph. long., lat., height

  Output: $ref     hash reference, which contains:

          -> retval     ERR or eclipse type
          -> serr  Error string, on error only
	  -> tret  Array reference for array (s. C Programmer's Manual)
	  -> attr  Array reference for array (s. C Programmer's Manual)
	  -> ecl_maximum       time of maximum eclipse (UT)
	  -> t1st_contact
	  -> t2nd_contact
	  -> t3rd_contact
	  -> t4th_contact
	  -> disc_ratio        size ratio of the two discs
	  -> fraction_diameter percentage of diameter occulted
	  -> fraction_disc     percentage of disc occulted
	  -> core_shadow_km    diameter of core shadow (km, negative
	                       with total, positive with annular ecl.)
	  -> sun_azimuth
	  -> sun_alt_true
	  -> sun_alt_app
	  -> separation_angle


=head2 $ref = swe_sol_eclipse_where($tjd_ut, $iflag);

Finds the place on earth where the eclipse is maximal at a given time. 

  Input:  $tjd_ut  Julian day number, Universal Time
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))

  Output: $ref     hash reference, which contains:

          -> retval            ERR or eclipse type
          -> serr              Error string, on error only
	  -> attr              Array reference for array (s. Programmer's Manual)
	  -> geopos            Array reference for array, geogr. position
	                       where eclipse is maximal
	  -> disc_ratio        size ratio of the two discs
	  -> fraction_diameter percentage of diameter occulted
	  -> fraction_disc     percentage of disc occulted
	  -> core_shadow_km    diameter of core shadow (km, negative
	                       with total, positive with annular ecl.)
	  -> sun_azimuth
	  -> sun_alt_true
	  -> separation_angle
	  -> geo_long          (from geopos)
	  -> geo_lat           (from geopos)


=head2 $ref = swe_sol_eclipse_how($tjd_ut, $iflag, $geopos);

Function calculates local character of an eclipse

  Input:  $tjd_ut  Julian day number, Universal Time
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $geopos  Array reference for array of geograph. long., lat., height

  Output: $ref     hash reference, which contains:

          -> retval            ERR or eclipse type
          -> serr              Error string, on error only
	  -> attr              Array reference for array (s. Programmer's Manual)
	  -> disc_ratio        size ratio of the two discs
	  -> fraction_diameter percentage of diameter occulted
	  -> fraction_disc     percentage of disc occulted
	  -> core_shadow_km    diameter of core shadow (km, negative
	                       with total, positive with annular ecl.)
	  -> sun_azimuth
	  -> sun_alt_true
	  -> separation_angle


=head2 $ref = swe_lun_eclipse_when($tjd_ut, $iflag, $ifltype, $backw);

  Finds the next lunar eclipse

  Input:  $tjd_ut  Julian day number, Universal Time
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $ifltype Eclipse type to be searched; 0 if any type of
	           eclipse is wanted
          $backw   Search backward in time

  Output: $ref     hash reference, which contains:

          -> retval     ERR or eclipse type
          -> serr  Error string, on error only
	  -> tret  Array reference for array, which contains the values fo the
	           following hash members:
	  -> ecl_maximum      time of maximum eclipse (UT)
	  -> ecl_partial_begin
	  -> ecl_partial_end
	  -> ecl_total_begin
	  -> ecl_total_end
	  -> ecl_penumbral_begin
	  -> ecl_penumbral_end

  There are the following eclipse types for lunar eclipses:
  SE_ECL_TOTAL, SE_ECL_PENUMBRAL, SE_ECL_PARTIAL


=head2 $ref = swe_lun_eclipse_when_loc($tjd_ut, $iflag, $backw, $geopos);

Finds the next lunar eclipse

  Input:  $tjd_ut  Julian day number, Universal Time
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $backw   Search backward in time
	  $geopos      pointer to array of geogr. long., lat., height

  Output: $ref     hash reference, which contains:

          -> retval     ERR or eclipse type
          -> serr  Error string, on error only
	  -> tret  Array reference for array, which contains the values fo the
	           following hash members:
	  -> ecl_maximum      time of maximum eclipse (UT)
	  -> ecl_partial_begin
	  -> ecl_partial_end
	  -> ecl_total_begin
	  -> ecl_total_end
	  -> ecl_penumbral_begin
	  -> ecl_penumbral_end
	  -> ecl_tmoonrise    time of moonrise during eclipse
	  -> ecl_tmoonset     time of moonset during eclipse
	  -> mag_umbral 
	  -> mag_penumbral 
	  -> moon_azimuth 
	  -> moon_alt_true
	  -> moon_alt_app
	  -> separation_angle

  There are the following eclipse types for lunar eclipses:
  SE_ECL_TOTAL, SE_ECL_PENUMBRAL, SE_ECL_PARTIAL


=head2 $ref = swe_lun_eclipse_how($tjd_ut, $iflag, $geopos);

Function calculates the local character of an eclipse.

  Input:  $tjd_ut  Julian day number, Universal Time
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $geopos  Array reference for array of geograph. long., lat., height

  Output: $ref     hash reference, which contains:

          -> retval            ERR or eclipse type
          -> serr              Error string, on error only
	  -> attr              Array reference for array (s. Programmer's Manual)   
	  -> mag_umbral        Umbral magnitude
	  -> mag_penumbral     Penumbral magnitude
	  -> moon_azimuth 
	  -> moon_alt_true
	  -> moon_alt_app
	  -> separation_angle


=head2 $ref = swe_lun_occult_when_glob($tjd_ut, $ipl, $star, $iflag, $ifltype, $backw);

  Finds the next occultation of a celestial body by the moon,
  no matter where on earth.

  Input:  $tjd_ut  Julian day number, Universal Time
	  $ipl     Planet occulted
	  $star    Star name, if a star occultation is searched
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $ifltype Eclipse type to be searched; 0 if any type of
	           eclipse is wanted
          $backw   Search backward in time

  Output: $ref     hash reference, which contains:

          -> retval     ERR or occultation type
          -> serr  Error string, on error only
          -> starname  Corrected star name
	  -> tret  Array reference for array, which contains the values fo the
	           following hash members:
	  -> occ_maximum      Time of maximum occultation (UT)
	  -> occ_local_noon   Occ. happens at local noon (UT)
	  -> occ_begin
	  -> occ_end
	  -> occ_total_begin
	  -> occ_total_end
	  -> occ_central_begin
	  -> occ_central_end

  There are the following eclipse types for lunar eclipses:
  SE_ECL_TOTAL, SE_ECL_PARTIAL, SE_ECL_CENTRAL, SE_ECL_NONCENTRAL


=head2 $ref = swe_lun_occult_when_loc($tjd_ut, $ipl, $star, $iflag, $backw, $geopos);

  Finds the next solar eclipse for a given place on earth.

  Input:  $tjd_ut  Julian day number, Universal Time
	  $ipl     Planet occulted
	  $star    Star name, if a star occultation is searched
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))
          $backw   Search backward in time
          $geopos  Array reference for array of geograph. long., lat., height

  Output: $ref     hash reference, which contains:

          -> retval            ERR or eclipse type
          -> serr              Error string, on error only
          -> starname          Corrected star name
	  -> tret  Array reference for array (s. C Programmer's Manual)
	  -> attr  Array reference for array (s. C Programmer's Manual)
	  -> ecl_maximum       time of maximum occultation (UT)
	  -> t1st_contact
	  -> t2nd_contact
	  -> t3rd_contact
	  -> t4th_contact
	  -> disc_ratio        size ratio of the two discs
	  -> fraction_diameter percentage of diameter occulted
	  -> fraction_disc     percentage of disc occulted
	  -> core_shadow_km    diameter of core shadow (km, negative
	                       with total, positive with annular ecl.)
	  -> body_azimuth
	  -> body_alt_true
	  -> separation_angle


=head2 $ref = swe_lun_occult_where($tjd_ut, $ipl, $star, $iflag);

  Finds the place on earth where the occultation is maximal at a given
  time. 

  Input:  $tjd_ut  Julian day number, Universal Time
	  $ipl     Planet occulted
	  $star    Star name, if a star occultation is searched
          $iflag   (specify ephemeris to be used, cf. swe_calc( ))

  Output: $ref     hash reference, which contains:

          -> retval            ERR or eclipse type
          -> serr              Error string, on error only
          -> starname          Corrected star name
	  -> attr              Array reference for array (s. Programmer's Manual)
	  -> geopos            Array reference for array, geogr. position
	                       where eclipse is maximal
	  -> disc_ratio        size ratio of the two discs
	  -> fraction_diameter percentage of diameter occulted
	  -> fraction_disc     percentage of disc occulted
	  -> core_shadow_km    diameter of core shadow (km, negative
	                       with total, positive with annular ecl.)
	  -> body_azimuth
	  -> body_alt_true
	  -> separation_angle
	  -> geo_long          (from geopos)
	  -> geo_lat           (from geopos)


=head1 Coordinate Transformations


=head2 @cout = swe_cotrans(\@cin, $eps);

  Function transforms polar coordinates from equator to ecliptic or 
  from ecliptic to equator.

  Input:  \@cin    Polar coordinates of point to be transformed;
		   reference to an array of 3 decimals. 
                   (e.g. longitude, latitude, distance)
	  $eps     Ecliptic obliquity. 
		   Must be positive for transformation equator->ecliptic
		   Must be negative for transformation ecliptic->equator

  Output: @cout    Output coordinates; an array of 3 decimals.

=head2 @cout = swe_cotrans_sp(\@cin, $eps);
 
  Function does the same as swe_cotrans(), but in addition, it also 
  transforms the speed of a body to another coordinate system.  
  The input and output arrays have 6 decimals, 3 for the position 
  and 3 for the speed.  


=head2 $ref = swe_azalt($tjd_ut, $calcflag, $geopos, $atpress, $attemp, $xin);

  Function calculates the azimuth and altitude from ecliptical or 
  equatorial coordinates.

  Input:  $tjd_ut   Julian day number, UT
	  $calcflag either SE_ECL2HOR or SE_EQU2HOR
	  $geopos   Array reference for array of geograph. long., lat., height
	  $atpress  Atmospheric pressure in hPa (mbar)
	  $attemp   Atmospheric temperature in degree C
	  $xin      Array reference for array, position of body, either in 
	            equatorial or ecliptical polar coordinates, 
		    depending on $calcflag

  Output: @aret     array of (azimuth, true altitude, apparent altitude)


=head2 $ref = swe_azalt_rev($tjd_ut, $calcflag, $geopos, $atpress, $attemp, $xin);

  Function transforms azimuth and altitude to either ecliptical or 
  equatorial coordinates.

  Input:  $tjd_ut   Julian day number, UT
	  $calcflag either SE_HOR2ECL or SE_HOR2EQU
	  $geopos   Array reference for array of geograph. long., lat., height
	  $xin      Array reference for array, azimuth and true altitude

  Output: @aret     either ecliptical or equatorial coordinates
  

=head1 Astrological Houses


=head2 $ref = swe_houses($tjd_ut, $geolat, $geolon, $hsys);
  
  Function calculates the astrological houses and related stuff.

  Input:  $tjd_ut  Julian day number in UT
          $geolat  Geographical latitude
          $geolon  Geographical longitude
          $hsys    House system, a 1-char string; defaults to Placidus
	           (For more information, read the Swiss Ephemeris
		   Programmer's Manual.)

  Output: $ref     hash reference, which contains:

          ->cusps  Array reference for an array: the twelve houses (cusps[1..12]).
          ->ascmc  Array reference for an array: See the Programmer's Manual.
	  ->asc    Ascendant
	  ->mc     Midheaven (Medium Coeli)
	  ->armc   Right ascension of the midheaven
	  ->vertex Vertex
	  ->equasc "equatorial ascendant"
	  ->coasc1 "co-ascendant 1" (M. Munkasey)
	  ->coasc2 "co-ascendant 2" (M. Munkasey)
	  ->polasc "polar ascendant" (M. Munkasey)


=head2 $ref = swe_houses_ex($tjd_ut, $iflag, $geolat, $geolon, $hsys);
  
  Function calculates the astrological houses and related stuff.
  The only difference from swe_houses( ) is that it has an
  additional input parameter $iflag, which allows for the calculation
  of houses for sidereal zodiacs. Set $iflag |= SEFLG_SIDEREAL.

=head2 $ref = swe_houses_ex2($tjd_ut, $iflag, $geolat, $geolon, $hsys);
  
  Like swe_houses_ex(), this function calculates the astrological houses and related stuff.
  The difference from swe_houses_ex( ) is that it provides the following

  additional output:
          ->retval       0 if OK and -1 if error
          ->serr         error message or warning, by default undefined
          ->cusps_speed  Array reference for an array: speeds of twelve house cusps
          ->ascmc_speed  Array reference for an array: See the Programmer's Manual.


=head2 $ref = swe_houses_armc($tjd_ut, $geolat, $geolon, $hsys);

  Function calculates the astrological houses and related stuff, if 
  a date is not given, but a latitude and the right ascension of the
  midheaven.

  Input:  $armc    Right ascension of the Midheaven
          $geolat  Geographical latitude
          $eps     Obliquity of true ecliptic of date
          $hsys    House system, a 1-char string; cf. swe_houses( )

  Output: same as with swe_houses( )


=head2 $ref = swe_houses_armc_ex2($tjd_ut, $geolat, $geolon, $hsys);

  Function does the same as swe_houses_armc_ex(), however 

  provides the following additional output:

          ->retval       0 if OK and -1 if error
          ->serr         error message or warning, by default undefined
          ->cusps_speed  Array reference for an array: speeds of twelve house cusps
          ->ascmc_speed  Array reference for an array: See the Programmer's Manual.


=head2 $ref = swe_house_pos($armc, $geolat, $eps, $hsys, $ecl_lon, $ecl_lat);

  Function calculates the astrological house position of a planet or 
  other celestial point. 

  Input:  $armc    Right ascension of the Midheaven
          $geolat  Geographical latitude
          $eps     Obliquity of true ecliptic of date
          $hsys    House system, a 1-char string; cf. swe_houses( )
          $ecl_lon ecliptic longitude of body
          $ecl_lat ecliptic latitude of body

  Output: $ref     hash reference, which contains:

          ->ihno   house number, integer
	  ->dhpos  house position, decimal between 1.0 and 12.9999
	  ->dhpos_deg  house position, degrees, between 0° and 359.9999°
	  ->serr   error string, on error only


=head2 $hnam = swe_house_name($hsys);

  Function returns the name of the house method.
  Input:  $hsys    House system, a 1-char string; cf. swe_houses( )


=head2 $ref = swe_gauquelin_sector($tjd_ut, $ipl, $star, $iflag, $imeth, $geopos, $atpress, $attemp);

  Function calculates the Gauquelin sector position of a planet or other
  object.

  Input:  $tjd_ut   Julian day number, UT
          $ipl      planet number 
	  $star     Star name (string), if star is being calculated
	  $iflag    Ephemeris flag
	  $imeth    Method flag
	       0    use Placidus house position
	       1    use Placidus house posiition (with planetary lat = 0)
	       2    use rise and set of body's disc center
	       3    use rise and set of body's disc center with refraction
	  $geopos   Array reference for array of geograph. long., lat., height
	  $atpress  Atmospheric pressure in hPa (mbar)
	  $attemp   Atmospheric temperature in degree C

  Output: $ref      hash reference, which contains:

          ->retval  OK or ERR
	  ->serr    Error string, on error only
	  ->dsector Gauquelin sector position of object
	  ->starname Star name, corrected


=head1 Refraction


=head2 $outalt = swe_refrac($inalt, $atpress, $attemp, $calcflag);

Function calculates true altitude from apparent altitude or
apparent altitude from true altitude.

=head3 Input: 

	$inalt    true or apparent altitude of a planet, depending on $calcflag
	$atpress  Atmospheric pressure in hPa (mbar)
	$attemp   Atmospheric temperature in degree C
	$calcflag either SE_CALC_APP_TO_TRUE or SE_CALC_TRUE_TO_APP

=head3 Output: $outalt   either apparent or true altitude of the planet, depending on $calcflag

  For more detailed information, read the C Programmer's Manual.


=head2 $ref = swe_refrac_extended($inalt, $geoalt, $atpress, $attemp, $lapserate, $calcflag);

Function calculates true altitude from apparent altitude or
apparent altitude from true altitude.
It does the same as swe_refrac(), but is more skilled. 
(see C Programmer's Manual)

=head3 Input: 

	$inalt    true or apparent altitude of a planet, depending on $calcflag
	$geoalt   altitude of observer above sea level in meters
	$atpress  Atmospheric pressure in hPa (mbar)
	$attemp   Atmospheric temperature in degree C
	$lapserate (dT/dh) [°K/m]
	$calcflag either SE_CALC_APP_TO_TRUE or SE_CALC_TRUE_TO_APP

=head3 Output: $ref      hash reference, which contains:

	->retval  OK or ERR
	->serr    Error string, on error only
	->dret    Array reference for an array which contains the values of the following hash members:
	->alt_true 
	->alt_apparent 
	->refraction
	->dip     Dip of the horizon 

  For more detailed information, read the C Programmer's Manual.


=head2 swe_set_lapse_rate($lapse_rate);

Function sets the atmospheric lapse rate dT/dh in K/m used for refraction
(default 0.0065).


=head1 Heliacal Phenomena
  

=head2 $ref = swe_heliacal_ut($tjd_start, $dgeo, $datm, $dobs, $objname, $type_event, $iflag)

Function calls mornig first, morning last, evening first, or 
evening last of a planet or fixed star.

=head3 Input: 
	
	$tjd_start    start date for search
	$dgeo         array pointer (geogr. longitude, latitude, height)
	$datm         array pointer (atm. pressure, temperature, 
		      relative humidity, visibility/extinction coeffictient)
	$dobs         array pointer (observer age, Snellen ratio, 
		      is_binocular, telescope magnification, telescope
		      diameter, telescope transmission)
	$objname      string: object name
	$type_event   SE_HELIACAL_RISING (1)
		      SE_HELIACAL_SETTING (2)
		      SE_EVENING_FIRST (3)
		      SE_MORNING_LAST (4)
	$iflag        ephemeris flag, can be combined with the 
		      following flags:
		      SE_HELFLAG_LONG_SEARCH     search until found
		      SE_HELFLAG_HIGH_PRECISION  slower but preciser
		      SE_HELFLAG_NO_DETAILS      very fast, no details
		      SE_HELFLAG_OPTICAL_PARAMS  binocular/telescope
		      (for more info, please read the Swiss Ephemeris
		      Programmer's Manual swephprg.doc)

=head3 Output: $ref      hash reference, which contains:

	->retval      OK or ERR
	->serr        error or warning message
	->tstart      start of visibility (jd)
	->topt        optimum visibility (jd)
	->tend        end of visibility (jd)
	->dret        array of doubles, contains tstart, topt, tend.


=head2 $ref = swe_vis_limit_mag($tjd_start, $dgeo, $datm, $dobs, $objname, $iflag)

Function calculates magnitude limit for observation of a body under
the specified conditions.

=head3 Input:  same as with swe_heliacal_ut(), but type_event is missing.

=head3 Output: $ref        hash reference, which contains:

          ->retval    can have the following values:
                      -2        Object is below the horizon
                      -1 (ERR)  Error
                       0 (OK)   Ok, photopic vision
                       &1       Ok, scotopic vision
                       &2       Ok, near limit photopic/scotopic vision
	  ->serr      Error or warning message
          ->dvislim   magnitude required for visibility
          ->daltobj   altitude of object above horizon
          ->daziobj   azimuth of object
          ->daltsun   altitude of sun above horizon
          ->dazisun   azimuth of moon
          ->daltmoo   altitude of sun above horizon
          ->dazimoo   azimuth of moon
	  ->dret      Array pointer, containing:
	              - magnitude limit
		      - altitudes and azimuts of object, Sun, and Moon.
  

=head2 $ref = swe_heliacal_pheno_ut($tjd_ut, $dgeo, $datm, $dobs, $objname, $type_event, $iflag)

Function provides data that are relevant for the calculation of heliacal
risings and settings, mostly used for test purposes.

=head3 Input:  as with swe_heliacal_ut(); $tjd_ut is the time of the heliacal event as calculated by swe_heliacal_ut().

=head3 Output: $ref        hash reference, which contains:

  ->retval    OK (0) or ERR (-1)
  ->serr      error string, on error only
  ->dret      array reference with 31 values; see the C Programmer's Manual,
              swe_heliacal_pheno_ut(), for their meaning
              (0 topocentric altitude of object, 1 apparent altitude, ...)

=head2 $ref = swe_heliacal_angle($tjd_ut, $dgeo, $datm, $dobs, $iflag, $mag, $azi_obj, $azi_sun, $azi_moon, $alt_moon)

Function calculates the heliacal angle (minimum of the topocentric arcus
visionis over the altitude of the object) for an object of magnitude $mag.
$dgeo, $datm and $dobs are as with swe_heliacal_ut().

=head3 Output: $ref        hash reference, which contains:

  ->retval    OK (0) or ERR (-1)
  ->serr      error string, on error only
  ->dret      array reference with 3 values: [0] altitude of the object,
              [1] topocentric arcus visionis, [2] [0] - [1]

=head2 $ref = swe_topo_arcus_visionis($tjd_ut, $dgeo, $datm, $dobs, $iflag, $mag, $azi_obj, $alt_obj, $azi_sun, $azi_moon, $alt_moon)

Function calculates the topocentric arcus visionis for an object of
magnitude $mag at altitude $alt_obj.
$dgeo, $datm and $dobs are as with swe_heliacal_ut().

=head3 Output: $ref        hash reference, which contains:

  ->retval    OK (0) or ERR (-1)
  ->serr      error string, on error only
  ->dret      topocentric arcus visionis in degrees


=head1 Astronomical Models

=head2 swe_set_astro_models($samod, $iflag);

Function sets the astronomical models (Delta T, precession, nutation,
frame bias, sidereal time) with a string of model numbers, as with the
option -amod of swetest, e.g. "0,0,0,0,0,0,0,0" for the defaults.
See the constants SE_MODEL_* and SEMOD_* and the C Programmer's Manual.

=head2 $sdet = swe_get_astro_models($samod, $iflag);

Function returns a description of the astronomical models in use.
If $samod is defined, the models are set first with it, as with
swe_set_astro_models(); a '+' in $samod adds the list of all available
models. Use undef to describe the current models without changing them.

=head2 swe_set_interpolate_nut($do_interpolate);

With $do_interpolate = 1, nutation is interpolated (faster); with 0 it
is computed for every date (default).


=head1 Normalisation to 360° and Angles between Points on a Circle


=head2 $ddeg = swe_degnorm($ddeg);

Function normalises a value, which is <0° or >360° to a value between
0° and 360°.

=head2 $drad = swe_radnorm($drad);

Function normalises a value, which is <0 or >2PI to a value between
0 and 2PI.

=head2 $ddeg = swe_difdegn($ddeg1, $ddeg2);

Function returns the swe_degnorm($deg1 - ddeg2).

=head2 $ddeg = swe_difdegn($ddeg1, $ddeg2);

Function returns the swe_degnorm($deg1 - ddeg2).

=head2 $ddeg = swe_difdeg2n($ddeg1, $ddeg2);

Function returns the angle distance of $ddeg1 from $ddeg 2 as
a value between -180° and +180°.

=head2 $drad = swe_difrad2n($drad1, $drad2);

Function returns the angle distance of $drad1 from $drad 2 as a value between -PI and +PI.

=head2 $ddeg = swe_deg_midp($ddeg1, $ddeg2);

Function returns the midpoint between the two positions.

=head2 $drad = swe_rad_midp($drad1, $drad2);

Function returns the midpoint between the two positions, in radians.

=head2 $l = swe_d2l($x);

Function converts a double to an integer with rounding.

=head2 Functions with centiseconds

A centisecond is 1/100 arcsec; the values are 32-bit integers. These
functions are no longer used in the Swiss Ephemeris, but still available.

  $cs = swe_csnorm($cs);              normalize to 0 .. 360 degrees
  $cs = swe_difcsn($cs1, $cs2);       distance $cs1 - $cs2, normalized to 0 .. 360 degrees
  $cs = swe_difcs2n($cs1, $cs2);      distance $cs1 - $cs2, normalized to -180 .. 180 degrees
  $cs = swe_csroundsec($cs);          round to seconds, but at 29d59'59" always down
  $s  = swe_cs2timestr($cs, $sep, $suppress_zero);  time string, e.g. "12:32:03";
                                      $sep separator character, $suppress_zero 1: omit zero seconds
  $s  = swe_cs2lonlatstr($cs, $pchar, $mchar);  longitude or latitude string, e.g. "8E30"
  $s  = swe_cs2degstr($cs);           degrees string


=head2 $ref = swe_split_deg($ddeg, $splitflag);

Functions splits a double degree value into fields, controlled by $splitflag bit settings:

=head3 Input:
  
  $ddeg 	value to be split
  $splitflag 	with these bit settings
  SE_SPLIT_DEG_ROUND_SEC  1;
  SE_SPLIT_DEG_ROUND_MIN => 2;
  SE_SPLIT_DEG_ROUND_DEG => 4;
  SE_SPLIT_DEG_ZODIACAL  => 8;
  SE_SPLIT_DEG_KEEP_SIGN =>16;   # don't round to next sign,
                                 # e.g. 29.9999999 will be rounded
                                 # to 29°59'59" (or 29°59' or 29°)
  SE_SPLIT_DEG_KEEP_DEG => 32    # don't round to the next degree,
  				 # e.g. 13.9999999 will be rounded 
				 # to 13°59'59" (or 13°59' or 13°)
  SE_SPLIT_DEG_NAKSHATRA => 1024

=head3 Output $ref	hash reference with these fields

  ->ideg	degrees
  ->imin	minutes
  ->isec	seconds, integer part
  ->dsecfr	fractional part of seconds (if not rounded)
  ->isgn	sign or Nakshatra number
  

=head1 SEE ALSO

=over 4

=item *

Swiss Ephemeris homepage: https://www.astro.com/swisseph

=item *

Swiss Ephemeris Mailing list: swisseph@groups.io

=item *

Description of Rüdiger Plantiko's Perl wrapper for the Swiss Ephemeris 
(in german language): http://www.astrotexte.ch/sources/swe_perl.html

=item *

Perl XS documentation: perlxs, perlxstuts, perlguts, perlapi 

=back

=head1 AUTHORS

Dieter Koch and Alois Treindl, Astrodienst, Zürich, Switzerland 

=head1 COPYRIGHT AND LICENSE

=head2 License conditions

Copyright of this Perl Port (C) 2021 by Astrodienst AG, Switzerland.
All rights reserved.

This file is part of Swiss Ephemeris.

Swiss Ephemeris is distributed with NO WARRANTY OF ANY KIND.  No author
or distributor accepts any responsibility for the consequences of using it,
or for whether it serves any particular purpose or works at all, unless he
or she says so in writing.  

Swiss Ephemeris is made available by its authors under a dual licensing
system. The software developer, who uses any part of Swiss Ephemeris
in his or her software, must choose between one of the two license models,
which are
a) GNU Affero General Public License (AGPL)
b) Swiss Ephemeris Professional License

The choice must be made before the software developer distributes software
containing parts of Swiss Ephemeris to others, and before any public
service using the developed software is activated.

If the developer choses the AGPL software license, he or she must fulfill
the conditions of that license, which includes the obligation to place his
or her whole software project under the AGPL or a compatible license.
See https://www.gnu.org/licenses/agpl-3.0.html

If the developer choses the Swiss Ephemeris Professional license,
he must follow the instructions as found in http://www.astro.com/swisseph/ 
and purchase the Swiss Ephemeris Professional Edition from Astrodienst
and sign the corresponding license contract.

The License grants you the right to use, copy, modify and redistribute
Swiss Ephemeris, but only under certain conditions described in the License.
Among other things, the License requires that the copyright notices and
this notice be preserved on all copies.

Authors of the Swiss Ephemeris: Dieter Koch and Alois Treindl

The authors of Swiss Ephemeris have no control or influence over any of
the derived works, i.e. over software or services created by other
programmers which use Swiss Ephemeris functions.

The names of the authors or of the copyright holder (Astrodienst) must not
be used for promoting any software, product or service which uses or contains
the Swiss Ephemeris. This copyright notice is the ONLY place where the
names of the authors can legally appear, except in cases where they have
given special permission in writing.

The trademarks 'Swiss Ephemeris' and 'Swiss Ephemeris inside' may be used
for promoting such software, products or services.

=cut

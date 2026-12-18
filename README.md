# SwissEph Perl module

version 3.02.00_01, for Swiss Ephemeris 3.02.00

The module gives access to all functions and constants of the Swiss Ephemeris
C library that are exported in swephexp.h. Its version number is the same as
the version of the Swiss Ephemeris for which it was made; a suffix _01, _02 ...
marks a release of the module alone (fixes or documentation), for the same
Swiss Ephemeris version.

## Introduction

The README is used to introduce the module and provide instructions on
how to install the module, any machine dependencies it may have (for
example C compilers and installed libraries) and any other information
that should be provided before the module is installed.

## Documentation

The documentation is on https://www.astro.com/swisseph/bindings/perl/ (latest
release). It starts with a complete chart example (planets and houses), then the
built-in asteroids, and then all other functions.

The same documentation is contained in file lib/SwissEph.pm in Perl's pod format.

It can be accessed with: 

perldoc lib/SwissEph.pm

or, once the module is installed,  with

perldoc SwissEph

## Testing from command line

A Perl function can be easily tested from the command line. This makes it very easy to test Swiss Ephemeris functions.

Example: compute Sun position on a given date 7 August 2021, at 14h UT.

```
perl -e 'use SwissEph qw(:all); use Data::Dumper qw( Dumper ); swe_set_ephe_path("");
         $jd = swe_julday(2021, 8, 7, 14.0, SE_GREG_CAL); $r = swe_calc($jd,SE_SUN,SEFLG_SPEED);
	 print Dumper($jd,$r);'
$VAR1 = '2459434.08333333';
$VAR2 = {
  'retval' => 256,
  'xx' =>
  [
    '135.282856028561',
    '0.000158175736835243',
    '1.0141139491438',
    '0.958716911785778',
    '1.76066527635677e-05',
    '-0.000151344472133762'
  ]
};

```

Swiss Ephemeris 3 contains a built-in ephemeris for 1200 CE - 2400 CE, so this example
works without any ephemeris files. For other dates, the files sepl*.se3 are needed
(https://github.com/aloistr/swisseph3/tree/main/ephe); tell the module where they are
with swe_set_ephe_path().

Since Swiss Ephemeris 3.02.00 the fixed stars (sefstars.txt) and the fictitious
bodies (seorbel.txt) are also built into the library, so swe_fixstar2() and e.g.
Planet_9 work without these files. A copy in the ephemeris path is needed only to
change or add data; it has priority over the built-in data
(https://github.com/aloistr/swisseph3/tree/main/ephe/optional).


## Installation

### Download

Clone the repository, or download the source of a release as a tarball,
which GitHub generates from the release tag, e.g. for version 3.02.00_01:

https://github.com/aloistr/perl-sweph/archive/refs/tags/v3.02.00_01.tar.gz

It unpacks into the directory perl-sweph-3.02.00_01. All releases:
https://github.com/aloistr/perl-sweph/releases

### On Linux, with dynamical library libswe.so

The default installation expects a dynamical library libswe.so to be installed,
which has to be of the Swiss Ephemeris release of the Perl module (3.02.00).

Download the source code of Swiss Ephemeris 3 from its Github repo
https://github.com/aloistr/swisseph3

In its main directory, run
  make libswe
to build the shared library libswe.so.3.02.00 (its soname is libswe.so.1).
Copy this file to /usr/local/lib64/swe and create the symbolic link
libswe.so -> libswe.so.3.02.00 there, which the linker needs for -lswe.
Makefile.PL searches -lswe in /usr/local/lib64/swe and /usr/local/lib64.

Usually, this will also require that you create a file (as root)
  /etc/ld.so.conf.d/swisseph.conf
with the content line
  /usr/local/lib64/swe

Now run ldconfig(8) (as root) in order to generate the
symbolic links required.

Now you can install the Perl module for the Swiss Ephemeris.
Type the following:
```
perl Makefile.PL
make
make test
make install	(requires root)
```

### On Linux, with statically linked Swiss Ephemeris libary

There exists the option to link statically with the library libswe.a wich you
build on your system. Proceed as above regarding downloading and compiling Swiss Ephemeris source code.

Instead of 'make libswe' say 'make libswe.a'

Now you need to know the full path to the built library libswe.a, for example /home/myself/sweph/src/libswe.a

Run Makefile.PL with these arguments:

```
perl Makefile.PL LIBS='' MYEXTLIB='/home/myself/sweph/src/libswe.a'
make
make test
make install	(requires root)
```


### On Windows:

Before installing this module, you have to install the following things
on your computer:

- the Swiss Ephemeris DLL swedll64.dll (64 bit) or swedll32.dll (32 bit) with its
  import library swedll64.lib or swedll32.lib, from
  https://github.com/aloistr/swisseph3/tree/main/windows

- Visual C++ Express Edition, which can be downloaded for free from the
  http://www.microsoft.com/express/download/.

After that you can install the Perl module. In the current directory 
(where you read this README file), open the file Makefile.PL and
fix the LIBS parameter. It must contain the directory to the Swiss Ephemeris
DLL. After that run:

```
perl Makefile.PL
nmake
nmake test
nmake install
```


## COPYRIGHT AND LICENCE

Copyright (C) 2021 Astrodienst, Zurich, Switzerland.

The Perl module SwissEphe is work derived from the original release of the Astrodienst Swiss Ephemeris library.
To use it, the licensing conditions imposed by Astrodienst for Swiss Ephemeris must
be fulfilled. A copy of the license file is found in https://www.astro.com/ftp/swisseph/LICENSE.

Please note: since Swiss Ephemeris release 2.10.01 the GPL license has been
replaced with the AGPL license, as one of the options in Astrodienst's dual licensing model.

## History

The SwissEph perl module is based on earlier work up to 2008 by Rüdiger Plantiko.

Dieter Koch at Astrodienst took over in 2008 and maintained the module for Astrodienst's internal use,
until 2020. From 2009 on it was available for download from the Astrodienst FTP server.

In July 2021, the module was migrated to Github by Alois Treindl, and it is now maintained on GitHub.


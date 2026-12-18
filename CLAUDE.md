# Project perl-sweph

Perl XS binding (module `SwissEph`) for the Swiss Ephemeris C library.

- GitHub: https://github.com/aloistr/perl-sweph (remote `origin`, branch `master`)
- Local repo: /home/astro/perl-sweph
- Start Claude here with: `cl /home/astro/perl-sweph` (tmux session "perl-sweph")

## Files (tracked in git)

- `SwissEph.xs` - XS glue to the C library
- `lib/SwissEph.pm` - Perl module, `$VERSION` (line 63) and the POD documentation
- `t/SwissEph.t`, `t/fixstar.t` - tests (`t/SwissEph.pm` is a symlink to `../lib/SwissEph.pm`)
- `docs/perl-sweph.htm` - generated with `pod2html lib/SwissEph.pm > docs/perl-sweph.htm`
  (`docs/index.html` is a symlink to it)
- `swephexp.h`, `sweodef.h` - copies of the Swiss Ephemeris headers; `ppport.h`
- `Makefile.PL`, `MANIFEST`, `Changes`, `README.md`, `LICENSE`
- No tarball in the repo (removed 2026-12-13): GitHub generates it from the release tag,
  https://github.com/aloistr/perl-sweph/archive/refs/tags/vX.YY.ZZ.tar.gz. For a new version:
  tag vX.YY.ZZ, push the tag, `gh release create`, update the link in README.md.
  `make dist` still works locally (perl_sweph.tar.gz is in .gitignore).

Untracked, in .gitignore: build products (Makefile, SwissEph.c/.o/.bs, blib/, MYMETA.*),
`sweph/ephe/` (test ephemeris files), `mk_so_wwx` (copies installed module to wwx and wwu),
`fix_selinux` (old, paths from perl 5.8.8).

## Build and test

Default build links dynamically against libswe.so:

    perl Makefile.PL
    make
    make test

Static link against libswe.a (comment in Makefile.PL):

    perl Makefile.PL LIBS='' MYEXTLIB='/home/swehome/libswe.a'

Makefile.PL searches -lswe in /usr/local/lib64/swe and /usr/local/lib64. On as80 only
/usr/local/lib64 exists: libswe.so and libswe.so.1 -> libswe.so.3.02.00 (2026-12-17).

## Swiss Ephemeris source

The C library source is /home/swe3home (GitHub aloistr/swisseph3); headers
swephexp.h and sweodef.h are copied from there. Documentation:
/home/swe3home/doc/swephprg3.md (release notes chapter 29).

## Constants

The `use constant` block in lib/SwissEph.pm is generated from swephexp.h (all SE*
defines, plus TJD_INVALID and NSE_MODELS) and checked against the values printed
by a C program compiled with the header. After a header update, regenerate it and
re-check; keep the compatibility aliases at the end of the block.

## Documentation on astro.com

Documentation (brief of se3work, decisions of Alois 18-dec-2026,
/home/se3work/doc/binding_docs_brief.md):
API documentation on https://www.astro.com/swisseph/bindings/perl/,
latest release only. tools/build-docs.sh (part of the release) builds it
from the POD of lib/SwissEph.pm: one page index.htm (pod2html) with the
standard bar. At each release, after the tag is on GitHub:
1. with the tree exactly at the tag (never local changes):
   tools/build-docs.sh /wwd/swisseph/bindings/perl ; check at
   https://wwi.astro.ch/swisseph/bindings/perl/ and with
   perl /home/se3work/doc/bindings/check_backlinks.pl /wwd/swisseph/bindings perl ;
   Alois checks;
2. on Alois's go: cd /wwd/swisseph/bindings;
   rsync -av --delete perl wwx:/wwd/swisseph/bindings
3. send se3work the line for the index page (language, package,
   versions, date, links); se3work publishes the index.
Rules: top address shows a page (index.htm); language visible on every
page; link back to the overview /swisseph/bindings/ on every page; at
most about 15 MB; content order chart - built-in asteroids - rest
(eclipses, stars, visibility, heliacal, heliocentric last); README
links to the astro.com address. The two examples in the POD are run by
t/chart.t: after a change of the examples, update their output in the POD.
docs/perl-sweph.htm (GitHub Pages, https://aloistr.github.io/perl-sweph/)
is regenerated with plain pod2html, without the bar.
Version of a release of the module alone: 3.02.00_01 (Alois 18-dec-2026).

## Line endings

lib/SwissEph.pm has CRLF line endings (also in git); keep them. All other files LF.

## State 2026-12-18 19:55

- Module 3.02.00_01 (SE 3.02.00, release of the module alone), commit 225dc53, tag and
  release v3.02.00_01: POD restructured for astro.com, tools/build-docs.sh, t/chart.t,
  fix of the hash keys of swe_utc_time_zone() (iyear_ou ...) and dtrue (dtru). 372 tests.
- Built from the tag into /wwd/swisseph/bindings/perl (97K, 3 files; check_backlinks:
  0 pages without the bar); preview https://wwi.astro.ch/swisseph/bindings/perl/ .
  rsync to wwx done 2026-12-18 20:11 (by Claude on Alois's request); www.astro.com/swisseph/
  bindings/perl/ answers 200, same md5 as as80. Index line sent to se3work (session
  "swisseph"); se3work rebuilds and publishes the overview page.
- 3.02.00_01 NOT installed on as80, wwx, wwu (they run 3.02.00; the key fix concerns
  swe_utc_time_zone() and swe_orbit_max_min_true_distance(), not used in-house: grep of
  /www/atl, /home/astro, /home/se3work).

## State 2026-12-17 16:50

- Module 3.02.00 for SE 3.02.00, commit 2fe0846, tag and release v3.02.00. Headers
  changed only in formatting (328 defines compared: identical). XS fix:
  swe_get_ayanamsa_name() returned via strcpy() of NULL and crashed for unknown modes;
  now undef. Tests 363 pass (heliacal topt 8.7 s later; built-in sefstars.txt and
  seorbel.txt checked with an empty ephe dir: Aldebaran, Planet_9 = SE_FICT_OFFSET+20).
- Installed 2026-12-17 on as80 (make install), wwx and wwu (scp *.new, mv), with .so,
  .pm and man page; util.pm touched on as80 (+ six vhosts), wwx (16:43:59), wwu (16:45:24).
- libswe.so.1 -> 3.02.00 on as80 and wwx (switched 2026-12-17 13:08, not by this project)
  and wwu (copied from as80 and switched 16:45 by this project; 3.00.01, 3.01.00 kept).
- No mail to swisseph@groups.io for 3.02.00 (Alois: nobody else uses perl-sweph).

## State 2026-12-13 14:10

- Module 3.01.00 for SE 3.01.00 (header only: constants and swe_X unchanged, swe_ctx_X
  not wrapped), commit bebf24a, tag and release v3.01.00. Installed on as80, wwx, wwu;
  util.pm touched on all three and in the six vhosts of as80.
- Old module backups (2.10.03, 3.00.01) deleted 2026-12-13 (aside/ on as80,
  ~/aside_swisseph/ on wwx and wwu; the trash was emptied afterwards); going back means
  rebuilding from the git tags.
- libswe.so.1: 3.01.00 on as80, wwx and wwu (wwu switched 13:16, older libs kept).
- Main use of the module is in-house; very few external users (Alois 2026-12-13).
- Dead links removed 2026-12-13: astrotexte.ch (domain for sale) from README, POD and
  docs; astro.com/ftp/swisseph/src/ (now only a notice pointing to GitHub) from README.
  Commits c4ff50a, 151447c, 9b260f5. The new SwissEph.pm (POD only) and man page were
  installed on as80, wwx, wwu at 14:03; util.pm not touched (no code change).
- Announcement mailed to swisseph@groups.io by Alois 2026-12-13 (text in
  aside/mail_swisseph_list_20261213.txt).

- swetest link bug (slon/slat too small) fixed in se3work 95af97f, /ulb/swetest rebuilt
  13:36; everything else about swetest, swe3home and the eclipse lists in /wwd/swisseph
  is done by project swisseph (note aside/note_to_swisseph_20261213.txt).

## History of the 3.00.01 update (2026-12-13)

- Repo: module version 3.00.01 for SE 3.00.01, make test: 355 tests pass (uncommitted).
- Installed on as80 2026-12-13 with `make install` (no root needed: all install
  dirs are writable by alois): /usr/local/lib64/perl5/5.32/SwissEph.pm,
  .../auto/SwissEph/SwissEph.so, /usr/local/share/man/man3/SwissEph.3pm.
- Old 2.10.03 files (and .packlist) kept in aside/ (git-ignored); to go back, cp them over
  the installed files.
- Test: full adbxp export (adbxp -xp -o, as mk_adbxp -all) with 2.10.03 and 3.00.01 gave
  identical output except the order of some category lines (from the database).
- Committed and pushed 2026-12-13: aa9a92f (CLAUDE.md is not committed: public repo).
- Installed on wwx 2026-12-13 12:06 (scp to *.new, then mv over the old file; same paths,
  same perl 5.32.1 and libswe 3.00.01 as as80). Old 2.10.03 files on wwx in ~/aside_swisseph/.
  Man page on wwx not updated (/usr/local/share/man/man3/SwissEph.3pm is owned by root).
- wwu 2026-12-13: libswe.so.1 and libswe.so switched from 2.10.03 to 3.00.01 (12:13; the
  2.10.03 file is kept); the 51 sepl*.se3 files copied to wwu:/home/ephe (`make wwu` in
  /home/ephe now copies s*se1 s*se3 too; finished 12:53, rsync dry run afterwards: no
  differences, 921884 asteroid files on both). 21 old seas*/seasm*.se1 that existed
  only on wwu moved to wwu:/var/tmp/claude_trash/ephe_seas/. /usr/local/lib64/perl5 on wwu chowned to
  alois:soft by Alois; module 3.00.01 installed 12:36, old files in wwu:~/aside_swisseph/.
- Permissions (2026-12-13): on as80, wwx and wwu /usr/local/lib64/perl5 is owned by
  alois:soft and /usr/local/share/man/man3 is root:soft, group-writable: module and man
  page updates need no sudo on any of the three hosts.
- FastCGI: util.pm check_exit skips files under /usr/, so a new SwissEph.pm does not restart
  the processes; touch /www/atl/c/util.pm instead (done on as80, wwx, wwu 2026-12-13).
- mk_so_wwx uses old paths without 5.32/ and is not usable as is.

## License

Derived from the Astrodienst Swiss Ephemeris; Astrodienst dual licensing (AGPL or
professional license) applies. Never relicense under MIT or similar.

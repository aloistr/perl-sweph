#!/bin/bash
# Build the documentation of the Perl module SwissEph (perl-sweph) for
# www.astro.com/swisseph/bindings/perl/ (brief of se3work,
# /home/se3work/doc/binding_docs_brief.md, decisions of Alois 18-dec-2026).
#
# Usage: tools/build-docs.sh OUTDIR [SRCDIR]
#   OUTDIR  e.g. /wwd/swisseph/bindings/perl (its content is replaced)
#   SRCDIR  source tree to document, default: the tree of this script;
#           at a release the clone at the release tag
#
# - Refuses if SRCDIR is not exactly at a tag or has local changes
#   (no documentation of unreleased states); FORCE=1 overrides this for a
#   preview that Alois asked for.
# - The POD of lib/SwissEph.pm becomes one page, OUTDIR/index.htm
#   (pod2html), so the top address shows the documentation itself.
# - Every page starts with the standard bar "Perl binding for Swiss
#   Ephemeris 3" and the link to the overview of all bindings,
#   /swisseph/bindings/ (rule 10 of the brief); all other links are
#   relative or absolute URLs, so the output works under any base path.
# - OUTDIR must be empty, new, or an earlier output of this script
#   (marker file .build-docs-perl-sweph); then its content is replaced.
set -e
OUT="$1"
SRC="${2:-$(cd "$(dirname "$0")/.." && pwd)}"
if [ -z "$OUT" ]; then
  echo "usage: $0 OUTDIR [SRCDIR]" >&2
  exit 1
fi
SRC=$(cd "$SRC" && pwd)
POD="$SRC/lib/SwissEph.pm"
if [ ! -f "$POD" ] || [ ! -f "$SRC/SwissEph.xs" ]; then
  echo "$SRC is not a perl-sweph tree (lib/SwissEph.pm, SwissEph.xs)" >&2
  exit 1
fi
TAG=$(git -C "$SRC" describe --tags --exact-match 2>/dev/null || true)
DIRTY=$(git -C "$SRC" status --porcelain --untracked-files=no)
if [ "$FORCE" != 1 ]; then
  if [ -z "$TAG" ]; then
    echo "$SRC is not at a release tag ($(git -C "$SRC" log --oneline -1)); aborting" >&2
    exit 1
  fi
  if [ -n "$DIRTY" ]; then
    echo "$SRC has local changes; aborting" >&2
    exit 1
  fi
fi
if [ -e "$OUT" ] && [ -n "$(ls -A "$OUT")" ] && [ ! -f "$OUT/.build-docs-perl-sweph" ]; then
  echo "$OUT is not empty and not an earlier output of this script; aborting" >&2
  exit 1
fi
VERSION=$(tr -d '\r' < "$POD" | sed -n 's/^our \$VERSION = "\(.*\)";/\1/p' | head -1)
if [ -z "$VERSION" ]; then
  echo "no \$VERSION in $POD" >&2
  exit 1
fi
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
pod2html --noindex --cachedir="$WORK" --title="Perl SwissEph - Perl binding for Swiss Ephemeris 3" \
  --infile="$POD" --outfile="$WORK/pod.htm" 2> "$WORK/pod2html.err"
if [ -s "$WORK/pod2html.err" ]; then
  cat "$WORK/pod2html.err" >&2
  exit 1
fi
mkdir -p "$WORK/out"
# post-processing: bar as first element of <body>, CSS of the bar (rule 10)
# and of the page, plain URLs in the text become links, no mailto of pod2html
BAR="<div class=\"se3-bar\"><span>Perl binding for Swiss Ephemeris 3 &nbsp;-&nbsp; SwissEph $VERSION${TAG:+ ($TAG)}</span><a href=\"/swisseph/bindings/\">All Swiss Ephemeris bindings</a></div>" \
perl -0777 -e '
  my $s = <STDIN>;
  my $css = join("\n",
    q{<meta name="viewport" content="width=device-width, initial-scale=1" />},
    q{<style type="text/css">},
    q{.se3-bar{box-sizing:border-box;display:flex;flex-wrap:wrap;justify-content:space-between;gap:4px 16px;padding:6px 14px;background:#2b4a6f;color:#fff;font:600 15px sans-serif;}},
    q{.se3-bar a{color:#fff;text-decoration:underline;font-weight:400;}},
    q{body{margin:0;font:16px/1.45 sans-serif;color:#222;background:#fff;}},
    q{.se3-page{max-width:60em;margin:0 auto;padding:0 16px 40px;}},
    q{pre{background:#f4f4f4;border:1px solid #ddd;padding:8px 10px;overflow-x:auto;font-size:14px;line-height:1.35;}},
    q{code{font-size:95%;}},
    q{h1{font-size:1.5em;border-bottom:2px solid #2b4a6f;padding-bottom:3px;margin-top:1.6em;}},
    q{h2{font-size:1.2em;margin-top:1.4em;}},
    q{h3{font-size:1em;}},
    q{ul#index{font-size:15px;columns:2 18em;margin:12px 0;padding-left:1.2em;}},
    q{ul#index li{break-inside:avoid;}},
    q{.se3-page p,.se3-page li,.se3-page h1,.se3-page h2,.se3-page h3{overflow-wrap:anywhere;}},
    q{</style>});
  $s =~ s{<link rev="made" href="mailto:[^"]*" />\n}{} or die "pod2html: mailto link not found\n";
  $s =~ s{</head>}{$css\n</head>} or die "pod2html: </head> not found\n";
  $s =~ s{<body>\s*}{<body>\n$ENV{BAR}\n<div class="se3-page">\n} or die "pod2html: <body> not found\n";
  $s =~ s{</body>}{</div>\n</body>} or die "pod2html: </body> not found\n";
  # compact table of contents: the =head1 sections only (pod2html --index
  # would list every Input:/Output: subheading)
  my @toc;
  while ($s =~ m{<h1 id="([^"]+)">(.*?)</h1>}g) {
    push @toc, qq{<li><a href="#$1">$2</a></li>};
  }
  my $toc = qq{<ul id="index">\n} . join("\n", @toc) . qq{\n</ul>\n};
  $s =~ s{(<div class="se3-page">\n)}{$1$toc} or die "toc: page div not found\n";
  # plain URLs in text become links (not inside tags or existing links)
  my @parts = split /(<a\b.*?<\/a>|<[^>]*>)/s, $s;
  for my $p (@parts) {
    next if $p =~ /^</;
    $p =~ s{(https?://[^\s<>"&)]+[^\s<>"&).,;:])}{<a href="$1">$1</a>}g;
  }
  $s = join("", @parts);
  print $s;
' < "$WORK/pod.htm" > "$WORK/out/index.htm"
# the top address shows index.htm
printf 'DirectoryIndex index.htm index.html\n' > "$WORK/out/.htaccess"
touch "$WORK/out/.build-docs-perl-sweph"
mkdir -p "$OUT"
rsync -a --delete "$WORK/out/" "$OUT/"
echo "built SwissEph $VERSION ${TAG:-(no tag)} from $SRC into $OUT"
echo "size: $(du -sh --apparent-size "$OUT" | cut -f1), files: $(find "$OUT" -type f | wc -l)"

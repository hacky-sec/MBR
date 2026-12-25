#!/bin/sh
set -eu

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 VERSION OUTPUT_DIRECTORY" >&2
    exit 2
fi

version=$1
output_directory=$2
dpkg --validate-version "$version"
repository=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
mkdir -p -- "$output_directory"
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
trap 'exit 1' HUP INT TERM

install -d "$stage/DEBIAN" "$stage/usr/bin"
install -Dm755 "$repository/MBR" "$stage/usr/lib/mbr/MBR"
install -Dm644 "$repository/index.html" "$stage/usr/lib/mbr/index.html"
install -Dm644 "$repository/mbr-logo.png" "$stage/usr/lib/mbr/mbr-logo.png"
install -Dm644 "$repository/mbr-logo.png" "$stage/usr/share/pixmaps/app.mbr.Desktop.png"
install -Dm644 "$repository/packaging/app.mbr.Desktop.desktop" "$stage/usr/share/applications/app.mbr.Desktop.desktop"
install -Dm644 "$repository/README.md" "$stage/usr/share/doc/mbr/README.md"
ln -s ../lib/mbr/MBR "$stage/usr/bin/mbr"

cat > "$stage/DEBIAN/control" <<CONTROL
Package: mbr
Version: $version
Section: utils
Priority: optional
Architecture: all
Depends: python3, python3-gi, gir1.2-gtk-3.0, gir1.2-webkit2-4.1
Maintainer: hacky-sec <95568490+hacky-sec@users.noreply.github.com>
Homepage: https://github.com/hacky-sec/MBR
Description: Local project and task tracker for penetration-testing work
 MBR provides a Turkish desktop interface for project tasks, report and
 presentation deadlines, calendars and recurring weekly work summaries.
CONTROL

dpkg-deb --root-owner-group --build "$stage" "$output_directory/mbr_${version}_all.deb"

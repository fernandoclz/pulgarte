#!/bin/sh
# Construye el paquete .deb en dist/. Usa dpkg-deb si existe; si no, ar + tar
# (así también funciona en Fedora sin herramientas de Debian).
set -e
cd "$(dirname "$0")"
SPEC=packaging/rpm/pulgarte.spec
VER=$(awk '/^Version:/{print $2}' "$SPEC")
REL=$(awk '/^Release:/{sub(/%.*/,"",$2);print $2}' "$SPEC")
PKG="pulgarte_${VER}-${REL}_all.deb"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
R="$T/root"
install -Dm644 src/index.html   "$R/usr/share/pulgarte/index.html"
install -Dm755 src/pulgarte        "$R/usr/bin/pulgarte"
install -Dm644 src/pulgarte.desktop "$R/usr/share/applications/pulgarte.desktop"
install -Dm644 src/pulgarte.svg    "$R/usr/share/icons/hicolor/scalable/apps/pulgarte.svg"
mkdir -p "$R/DEBIAN" dist
SIZE=$(du -sk --exclude=DEBIAN "$R" | cut -f1)
sed -e "s/@VERSION@/${VER}-${REL}/" -e "s/@SIZE@/${SIZE}/" packaging/deb/control > "$R/DEBIAN/control"
if command -v dpkg-deb >/dev/null 2>&1; then
  dpkg-deb --root-owner-group --build "$R" "dist/$PKG"
else
  ( cd "$R" && find usr -type f | sort | xargs md5sum > DEBIAN/md5sums )
  TAR="tar --owner=0 --group=0 --numeric-owner --sort=name -cJf"
  ( cd "$R/DEBIAN" && $TAR "$T/control.tar.xz" ./control ./md5sums )
  ( cd "$R" && $TAR "$T/data.tar.xz" ./usr )
  printf '2.0\n' > "$T/debian-binary"
  rm -f "dist/$PKG"
  ( cd "$T" && ar rcD "$OLDPWD/dist/$PKG" debian-binary control.tar.xz data.tar.xz )
fi
ls -1 "dist/$PKG"

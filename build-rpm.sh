#!/bin/sh
# Construye el paquete .rpm en dist/. Necesita rpm-build.
set -e
cd "$(dirname "$0")"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
mkdir -p "$T/SOURCES" dist
cp src/* "$T/SOURCES/"
rpmbuild --define "_topdir $T" -bb packaging/rpm/easypaint.spec
cp "$T"/RPMS/noarch/*.rpm dist/
ls -1 dist/*.rpm

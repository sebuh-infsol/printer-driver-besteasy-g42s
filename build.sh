#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p pkg/DEBIAN
install -Dm755 rastertobeg42s pkg/usr/lib/cups/filter/rastertobeg42s
install -Dm644 BE-G42S.ppd pkg/usr/share/ppd/besteasy/BE-G42S.ppd
install -Dm644 control pkg/DEBIAN/control
dpkg-deb --root-owner-group --build pkg .

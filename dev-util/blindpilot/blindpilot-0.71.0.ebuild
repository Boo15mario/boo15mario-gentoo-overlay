# Copyright 2026 Boo15mario
# Distributed under the terms of the MIT License

EAPI=8

DESCRIPTION="Screen-reader-first desktop front end for AI coding agents"
HOMEPAGE="https://github.com/serrebidev/BlindPilot"
SRC_URI="https://github.com/serrebidev/BlindPilot/releases/download/v${PV}/BlindPilot-Linux-x64.tar.gz"

# BlindPilot itself is MIT. The redistributed PyInstaller bundle
# carries third-party libraries under their own licences (wxWidgets
# under LGPL-2.1-or-later with exception, cryptography under
# Apache-2.0 or BSD, and others itemised in the other editions'
# packaging).
LICENSE="MIT LGPL-2.1+ || ( Apache-2.0 BSD )"
SLOT="0"
# Upstream ships an x86_64 Linux build only.
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

# The payload is a prebuilt upstream binary bundle under a private
# directory; its libraries are loaded by the PyInstaller runtime
# itself and must not be treated as system libraries.
QA_PREBUILT="usr/lib/blindpilot/*"

S="${WORKDIR}"

src_install() {
	dodir /usr/lib/blindpilot
	cp -a BlindPilot/. "${ED}"/usr/lib/blindpilot/ || die "bundle copy failed"
	fperms 0755 /usr/lib/blindpilot/BlindPilot

	newbin "${FILESDIR}"/blindpilot.sh blindpilot

	insinto /usr/share/applications
	doins "${FILESDIR}"/blindpilot.desktop
	insinto /usr/share/pixmaps
	newins "${FILESDIR}"/BlindPilot-1024.png blindpilot.png
	dodoc "${FILESDIR}"/LICENSE
}

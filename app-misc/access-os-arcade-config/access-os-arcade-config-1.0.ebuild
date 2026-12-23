# Copyright 2026 Boo15mario
# Released under the CC0 1.0 Universal license

EAPI=8

DESCRIPTION="Inert ES-DE arcade templates for Access OS"
HOMEPAGE="https://boo15mario.com/"
# No distfiles: the three templates ship in files/.
SRC_URI=""

LICENSE="CC0-1.0"
SLOT="0"
KEYWORDS="~amd64"

# Deliberately no dependency on ES-DE (or on mame/retroarch): these
# files are inert templates. Nothing reads them where they are
# installed; the Access OS installer copies them into place only
# when the Arcade profile is chosen on a system that already has
# ES-DE. A hard dependency would pull the whole arcade stack onto
# plain Desktop installs, which must stay clean.

S="${WORKDIR}"

src_install() {
	insinto /usr/share/access-os/arcade
	doins "${FILESDIR}"/es-de-autostart.desktop \
		"${FILESDIR}"/es_settings.xml \
		"${FILESDIR}"/es_systems.xml
}

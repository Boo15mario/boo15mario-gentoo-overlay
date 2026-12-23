# Copyright 2026 Boo15mario
# Distributed under the terms of the MIT License

EAPI=8

DESCRIPTION="Branding and identity for Access OS, based on Gentoo"
HOMEPAGE="https://boo15mario.com/"
SRC_URI="https://raw.githubusercontent.com/Boo15mario/access-os-obs/main/access-os-branding/${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

S="${WORKDIR}/${P}"

src_install() {
	# GNOME wallpapers (the dark original from Boo15mario/access-os-artwork
	# plus the four generated designs, all MIT) and the
	# gnome-background-properties XML that lists them.
	insinto /usr/share/backgrounds/access-os
	doins wallpapers/wallpaper-dark.png \
		wallpapers/wallpaper-light.png \
		wallpapers/wallpaper-sound-rings.png \
		wallpapers/wallpaper-braille-dots.png \
		wallpapers/wallpaper-waveform.png
	insinto /usr/share/gnome-background-properties
	doins wallpapers/access-os.xml

	# Plasma wallpaper package and the /usr/share/wallpapers/default.png
	# symlink chain, mirroring the other editions' layout.
	insinto /usr/share/wallpapers/AccessOSdefault
	doins wallpapers/AccessOSdefault/metadata.json
	newins wallpapers/wallpaper-dark.png screenshot.png
	insinto /usr/share/wallpapers/AccessOSdefault/contents/images
	newins wallpapers/wallpaper-light.png default.png
	newins wallpapers/wallpaper-dark.png default-dark.png
	dosym default.png /usr/share/wallpapers/AccessOSdefault/contents/images/1920x1080.png
	dosym AccessOSdefault/contents/images/default.png /usr/share/wallpapers/AccessOS.png
	dosym AccessOS.png /usr/share/wallpapers/default.png
	insinto /usr/share/wallpapers
	doins wallpapers/default.png.desktop

	# Logos and the edition legal notice (Gentoo text, from files/).
	insinto /usr/share/access-os-branding/logos
	doins logos/access-os-logo.svg logos/access-os-icon.svg
	insinto /usr/share/access-os-branding
	newins "${FILESDIR}"/NOTICE NOTICE

	# Edition identity files. On Gentoo, sys-apps/baselayout owns
	# /usr/lib/os-release, /etc/issue and /etc/motd, so -- unlike the
	# Tumbleweed edition, whose branding package replaces
	# openSUSE-release outright -- the Access OS copies are staged
	# here and applied over baselayout's files by the installer
	# (see gentoo/PLAN.md in Boo15mario/access-os). Nothing in this
	# package file-conflicts with baselayout.
	insinto /usr/share/access-os-branding/identity
	doins "${FILESDIR}"/os-release "${FILESDIR}"/issue "${FILESDIR}"/motd
}

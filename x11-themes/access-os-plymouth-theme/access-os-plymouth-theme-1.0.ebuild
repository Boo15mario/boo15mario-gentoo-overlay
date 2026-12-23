# Copyright 2026 Boo15mario
# Distributed under the terms of the GNU General Public License v3 or later

EAPI=8

DESCRIPTION="Access OS Plymouth boot theme (black background, Access OS ring and logo)"
HOMEPAGE="https://github.com/Boo15mario/access-os-plymouth-theme"
SRC_URI="https://raw.githubusercontent.com/Boo15mario/access-os-obs/main/access-os-plymouth-theme/${P}.tar.gz"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

BDEPEND="gnome-base/librsvg"
RDEPEND="sys-boot/plymouth"

S="${WORKDIR}/${P}"

src_compile() {
	# Rasterize the Access OS logo as the two-step watermark: on
	# shutdown and reboot the logo shows centered with the progress
	# bar below it.
	rsvg-convert -w 512 -h 512 -o watermark.png \
		access-os-boot/assets/access-os-logo.svg || die "rsvg-convert failed"
}

src_install() {
	insinto /usr/share/plymouth/themes/access-os-boot
	doins access-os-boot/access-os-boot.plymouth
	insinto /usr/share/plymouth/themes/access-os-boot/assets
	doins access-os-boot/assets/*.png
	doins watermark.png
	dodoc README.md
}

pkg_postinst() {
	# Fill in any missing neutral assets from the stock spinner
	# theme without overwriting the Access OS frames -- the same
	# merge the RPM package's %post performs.
	if [[ -d ${ROOT}/usr/share/plymouth/themes/spinner ]]; then
		cp -rn "${ROOT}"/usr/share/plymouth/themes/spinner/. \
			"${ROOT}"/usr/share/plymouth/themes/access-os-boot/assets/ \
			2>/dev/null || true
	fi
}

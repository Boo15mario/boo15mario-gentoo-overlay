# Copyright 2026 Boo15mario
# Distributed under the terms of the Apache License 2.0

EAPI=8

DESCRIPTION="OpenAI Codex CLI - a local coding agent from OpenAI"
HOMEPAGE="https://github.com/openai/codex"
SRC_URI="
	https://registry.npmjs.org/@openai/codex/-/codex-${PV}.tgz
	https://registry.npmjs.org/@openai/codex/-/codex-${PV}-linux-x64.tgz
"

LICENSE="Apache-2.0"
SLOT="0"
# Upstream ships a linux-x64 build only.
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

RDEPEND="net-libs/nodejs"

# Prebuilt upstream native binary plus the Node launcher under a
# private directory; the bundled libraries are loaded privately by
# the bundled binaries, never linked by other packages.
QA_PREBUILT="usr/lib/codex-cli/*"

S="${WORKDIR}"

src_unpack() {
	# Both tarballs unpack to the same package/ directory; they are
	# extracted separately in src_install instead.
	:
}

src_install() {
	local dest=/usr/lib/codex-cli/node_modules/@openai
	dodir "${dest}/codex" "${dest}/codex-linux-x64"
	tar -xzf "${DISTDIR}/codex-${PV}.tgz" \
		-C "${ED}${dest}/codex" --strip-components=1 || die "launcher extract failed"
	tar -xzf "${DISTDIR}/codex-${PV}-linux-x64.tgz" \
		-C "${ED}${dest}/codex-linux-x64" --strip-components=1 || die "binary extract failed"
	# The Node entry point must stay executable.
	fperms 0755 "${dest}/codex/bin/codex.js"

	newbin "${FILESDIR}"/codex.sh codex
}

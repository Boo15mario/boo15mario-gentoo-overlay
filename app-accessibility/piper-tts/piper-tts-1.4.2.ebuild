# Copyright 2026 Boo15mario
# Distributed under the terms of the GNU General Public License v3 or later

EAPI=8

PYTHON_COMPAT=( python3_14 )
inherit python-single-r1

DESCRIPTION="Fast and local neural text-to-speech engine (Piper)"
HOMEPAGE="https://github.com/OHF-Voice/piper1-gpl"
# Upstream's GitHub source archive: the PyPI sdist omits
# src/piper/espeakbridge.c and the top-level CMakeLists.txt, so it
# cannot build the espeak bridge. The onnxruntime wheel is vendored
# (see src_install): ::gentoo has no onnxruntime package, and Piper
# needs it at runtime. The wheel is the upstream PyPI build for
# CPython 3.14, the Python this edition targets.
SRC_URI="
	https://github.com/OHF-Voice/piper1-gpl/archive/refs/tags/v${PV}.tar.gz -> piper1-gpl-${PV}.tar.gz
	https://files.pythonhosted.org/packages/94/b5/cd55e7f1dfcf2e5fbf3a6915a8c6b4cf81df091e81de2db40e58357ffba4/onnxruntime-1.32.0-cp314-cp314-manylinux_2_28_x86_64.whl
"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"
DEPEND="
	${PYTHON_DEPS}
	app-accessibility/espeak-ng
"
# The Python library dependencies are multi-impl (distutils-r1)
# packages: from a python-single-r1 ebuild they must be pulled in
# through python_gen_cond_dep with PYTHON_USEDEP inside it.
RDEPEND="
	${DEPEND}
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/sympy[${PYTHON_USEDEP}]
		dev-python/protobuf[${PYTHON_USEDEP}]
		dev-python/flatbuffers[${PYTHON_USEDEP}]
		dev-python/coloredlogs[${PYTHON_USEDEP}]
		dev-python/pathvalidate[${PYTHON_USEDEP}]
	')
"
# pyproject.toml's build-system requires classic scikit-build
# (the skbuild module); scikit-build-core is a different backend
# and does not provide it. Same fix as the RPM's
# BuildRequires: python-scikit-build.
BDEPEND="
	${PYTHON_DEPS}
	dev-build/cmake
	dev-build/ninja
	dev-python/pip
	dev-python/wheel
	virtual/pkgconfig
	$(python_gen_cond_dep '
		dev-python/scikit-build[${PYTHON_USEDEP}]
	')
"

# Use the system espeak-ng instead of upstream's CMake
# ExternalProject, which clones espeak-ng from git at build time
# (Portage builds have no network in the sandbox). The patch finds
# the data directory at configure time (plain /usr/share/espeak-ng-data
# first, then the versioned espeak-ng-data-* glob some distros use).
# The second patch adapts espeakbridge.c to released espeak-ng:
# espeak_TextToPhonemesWithTerminator() exists only in espeak-ng git
# snapshots (piper pins one for its bundled build); ::gentoo's 1.52.0
# neither declares nor exports it. The bridge calls
# espeak_TextToPhonemes() instead and recovers the clause terminator
# from the text the call consumed -- same clause splitting, verified
# against upstream's own wheel build.
PATCHES=(
	"${FILESDIR}/piper-tts-system-espeak-ng.patch"
	"${FILESDIR}/piper-tts-espeak-152-terminator.patch"
)

S="${WORKDIR}/piper1-gpl-${PV}"

src_compile() {
	# scikit-build drives CMake, which compiles the espeakbridge
	# module (limited API, cp39-abi3) against the system espeak-ng.
	# Same flow as the other editions' packages.
	"${EPYTHON}" -m pip wheel --no-build-isolation --no-deps \
		--wheel-dir "${T}"/dist . || die "pip wheel failed"
}

src_install() {
	"${EPYTHON}" -m pip install --no-index --no-deps \
		--root "${D}" --prefix /usr \
		"${T}"/dist/piper_tts-${PV}-*.whl || die "piper wheel install failed"

	# Vendor the onnxruntime wheel into the same site-packages,
	# next to the piper module. Its own Python dependencies (numpy,
	# sympy, protobuf, flatbuffers, coloredlogs, packaging) are
	# regular dependencies of this package.
	"${EPYTHON}" -m pip install --no-index --no-cache-dir --no-deps \
		--target "${D}/$(python_get_sitedir)" \
		"${DISTDIR}"/onnxruntime-1.32.0-cp314-cp314-manylinux_2_28_x86_64.whl \
		|| die "onnxruntime wheel install failed"

	python_optimize
}

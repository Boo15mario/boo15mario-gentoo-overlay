# Copyright 2026 Boo15mario
# Distributed under the terms of the MIT License

EAPI=8

PYTHON_COMPAT=( python3_14 )
inherit python-single-r1

DESCRIPTION="Command-line client for your personal muse.ai AI agent"
HOMEPAGE="https://github.com/nikships/muse-cli"
SRC_URI="
	https://files.pythonhosted.org/packages/5b/40/22d650b248349552c811c8a4c9673325be36a28da49fc75b5caed21af56b/muse_cli-0.3.33-py3-none-any.whl
	https://files.pythonhosted.org/packages/cc/08/e381c2b9883fa1416ef440a44b39f38363b7d2888311f95591394b2c61b5/curl_cffi-0.17.1-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl
	https://files.pythonhosted.org/packages/9d/e1/76e4694201d67b93a6f1644b2588b4a3d965419fe189416e3496cf415db5/noiseprotocol-0.3.1-py3-none-any.whl
	https://files.pythonhosted.org/packages/ab/dd/0bc7e56284e996545738a7b59fd96c41ace162f6f542aa6a9ddf6e55f670/protobuf-7.37.0-cp310-abi3-manylinux2014_x86_64.whl
	https://files.pythonhosted.org/packages/58/f5/f32332f6ed7c4938c234a69c8a67bb6392fc9923374a7ebc05a405f96d4b/cryptography-51.0.1-cp311-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl
	https://files.pythonhosted.org/packages/e9/02/4e7d553a7ac4b4238b38b3c1b80d486e9d4436f8d2acbf87a0997fe3f402/cffi-2.1.1-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.whl
	https://files.pythonhosted.org/packages/b6/ae/315bbeee126a769cbde43cf4908acb4b40408d8bf8bbf334dd7368d8dadf/pycparser-3.12-py3-none-any.whl
	https://files.pythonhosted.org/packages/6d/39/5eec3296860b94ac20bb8ed807725b88f6adfab3f343df592afd975f5f86/certifi-2026.11.20-py3-none-any.whl
"

# muse-cli itself is MIT; the bundled dependency closure carries its
# own licences: curl_cffi MIT, noiseprotocol MIT, cffi MIT-0,
# protobuf BSD, pycparser BSD, cryptography Apache-2.0 or BSD,
# certifi MPL-2.0.
LICENSE="MIT MIT-0 BSD MPL-2.0 || ( Apache-2.0 BSD )"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RDEPEND="${PYTHON_DEPS}"
BDEPEND="${PYTHON_DEPS} dev-python/pip"

S="${WORKDIR}"

src_unpack() {
	# Wheels are installed straight from ${DISTDIR} in src_install.
	:
}

src_install() {
	# The full Python dependency closure is vendored as upstream
	# PyPI wheels into the private directory /usr/lib/muse-cli --
	# the same layout as the other editions' packages. The cffi
	# wheel is a cp314 build; the rest are abi3 or pure wheels.
	dodir /usr/lib/muse-cli
	"${EPYTHON}" -m pip install --no-index --no-cache-dir --no-deps \
		--target "${ED}"/usr/lib/muse-cli \
		"${DISTDIR}"/muse_cli-0.3.33-py3-none-any.whl \
		"${DISTDIR}"/curl_cffi-0.17.1-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl \
		"${DISTDIR}"/noiseprotocol-0.3.1-py3-none-any.whl \
		"${DISTDIR}"/protobuf-7.37.0-cp310-abi3-manylinux2014_x86_64.whl \
		"${DISTDIR}"/cryptography-51.0.1-cp311-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl \
		"${DISTDIR}"/cffi-2.1.1-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.whl \
		"${DISTDIR}"/pycparser-3.12-py3-none-any.whl \
		"${DISTDIR}"/certifi-2026.11.20-py3-none-any.whl \
		|| die "wheel install failed"
	# pip drops console-script shims for the wheels into
	# <target>/bin; the package ships its own launcher instead.
	rm -rf "${ED}"/usr/lib/muse-cli/bin || die

	newbin "${FILESDIR}"/muse-cli.sh muse-cli
}

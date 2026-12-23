# Copyright 2026 Boo15mario
# Distributed under the terms of the MIT License

EAPI=8

DESCRIPTION="en_US Ryan (high) voice model for the Piper TTS engine"
HOMEPAGE="https://huggingface.co/rhasspy/piper-voices"
SRC_URI="https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_US/ryan/high/en_US-ryan-high.onnx"

# Licensing, stated exactly as upstream states it: the
# rhasspy/piper-voices repository declares the voice models MIT;
# the MODEL_CARD shipped with this voice states its training
# dataset (RyanSpeech) is CC BY-NC-SA 4.0. Both are recorded; the
# dataset licence is the more restrictive statement.
LICENSE="MIT CC-BY-NC-SA-4.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

RDEPEND="app-accessibility/piper-tts"

S="${WORKDIR}"

src_unpack() {
	# The model is a data blob, not an archive.
	:
}

src_install() {
	insinto /usr/share/piper/voices
	doins "${DISTDIR}"/en_US-ryan-high.onnx
	doins "${FILESDIR}"/en_US-ryan-high.onnx.json
	dodoc "${FILESDIR}"/MODEL_CARD-ryan-high
}

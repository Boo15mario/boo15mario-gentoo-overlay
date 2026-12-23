# boo15mario-gentoo-overlay — the Access OS overlay

The Portage overlay for **Access OS — Based on Gentoo**, the Gentoo
edition of Access OS (an accessibility-focused distribution by
Boo15mario). The overlay's repo name is **access-os**.

It contains:

- **The Access OS profile** —
  `default/linux/amd64/23.0/desktop/gnome/systemd/access-os`,
  layered on Gentoo's desktop/gnome/systemd profile. Selecting it
  makes the edition's desktop and accessibility stack part of the
  system set, sets PipeWire up as the sound server, accepts the
  overlay's ~amd64 keywords, and targets Python 3.14.
- **The @access-os set** (`sets/access-os`) — the same stack as a
  Portage set, for systems that stay on a stock profile.
- **The Access OS packages** — the same seven packages the other
  editions ship, as ebuilds:
  - `sys-apps/access-os-branding` — wallpapers, logos, legal
    notice, and the edition identity files (staged under
    `/usr/share/access-os-branding/identity/`; on Gentoo,
    baselayout owns the live os-release/issue/motd paths, so the
    installer applies them — see the Gentoo PLAN.md in
    Boo15mario/access-os).
  - `x11-themes/access-os-plymouth-theme` — the Access OS boot theme.
  - `app-accessibility/piper-tts` — the Piper TTS engine, built
    against the system espeak-ng, with the onnxruntime wheel
    vendored (::gentoo has no onnxruntime package).
  - `app-accessibility/piper-voice-en-us` — the en_US Ryan (high)
    Piper voice.
  - `app-misc/access-os-arcade-config` — inert ES-DE templates for
    the Arcade profile.
  - `app-misc/muse-cli` — the muse-cli client with its Python
    dependency closure vendored as PyPI wheels.
  - `dev-util/blindpilot` — BlindPilot, upstream's official Linux
    bundle in a private directory.
  - `dev-util/codex-cli` — OpenAI's Codex CLI from the upstream
    npm tarballs.

## Using it

With eselect-repository:

```
eselect repository add access-os git https://github.com/Boo15mario/boo15mario-gentoo-overlay.git
emaint sync -r access-os
eselect profile set access-os:default/linux/amd64/23.0/desktop/gnome/systemd/access-os
emerge --ask --update --deep --newuse @world
```

Or install the whole edition from scratch with the scripted
installer in Boo15mario/access-os under `gentoo/install.sh`, which
registers this overlay automatically.

Access OS is an independent project. It is not provided, endorsed,
or supported by the Gentoo project.

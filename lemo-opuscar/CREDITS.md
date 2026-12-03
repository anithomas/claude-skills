# Credits

Lemo-Opuscar by Lemomo (LemoLab), https://github.com/lemomo-ai/lemo-opuscar

- `SKILL.md` and `scripts/setup.sh` are copied unchanged from `plugin/skills/lemo-opuscar/` at commit 439b98a (2026-11-26).
- Docs (Markdown): CC BY-NC 4.0 (`LICENSES/CC-BY-NC-4.0.txt`). Code: MIT (`LICENSES/MIT.txt`). Full terms in `LICENSE`.
- Personal use for making our own films is covered by the licence's additional permission. Do not publish, share or sell this folder; commercial use of the docs needs a licence from LemoLab.
- The skill downloads the style library to `~/lemo-opuscar` on first use. The library is not vendored here.

## Local setup notes (ours)

- Needs Node 20+, ffmpeg 7+, Python 3.11+ (or uv). Packages: `sh scripts/setup.sh deps voice music`.
- Update: re-copy from upstream, update the commit above.

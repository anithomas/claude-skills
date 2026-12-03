#!/usr/bin/env bash
# Manim setup for Linux (apt) and macOS (Homebrew). Idempotent. Windows: use WSL, or see SKILL.md.
#   bash setup.sh            install Manim + system libs + ffmpeg 7+ + LaTeX
#   bash setup.sh --no-latex skip LaTeX (Text only; MathTex/Tex will not work)
set -eu
LATEX=1; [ "${1:-}" = "--no-latex" ] && LATEX=0
OS=$(uname -s)
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
M=${MANIM_HOME:-$HOME/.local/opt/manim}
FF=${FFMPEG7_HOME:-$HOME/.local/opt/ffmpeg7/bin}
BIN=$HOME/.local/bin

ffmpeg_major() { "$1" -version 2>/dev/null | sed -n '1s/^ffmpeg version [^0-9]*\([0-9]*\).*/\1/p'; }

echo "== system libraries and LaTeX"
case "$OS" in
  Linux)
    command -v apt-get >/dev/null || { echo "✗ apt-get not found: install Pango, Cairo, pkg-config, ffmpeg 7+ and LaTeX with your package manager, then rerun"; exit 1; }
    pk="libpango1.0-dev libcairo2-dev pkg-config python3-dev build-essential unzip"
    [ $LATEX = 1 ] && pk="$pk texlive-latex-base texlive-latex-recommended texlive-fonts-recommended texlive-latex-extra texlive-science dvisvgm"
    $SUDO apt-get update -qq
    # shellcheck disable=SC2086
    DEBIAN_FRONTEND=noninteractive $SUDO apt-get install -y -qq --no-install-recommends $pk ;;
  Darwin)
    command -v brew >/dev/null || { echo "✗ Homebrew is needed: https://brew.sh"; exit 1; }
    brew install cairo pango pkg-config ffmpeg
    [ $LATEX = 1 ] && { command -v latex >/dev/null || brew install --cask basictex; } ;;
  *) echo "✗ Unsupported OS $OS. On Windows use WSL, or install ffmpeg 7+ and MiKTeX, then: uv pip install manim"; exit 1 ;;
esac

echo "== ffmpeg 7+"
cur=$(command -v ffmpeg || true)
if [ -n "$cur" ] && [ "$(ffmpeg_major "$cur")" -ge 7 ] 2>/dev/null; then
  echo "ok: $cur"
elif [ -x "$FF/ffmpeg" ] && [ "$(ffmpeg_major "$FF/ffmpeg")" -ge 7 ] 2>/dev/null; then
  echo "ok: $FF/ffmpeg"
elif [ "$OS" = Linux ]; then
  # static 7.x build shipped in the imageio-ffmpeg wheel (PyPI)
  mkdir -p "$FF"; t=$(mktemp -d)
  python3 -m pip download imageio-ffmpeg --no-deps -d "$t" -q
  unzip -q -o "$t"/imageio_ffmpeg-*.whl -d "$t/x"
  cp "$t"/x/imageio_ffmpeg/binaries/ffmpeg-linux-* "$FF/ffmpeg" && chmod +x "$FF/ffmpeg"
  command -v ffprobe >/dev/null && ln -sf "$(command -v ffprobe)" "$FF/ffprobe"
  rm -rf "$t"; echo "installed: $FF/ffmpeg ($("$FF/ffmpeg" -version | head -1))"
fi

echo "== Manim"
command -v uv >/dev/null || python3 -m pip install -q --user uv 2>/dev/null \
  || python3 -m pip install -q --user --break-system-packages uv
UV=$(command -v uv || echo "$HOME/.local/bin/uv")
if [ ! -x "$M/venv/bin/manim" ]; then
  "$UV" venv -q --python 3.12 "$M/venv"
  "$UV" pip install -q --python "$M/venv/bin/python" manim
fi
mkdir -p "$BIN"; ln -sf "$M/venv/bin/manim" "$BIN/manim"
"$M/venv/bin/manim" --version 2>&1 | grep -i 'manim community' || echo "! manim --version failed"
if [ $LATEX = 1 ]; then command -v latex >/dev/null && command -v dvisvgm >/dev/null && echo "latex: ok" || echo "! latex/dvisvgm not on PATH yet: open a new shell (macOS: add /Library/TeX/texbin)"; fi

echo
echo "Done. Put these first on PATH (add to your shell profile):"
echo "  export PATH=\"$FF:$BIN:\$PATH\""

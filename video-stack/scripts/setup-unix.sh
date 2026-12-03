#!/usr/bin/env bash
# One command for the whole video stack on Linux/macOS. Idempotent.
#   bash setup-unix.sh           install everything
#   bash setup-unix.sh --check   only report what is installed
# Needs ~/.claude/skills = clone of anithomas/claude-skills (or set SKILLS=/path).
set -u
SKILLS=${SKILLS:-$(cd "$(dirname "$0")/../.." && pwd)}
CHECK=0; [ "${1:-}" = "--check" ] && CHECK=1
ok()   { printf '  ✓ %s\n' "$*"; }
bad()  { printf '  ✗ %s\n' "$*"; FAIL=1; }
FAIL=0

if [ $CHECK = 0 ]; then
  for s in manim librosa video-shotcraft blender-mcp; do
    echo "== $s"
    bash "$SKILLS/$s/scripts/setup.sh" || echo "! $s setup reported a problem (see above), continuing"
  done
  echo
fi

echo "== check"
FF7=${FFMPEG7_HOME:-$HOME/.local/opt/ffmpeg7/bin}; MANIM=${MANIM_HOME:-$HOME/.local/opt/manim}; LIBR=${LIBROSA_HOME:-$HOME/.local/opt/librosa}
export PATH="$FF7:$HOME/.local/bin:$PATH"
v=$(ffmpeg -version 2>/dev/null | sed -n '1s/^ffmpeg version [^0-9]*\([0-9]*\).*/\1/p'); [ "${v:-0}" -ge 7 ] 2>/dev/null && ok "ffmpeg $v" || bad "ffmpeg 7+ (found '${v:-none}')"
command -v node >/dev/null && ok "node $(node -v)" || bad "node 20+"
command -v latex >/dev/null && ok "latex (MathTex works)" || bad "latex (only needed for MathTex)"
[ -x "$MANIM/venv/bin/manim" ] && ok "manim $("$MANIM/venv/bin/manim" --version 2>&1 | grep -Eo 'v[0-9]+(\.[0-9]+)+' | head -1)" || bad "manim"
[ -x "$LIBR/venv/bin/python" ] && "$LIBR/venv/bin/python" -W ignore -c "import librosa" 2>/dev/null && ok "librosa" || bad "librosa"
[ -d "${VIDEO_SHOTCRAFT_HOME:-$HOME/video-shotcraft}/template/node_modules" ] && ok "video-shotcraft" || bad "video-shotcraft"
command -v uvx >/dev/null && ok "uvx (blender-mcp)" || bad "uv/uvx"
command -v blender >/dev/null && ok "blender $(blender --version 2>/dev/null | head -1)" || echo "  - blender not on PATH (install it, then rerun)"
command -v claude >/dev/null && { claude mcp list 2>/dev/null | grep -q '^blender' && ok "claude mcp: blender registered" || bad "claude mcp: blender not registered"; } || echo "  - claude CLI not found"
echo
[ $FAIL = 0 ] && echo "All good." || echo "Some checks failed: rerun without --check, or see TOMORROW.md."
echo "Add to your shell profile: export PATH=\"\$HOME/.local/opt/ffmpeg7/bin:\$HOME/.local/bin:\$PATH\""

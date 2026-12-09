#!/usr/bin/env bash
# Fetch scroll-craft (nateherkai, MIT) at the reviewed commit and check the toolchain.
#   bash setup.sh            clone/reuse $SCROLL_CRAFT_HOME (default ~/scroll-craft), run its doctor
#   bash setup.sh --latest   move to newest main (unreviewed)
set -eu
PIN=75d81f74e83692add18cd7a8a8e078b8a887a579
D=${SCROLL_CRAFT_HOME:-$HOME/scroll-craft}
command -v git >/dev/null && command -v node >/dev/null || { echo "✗ git and Node 18+ are needed"; exit 1; }
if [ ! -d "$D/.git" ]; then
  mkdir -p "$D" && git -C "$D" init -q && git -C "$D" remote add origin https://github.com/nateherkai/scroll-craft.git
fi
if [ "${1:-}" = "--latest" ]; then git -C "$D" fetch -q --depth 1 origin main && git -C "$D" checkout -q -f FETCH_HEAD
else git -C "$D" fetch -q --depth 1 origin "$PIN" && git -C "$D" checkout -q -f FETCH_HEAD; fi
S="$D/plugins/nateherk-design/skills/scroll-craft"
echo "scroll-craft ready: $S ($(git -C "$D" rev-parse --short HEAD))"
echo "== doctor"
node "$S/scripts/doctor.mjs" || echo "! doctor reported problems: fix them before building (full ffmpeg build, playwright-core + Chrome in the build folder)"

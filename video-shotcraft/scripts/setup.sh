#!/usr/bin/env bash
# Fetch video-shotcraft (Vincentwei1021, Apache-2.0) at the reviewed commit and install its deps.
#   bash setup.sh            clone (or reuse) $VIDEO_SHOTCRAFT_HOME, npm ci in repo root and template/
#   bash setup.sh --latest   move to the newest main (unreviewed)
set -eu
PIN=4f1fa2d735fae349f40500d9b77d4d478cc56609
D=${VIDEO_SHOTCRAFT_HOME:-$HOME/video-shotcraft}
command -v git >/dev/null && command -v npm >/dev/null || { echo "✗ git and Node 20+ are needed"; exit 1; }
if [ ! -d "$D/.git" ]; then
  mkdir -p "$D" && git -C "$D" init -q && git -C "$D" remote add origin https://github.com/Vincentwei1021/video-shotcraft.git
fi
if [ "${1:-}" = "--latest" ]; then git -C "$D" fetch -q --depth 1 origin main && git -C "$D" checkout -q -f FETCH_HEAD
else git -C "$D" fetch -q --depth 1 origin "$PIN" && git -C "$D" checkout -q -f FETCH_HEAD; fi
(cd "$D" && npm ci --no-audit --no-fund --loglevel=error)
(cd "$D/template" && npm ci --no-audit --no-fund --loglevel=error)
echo "video-shotcraft ready: $D ($(git -C "$D" rev-parse --short HEAD))"
echo "Needs ffmpeg 7+ and Chrome/Chromium; Remotion also needs Node 20+. Optional: Freesound API key for SFX search (never store it in files)."

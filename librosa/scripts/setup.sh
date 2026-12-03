#!/usr/bin/env bash
# librosa venv (Linux/macOS). Idempotent. Windows: use video-stack/scripts/setup-windows.ps1.
set -eu
L=${LIBROSA_HOME:-$HOME/.local/opt/librosa}
command -v uv >/dev/null || python3 -m pip install -q --user uv 2>/dev/null || python3 -m pip install -q --user --break-system-packages uv
UV=$(command -v uv || echo "$HOME/.local/bin/uv")
[ -x "$L/venv/bin/python" ] || "$UV" venv -q --python 3.12 "$L/venv"
"$UV" pip install -q --python "$L/venv/bin/python" librosa soundfile
"$L/venv/bin/python" -W ignore -c "import librosa; print('librosa', librosa.__version__)"
echo "Run: $L/venv/bin/python <script>   (or: $L/venv/bin/python $(dirname "$0")/beats.py song.mp3)"
echo "MP3/AAC need ffmpeg on PATH."

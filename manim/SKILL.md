---
name: manim
description: Make precise animated explainers with Manim Community (Python): equations, graphs, geometry, diagrams, animated text, charts, 3D scenes, rendered to MP4 (also vertical 1080x1920 for Shorts). Use when someone asks for a Manim, 3Blue1Brown-style or math/diagram animation, or an animated graph or equation walkthrough. Not for photo or footage editing (use the HyperFrames or lemo-opuscar skills).
---

# Manim

Manim Community v0.22+ renders scenes written in Python to video.

## 1. Setup (once per machine)

Linux (apt) or macOS (Homebrew): `bash <skill base directory>/scripts/setup.sh` (add `--no-latex` to skip LaTeX). It is idempotent: installs the Pango/Cairo libs, LaTeX, ffmpeg 7+ (a static build into `~/.local/opt/ffmpeg7/bin` when the system one is older), and Manim in `~/.local/opt/manim/venv` with `~/.local/bin/manim`. Then put `~/.local/opt/ffmpeg7/bin` and `~/.local/bin` first on `PATH`.

Windows: use WSL and the script above, or install ffmpeg 7+ and MiKTeX, then `uv venv --python 3.12 .venv` and `uv pip install manim`.

- Call `python -m manim` if `manim` is not on `PATH`.
- LaTeX is needed only for `Tex` and `MathTex`. Without it use `Text` and `MarkupText`. Check with `manim checkhealth`.

## 2. Workflow

1. Ask once: topic, length, aspect (16:9 or vertical 9:16), whether there is a voiceover. Default 30 s, 16:9.
2. Write one `scene.py` with one `Scene` class per video. Keep animations short: `self.play(..., run_time=1)`, `self.wait()` only for beats.
3. Draft: `manim render -ql scene.py SceneName` (480p15, seconds). Look at frames, fix, repeat.
4. Final 16:9: `manim render -qh scene.py SceneName` (1080p60). Final vertical: `manim render -qh --resolution 1080,1920 scene.py SceneName`, and keep content inside the middle 80%.
5. Output is `media/videos/<file>/<quality>/<Scene>.mp4`. Copy finals into the project's output folder; never commit rendered video.

## 3. Rules that avoid rework

- Build from `Text` unless LaTeX is confirmed; `MathTex` fails without it.
- Set `config.pixel_width/pixel_height` or pass `--resolution` for vertical; scale positions to the frame (`config.frame_width/height`).
- Voiceover: render silent, then mix with ffmpeg; or use `manim-voiceover` only if the user asks.
- Use `-ql` while iterating; a 5 s scene at `-qh` takes about a minute.
- Verify the file with `ffprobe` and view a decoded frame before calling it done.
- Do not publish anything; wait for the owner's review.

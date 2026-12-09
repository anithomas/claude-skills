---
name: video-stack
description: Set up, check and choose between the video-production tools on this machine (HyperFrames, Manim, Remotion/video-shotcraft, Blender via MCP, lemo-opuscar, librosa, ffmpeg 7). Use when someone asks to set up or verify the video tooling, asks "do I have everything for video production", gets a missing-tool error while making a video, or needs to pick which tool fits a video idea.
---

# Video stack

## Pick the tool

| Idea | Use |
|---|---|
| Product/app/site promo, shot-recipe motion | `video-shotcraft` (Remotion) |
| Titles, captions, overlays, HTML-built explainers, general edits | `hyperframes` |
| Equations, graphs, diagrams, math explainers | `manim` |
| 3D scene, product turntable, camera moves | `blender-mcp` |
| Film in a named art style (oil painting, ukiyo-e...) | `lemo-opuscar` |
| Cut to the beat, tempo, onsets | `librosa` |
| Cinematic scroll-driven website (e.g. a book landing page) | `scroll-craft` |
| Sound design passes | `video-sound-design-editor` |
| Kids stories, recipe shorts | the ftf-video-engine skills |

Render finals into the project's `output-renders/`. Never commit rendered media. Nothing is published without the owner's review.

## Set up or check a machine

- Linux/macOS: `bash <skill base directory>/scripts/setup-unix.sh` (add `--check` to only report).
- Windows: `powershell -ExecutionPolicy Bypass -File <skill base directory>\scripts\setup-windows.ps1` (add `-Check`).
- lemo-opuscar is separate: `sh <skills>/lemo-opuscar/scripts/setup.sh deps voice music` (Git Bash on Windows).
- `TOMORROW.md` is the step-by-step checklist, including the manual Blender step.

Report each failed check by name; do not install anything the scripts do not install without asking.

---
name: librosa
description: Analyse audio with librosa (Python): tempo, beat times, onsets, spectrograms, loudness, to time video cuts, captions and motion to music or voice. Use when someone asks to beat-sync a video, find the beat or tempo of a track, cut to the music, detect hits or silence, or analyse an audio file for editing. Not for mixing or sound design (use video-sound-design-editor).
---

# librosa

Audio analysis for video timing. Version 1.0+.

## 1. Setup (once per machine)

`bash <skill base directory>/scripts/setup.sh` (Linux/macOS; Windows: `video-stack/scripts/setup-windows.ps1`). Creates `~/.local/opt/librosa/venv`. MP3 and AAC need ffmpeg on `PATH`; WAV and FLAC do not.

## 2. Beat times for a cut sheet

`~/.local/opt/librosa/venv/bin/python <skill base directory>/scripts/beats.py song.mp3 beats.json`

Prints `tempo_bpm`, `beats[]` and `onsets[]` in seconds. Use them as cue times in `scripts-queue/` cue sheets, as `data-start` values in HyperFrames, or as frame numbers (`round(t * fps)`) in Remotion/Manim.

## 3. Rules

- librosa quantises tempo (120 BPM can read 117.45); trust the beat times, not the rounded number. Check a few times against the audio.
- Sparse or ambient audio can return no beats. Fall back to `onsets`, or to the narration's sentence times.
- Beats are the pulse; cut on beats 1 and 3 for calm videos, every beat for fast ones.
- Work on a copy of the audio; never overwrite the source file.

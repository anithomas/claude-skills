#!/usr/bin/env python3
"""Beat and onset times for a track, as JSON, for cue sheets and beat-synced cuts.
Usage: python beats.py audio.(wav|mp3|flac) [out.json]
Prints {"duration", "tempo_bpm", "beats": [s...], "onsets": [s...]}; times in seconds."""
import json, sys, warnings
import numpy as np
import librosa

warnings.filterwarnings("ignore")
if len(sys.argv) < 2:
    sys.exit(__doc__)
y, sr = librosa.load(sys.argv[1], sr=None, mono=True)
env = librosa.onset.onset_strength(y=y, sr=sr)
tempo, beats = librosa.beat.beat_track(onset_envelope=env, sr=sr, units="time")
onsets = librosa.onset.onset_detect(onset_envelope=env, sr=sr, units="time")
out = {
    "duration": round(float(librosa.get_duration(y=y, sr=sr)), 3),
    "tempo_bpm": round(float(np.atleast_1d(tempo)[0]), 2),
    "beats": [round(float(t), 3) for t in beats],
    "onsets": [round(float(t), 3) for t in onsets],
}
text = json.dumps(out)
if len(sys.argv) > 2:
    open(sys.argv[2], "w").write(text)
print(text)

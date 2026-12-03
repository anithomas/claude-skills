# Run on your computer (Windows), in order

You only need this once. About 20-40 minutes, mostly downloads.

1. **Get the skills** (PowerShell):
   - First time: `git clone https://github.com/anithomas/claude-skills $HOME\.claude\skills`
   - Already cloned: `git -C $HOME\.claude\skills pull`
2. **Install everything**: `powershell -ExecutionPolicy Bypass -File $HOME\.claude\skills\video-stack\scripts\setup-windows.ps1`
   Accept the Windows prompts (winget installs Git, Node, uv, ffmpeg, Blender, MiKTeX). Add `-NoLatex` to skip MiKTeX (only MathTex needs it).
3. **Close PowerShell, open a NEW one**, then verify: `powershell -ExecutionPolicy Bypass -File $HOME\.claude\skills\video-stack\scripts\setup-windows.ps1 -Check`. Every line should say `[ok]`.
4. **Blender (manual, 1 minute):** open Blender > Edit > Preferences > Add-ons > enable **Interface: MCP for Blender**. In the 3D viewport press **N** > **MCP for Blender** > **Connect to MCP server**. Leave the telemetry/consent box OFF.
5. **lemo-opuscar voice and music** (Git Bash): `sh ~/.claude/skills/lemo-opuscar/scripts/setup.sh deps voice music` (needs ffmpeg 7+ from step 2).
6. **ftf-video-engine**: in the repo, `git pull`, then `uv pip install -r requirements.txt` (adds Manim and librosa to its Python).
7. **Restart Claude Code**, then try: "Check the Blender scene", "Render a Manim MathTex test", "Get the beats of <song>.mp3".

## If something fails
- Command not found right after install: open a new terminal (PATH refresh).
- `winget` missing: update "App Installer" in the Microsoft Store.
- Blender not connecting: the addon must be enabled and **Connect** clicked each time Blender starts.

## Still needs you (not scriptable)
- ElevenLabs: reconnect the connector in claude.ai settings with full permissions (the usage call was refused).
- Descript editing tools were not available to Claude; use HyperFrames/ffmpeg/Remotion for edits.
- Remotion: free for individuals/small teams, check the licence for commercial use (`video-shotcraft/NOTICE.md`).

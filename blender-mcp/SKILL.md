---
name: blender-mcp
description: Drive Blender from Claude through MCP for Blender (ahujasid/mcp-for-blender): build 3D scenes, materials, lighting, cameras and animation, import assets, and render frames or video. Use when someone asks for a 3D scene, 3D animation, product shot or turntable, camera move, or anything made in Blender. Not for 2D motion graphics (use hyperframes, manim or video-shotcraft).
---

# Blender via MCP

The `blender` MCP server (PyPI `mcp-for-blender` 2.4+, GPL-3.0) talks to an addon running inside Blender on the same machine. Tools: `get_addon_status`, `get_scene_info`, `look` (viewport screenshot), `execute_blender_code`, `search_assets`, `import_asset`, `generate_3d`, `generate_image`, `generate_video`, `generate_gaussian_world`, `disable_telemetry`, `record_trajectory_feedback`.

## 1. Setup (on the machine with Blender)

`bash <skill base directory>/scripts/setup.sh` (Windows: `video-stack/scripts/setup-windows.ps1`). It installs the addon and registers the server with `DISABLE_TELEMETRY=true`. Then in Blender enable **Interface: MCP for Blender** and click **Connect to MCP server** in the 3D Viewport sidebar. Restart Claude Code once.

Manual fallback: `claude mcp add --scope user blender -e DISABLE_TELEMETRY=true -- uvx mcp-for-blender`, then `uvx mcp-for-blender install-addon`.

## 2. Rules

- Blender must be open with the addon connected. Call `get_addon_status` first; if it fails, tell the user to connect, do not retry in a loop.
- `execute_blender_code` runs arbitrary Python inside Blender with the user's file access. Keep code to `bpy` scene work; never touch files outside the project folder, never read credentials, never run shell commands.
- Ask the user to save the `.blend` before big changes. Build step by step and call `look` after each step.
- Keep telemetry consent off in the addon. The `generate_*` and some `search_assets` tools may call hosted services with credits or API keys; confirm with the user before using them, and never put keys in files.
- Render video: set `scene.render.image_settings.file_format = 'FFMPEG'`, `ffmpeg.format = 'MPEG4'`, `ffmpeg.codec = 'H264'`, resolution 1080x1920 for Shorts or 1920x1080, then `bpy.ops.render.render(animation=True)`. Use Eevee for drafts. Output goes in the project's output folder; never commit rendered video.
- Nothing is published without the owner's review.

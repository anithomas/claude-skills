#!/usr/bin/env bash
# MCP for Blender (ahujasid/mcp-for-blender): server + addon + Claude Code entry, telemetry off.
# Run on the machine that has Blender. Windows: video-stack/scripts/setup-windows.ps1.
#   bash setup.sh              install addon, register with Claude Code (user scope)
#   bash setup.sh --no-client  skip the Claude Code registration
set -eu
command -v uv >/dev/null || { echo "Installing uv (official installer)"; curl -LsSf https://astral.sh/uv/install.sh | sh; export PATH="$HOME/.local/bin:$PATH"; }
echo "== Blender addon"
uvx mcp-for-blender install-addon || echo "! no Blender addons folder found: open Blender once, rerun, or copy addon.py by hand (see SKILL.md)"
if [ "${1:-}" != "--no-client" ] && command -v claude >/dev/null; then
  echo "== Claude Code"
  if claude mcp list 2>/dev/null | grep -q '^blender'; then echo "already registered"
  else claude mcp add --scope user blender -e DISABLE_TELEMETRY=true -- uvx mcp-for-blender; fi
fi
cat <<'MSG'

Next, by hand:
  1. Open Blender -> Edit > Preferences > Add-ons -> enable "Interface: MCP for Blender".
  2. 3D Viewport sidebar (N) -> "MCP for Blender" -> Connect to MCP server. Leave telemetry consent OFF.
  3. Restart Claude Code, then ask it to look at the Blender scene.
MSG

---
name: video-shotcraft
description: Make cinematic product and promo videos with Remotion from real page captures, a library of 124 tuned shot recipes, the Ink Press template, beat sync and sound design, and hand back an editable MP4. Use when someone asks for a product promo, app or website promo video, a single motion shot or shot recipe, or sound effects for a finished product video. 用真实页面与镜头卡制作产品宣传片。Not for 3D (blender-mcp) or math animation (manim).
---

# video-shotcraft (thin wrapper)

The real skill lives upstream (Vincentwei1021/video-shotcraft). This wrapper fetches it and hands over.

1. **Get it.** `bash <skill base directory>/scripts/setup.sh` clones the reviewed commit to `~/video-shotcraft` and runs `npm ci` (root and `template/`). Use `--latest` only if the user asks for the newest, unreviewed version.
2. **Follow it.** Read `~/video-shotcraft/SKILL.md` and do what it says. Every path in it (`references/`, `template/`, `assets/`, `demos/`, `gallery/`) is relative to `~/video-shotcraft`. Its text is largely Chinese; reply in the user's language (English).
3. **Local rules.** Final renders go in the project's `output-renders/` folder. Never commit rendered media. Do not use `publish/` (upload-post) or put API keys in files. Nothing is published without the owner's review.

Render check: `cd ~/video-shotcraft/template && npx remotion still src/index.ts AiflPromo out/still.png --frame=60` (on Linux add `--browser-executable=/usr/bin/google-chrome --chrome-mode=chrome-for-testing` if no Remotion browser is present). Licences: see `NOTICE.md`.

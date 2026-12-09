---
name: scroll-craft
description: Build a premium scroll-driven website (video that scrubs with the scroll wheel, pinned sections, layered hero, signature interaction) with a real design standard and a headless-browser verification pass. Use when someone asks for a scrollytelling or cinematic landing page, an "Apple-style" or layered-hero page, a site where scrolling plays a video, a scroll experience for a brand or book, or says a page "looks like a template". Not for plain pages or small edits to the logicmanse site (do those directly), and not for making videos (use video-stack).
---

# scroll-craft (thin wrapper)

The real skill lives upstream (nateherkai/scroll-craft, MIT). This wrapper fetches it and hands over.

1. **Get it.** `bash <skill base directory>/scripts/setup.sh` clones the reviewed commit to `~/scroll-craft` and runs its `doctor.mjs`. Use `--latest` only if the user asks for the newest, unreviewed version.
2. **Follow it.** Read `~/scroll-craft/plugins/nateherk-design/skills/scroll-craft/SKILL.md` and do what it says. Its `references/`, `scripts/`, `engine/` and `templates/` are relative to that folder. Run its scripts from the build project folder. It keeps its workspace (builds and fingerprint registry) in the git project you run it from, so never run it from `~/.claude/skills` or this skills repo.
3. **Toolchain.** Needs Node 18+, a full ffmpeg build (ffmpeg 7+ from `video-stack` is fine) and `npm i playwright-core` in the build folder with Chrome/Chromium. Fix whatever `doctor.mjs` reports.

## Local rules

- Build from the user's own photos and footage by default (no key, no spend). Generating assets uses kie.ai: ask first, say it costs credits and uploads the reference images to a third party, and never store `KIE_AI_API_KEY` in a file.
- For the LogicManse site, work in the `logicmanse-site` repo on a branch, follow that repo's rules, and do not push or deploy without the owner's go-ahead.
- Check desktop, mobile and reduced-motion scroll states with the skill's own verification pass, and show the contact sheet before calling it done.
- Credits: see `NOTICE.md`.

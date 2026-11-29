# logicmanse-promo-video

Builds and publishes LogicManse Publications marketing videos end to end, from source assets to live posts on all five social networks. The full rules are in [`SKILL.md`](SKILL.md). This page summarises what the skill can do, what it needs, and what it produces.

## What it can do

| Capability | Where in SKILL.md |
|---|---|
| Book promo videos, long-form and Shorts/Reels, for any title (coloring, activity, workbooks, log books, cook books) | §1–§9 |
| Timed cue sheets and beat structure (hook, montage, climax, CTA) built from real asset files | §2–§3 |
| HyperFrames render (1080x1920 or 16:9), ElevenLabs voiceover retimed to word timestamps | §9 |
| Free thumbnails from existing art with Pillow (vidIQ thumbnails only on request) | §4 |
| FTF cook book cinematic recipe videos (Ken Burns on the feature photos, Indian-accented voiceover) | §14 |
| Free-tools-first rule: HyperFrames + ffmpeg, vidIQ credits only when stills cannot carry a shot | §15 |
| **Narrated story videos** (animal and fable stories) with vidIQ image-to-video scenes, karaoke captions and story cues | §19 |
| **Story to Leia ending**: storybook page-turn bridge, then a two-zone CTA where Leia is never covered | §19 |
| Timestamped deliverables and social compression | §10, `scripts/stamp.py`, `scripts/compress_social.sh` |
| Public media links through the Google Drive sync folder (no browser) | §9 step 8 |
| Metricool scheduling to Facebook, Instagram, TikTok, YouTube and Pinterest, one post per network, AI flags on | §11 |
| Verified CTA links to the title's own logicmanse.ca page | §12 |
| Hashtag sets (5 per post) and engagement prompts | §13 |
| Post inventory with duplicate protection, gap checks and backfill | §16, §18, `scripts/inventory.py` |
| Daily 4 AM social status report | §17 |

## Inputs

- **Title assets** on OneDrive: `C:\Users\aniph\OneDrive\claude\...` (cover art, mockups, interior pages, AI feature photos, real Leia photos). Never pulled from Google Drive.
- **Script or voiceover**: a written script for ElevenLabs, or a supplied voiceover and music bed (story videos).
- **Book page URL** on logicmanse.ca, verified live before posting (§12).
- **Connectors**: Metricool (brand `Logicmanse Publications`), ElevenLabs, vidIQ (story scenes, optional for promos), Google Drive (file ids and permission checks only).
- **Local tools**: ffmpeg, Node + Playwright or HyperFrames, Python 3 with Pillow.
- **Ani's approval**: a review of the stills, draft and final render, and an explicit OK before anything is posted.

## Outputs

- **Videos**: the 1080p master (16:9 and/or 1080x1920), a compressed social copy, and for story videos the 16:9 YouTube cut plus a vertical cut for Reels, TikTok and Pinterest.
- **Stills**: thumbnail (1280x720 and/or 1080x1920) and review stills sheets.
- **Docs**: cue sheets (JSON) and a social copy file (`<name>-social-copy_<stamp>.md`) with the title, caption, hashtags and link for each platform.
- **Files**: every deliverable stamped `<name>_YYYY-MM-DD_HHMM.<ext>` in `<Title>\Output\`, and copied to `H:\My Drive\Social Posts\<theme>\` for public links.
- **Posts**: one scheduled Metricool post per network, AI-content flags set, YouTube made-for-kids set correctly, Pinterest pin on the title's board.
- **Ledger**: a row per network in `LogicManse Social Inventory\social-inventory.json`, plus a report of the public post URLs.

## Scripts

| Script | Use |
|---|---|
| `scripts/stamp.py FILE... [--dest DIR]` | Copy files to local-time stamped names (idempotent). |
| `scripts/compress_social.sh IN OUT` | crf 27 H.264 copy for Drive or Metricool upload. |
| `scripts/inventory.py check / upsert / render / gaps` | Duplicate check before scheduling, record after, list missing networks. |

## Related code

- Story video engine and reusable Leia ending: `anithomas/ftf-video-engine`, `stories/<story>/` (template in `stories/three-berries/cta/`).
- Companion skills: `hyperframes`, `video-sound-design-editor`, `cook`, `cinematic`.

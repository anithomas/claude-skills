---
name: logicmanse-promo-video
description: Use when building and publishing a LogicManse Publications promo/marketing video (any title, long-form or Shorts) end to end: cue sheet, HyperFrames render, ElevenLabs voiceover, thumbnail, Drive link, Metricool post to all networks.
---
# LogicManse Promo Video Production

Use this whenever asked to build a promotional video (YouTube, Shorts, Reels, TikTok) for a LogicManse Publications title — coloring books, activity books, workbooks, log books, etc.

## 1. Find the title's asset folder first
LogicManse titles live under `C:\Users\aniph\OneDrive\claude\Low Content Multi books\<Title>\` (check memory/project notes for the exact path — paths have moved before). Look for a pre-organized assets folder (e.g. `Google_Vids_Assets/`) with scene-numbered subfolders matching an existing script/strategy doc — these are pre-vetted, people-free, rights-clear assets. Always build the cue sheet FROM these real files. If the folder isn't connected yet, call `device_request_folder_access` on the title's root folder (not just a subfolder) before doing anything else. If no asset folder exists at all, say so before inventing filenames — never fabricate asset paths.

## 2. Get a beat structure to adapt
Either take an existing blueprint/script (e.g. from vidIQ) as the structural starting point (hook/intro/problem/exploration/climax/conclusion/CTA beats with timings), or build the same beat shape from scratch. Flag immediately if the source blueprint's tone doesn't fit the title — e.g. a generic "24 HOURS / shock challenge" blueprint reused for a children's book needs rewriting to a warm, family-friendly tone, not the original's extreme-challenge framing. Don't silently keep a mismatched tone.

## 3. Build cue sheets — long-form AND Shorts, every time
Produce both: a long-form cut (full beat structure, ~4 min typical) and a ~45–60s Shorts/Reels cut (Hook + condensed montage + Climax + CTA only), as separate timed JSON files. Each beat references real asset filenames relative to the asset folder, plus on-screen text, VO line, and a sound cue (whoosh/texture/riser/music passes — match the project's existing sound-design convention if one is documented, e.g. the `video-sound-design-editor` skill's three-pass levels). Mark any beat that needs footage not yet in the asset pack with a `needs_filming` note instead of inventing it.

## 4. Build thumbnails from existing art — free by default
Pick a clean, text-free piece of existing cover/character art from the asset folder (not a cover image that already has baked-in title text). Use Python/PIL locally: crop to 1280x720 (long-form) and 1080x1920 (Shorts/cover frame), overlay bold high-contrast caption text (a bold Google-fonts family like Poppins-Bold; white fill + black stroke; an optional solid color bar for a secondary line). This costs nothing. Only call vidIQ's `vidiq_generate_thumbnail` (22 credits/call) if the user explicitly asks for AI-generated thumbnail options — check `vidiq_balance` first and report the cost before spending it.

## 5. Make the CTA earn its place
Before defaulting to generic "like and subscribe," check the title's project folder for a strategy/roadmap doc (e.g. a `*_Series_Strategy.md` file). If there's a real open go/no-go decision about a future title, turn the CTA into a simple A/B comment poll on that real decision ("more of X" vs "a new Y") — it drives engagement AND gives the user genuine market signal instead of noise. Only fall back to a generic CTA when no such real decision exists to tie into.

## 6. Save everything to the title's Output folder, not just chat
After sending each deliverable to the user via SendUserFile, also commit it into the title's own `Output/` subfolder on their OneDrive (via the device bridge's file-commit tool). Deliverables that only exist as chat attachments aren't done.

## 7. Pushing a concept into vidIQ
vidIQ's shared "blueprint" pages (vidiq.com/blueprint/...) are read-only snapshots — no edit UI on the page, and no MCP/API tool to modify one in place. To get a finished concept into the user's vidIQ account, use the vidIQ script-generation tool with the full title/concept/research reflecting everything built above. Check the vidIQ credit balance first and mention the cost (roughly 1 credit per minute of script) since this spends real account credits — the user's own request to "push this to vidIQ" counts as approval for that spend, but still report the balance and cost.

## 8. Keep repos and local-only projects separate
If the active project has its own git repo (e.g. `ftf-video-engine` for the FTF recipe-book videos), commit and push cue sheets/scripts there per that project's own CLAUDE.md conventions. Titles without a repo (e.g. the Leia coloring book) are OneDrive-local-only — don't mix the two: never push a different title's output into an unrelated project's repo, and don't assume every LogicManse title has or needs a repo.

## 9. End-to-end pipeline (proven on the Leia Coloring Book Short, Nov 2026)
Run these in order; each step is idempotent (skip if its output already exists).
1. **Assets + cue sheet** (sections 1-5). Keep the VO script short: a ~25-30s Short needs about 60-70 words.
2. **Build in HyperFrames** (`hyperframes` skill): project at `<Title>\Output\hf-shorts\`, 1080x1920, GSAP paused timeline registered as `window.__timelines["main"]`. Hook = real photo of the subject first, then the art. Music bed at volume 0.15 under the voiceover.
3. **Voiceover from ElevenLabs** (not local Kokoro; Ani rejected that voice as dull). Tools: `creative_list_voices` then `creative_generate_speech`, model `eleven_v4`. Default voice: **Liz, voice_id `1Hdh5sdoicm1xyz0gQhD`** (young, cheerful, social-media). Backup: Mira `rdEyNni8e60Jlx1RsV9N`. Write the script with punctuation and a leading `[cheerful]` tag. Costs about 350 credits per take, so generate one take per voice. Fetch the mp3 with `creative_get_generations` (signed URL, expires), convert to wav with ffmpeg, then run `npx hyperframes transcribe` for word times and **retime scenes to the words** (ElevenLabs reads faster than Kokoro; the Leia VO was 25s vs 31s).
4. **Render**: `npx hyperframes check` (density/sub-composition warnings are cosmetic; a `check_runtime_failure: Page crashed` finding did not stop the render), then `npx hyperframes render -o <name>.mp4 > render.log 2>&1` in the background. Never pipe render into `tail` (it hides progress) and give it up to ~65 min: the Renovation Short (Nov 28 2026) sat at "Checking browser..." while capturing, hit one `Page.captureScreenshot timed out` (diagnostics in `%TEMP%\hf-render-*\capture-attempt-0\worker-*\diagnostics`), retried and finished in 61 min. Progress = count of `%TEMP%\hf-render-*\captured-frames\*.jpg` vs duration x 30.
   - Dec 19 2026 (Rental January Short): `check` hung for over 10 min with about 1 GB RAM free, so wrap it as `timeout 180 npx hyperframes check` and go on to the render (about 3.5 min). Look at a one-frame-per-second sheet before delivering. Log-book pages shown full width must not be zoomed past 1.02, or columns get cut off; fill them with sample handwriting (`build_pages.py` in `Rental Log\3_MARKETING\January_Short_v1_2026-12-19\`) and label it "sample entries". Give dark covers a cream border on dark backgrounds.
5. **Timestamp every deliverable** (section 10) and save to `<Title>\Output\`.
6. **Thumbnail** (section 4) with the real photo inset. Save a stamped copy.
7. **Compress for social**: `scripts/compress_social.sh` (target under 10 MB; Chrome upload limit is 10 MB and `SendUserFile` rejects ~30 MB).
8. **Drive upload via the local sync folder (no browser).** Google Drive for Desktop is installed: `H:\My Drive\` is the LogicManse Google account (G: is the hotmail account; do not use it). Copy the stamped social MP4 and thumbnail with plain `cp` into the **theme subfolder** of `H:\My Drive\Social Posts\`: `Leia Books\` (Leia titles), `Cook Books\` (FTF recipe book and other cooking titles), `Low Content Books\` (log books, planners, everything else). Create a new theme folder if a new theme appears, and add it to this list. The parent folder `Social Posts` (id `1f7cgGkQARm6R1QMMdyvZ_DEfbR3XNNWE`) is shared as **Anyone with the link, Viewer** (already done), so every subfolder and file inherits public access (the Drive connector's `share_file` only supports users/groups, so this one-time share is manual). Then find each file's id with the Drive connector `search_files` (title contains the stamped name; wait up to a minute for sync) and confirm `get_file_permissions` shows `type: anyone`. Media URL = `https://drive.google.com/file/d/<id>/view?usp=sharing`. Never automate the Drive web UI in Chrome (froze every time).
9. **Publish via Metricool** (section 11). Run the inventory duplicate check first and record every post after (section 16).
10. **Report**: send the public URLs of each network post, and the stamped file paths. Confirm the inventory shows all 4 Metricool networks for the asset (`inventory.py gaps`).

**Folders since the Nov 28 2026 cleanup:** titles have `1_FINAL_UPLOADED`, `2_SOURCE` and `3_MARKETING`, with no `Output` folder. Save a new Short in `3_MARKETING\<Name>_Short_v1_<date>\`. Normalise the master to about -14 LUFS (`loudnorm=I=-14:TP=-1.5:LRA=7`); HyperFrames renders came out near -19. Crayon-colour effect for black-and-white pages: `Kindergarten Education Workbook\3_MARKETING\Seven_Lands_Short_v1_2026-12-12\build_pages.py`.

## 10. Timestamped files
Every deliverable (final video, social copy, thumbnail, voiceover, cue sheets) gets a local-time stamp: `<name>_YYYY-MM-DD_HHMM.<ext>`. Use `scripts/stamp.py FILE...` (copies; originals stay, so existing Drive/Metricool links keep working). Never overwrite an earlier stamped file; a re-render gets a new stamp.

## 11. Metricool posting rules (brand `Logicmanse Publications`, blogId 7582300, timezone America/New_York)
> **Check before scheduling (Dec 12 2026):** Metricool returned "You have reached your Metricool account limit" on the Dec 8 posts, and the video repo records that Ani stopped using it on Dec 9 (`docs/branding/learning-log.md`, `kids-story-studio` stage 10). The weekly promo task still names Metricool. Until Ani settles it, deliver the files and captions and hold the posts.
- Call `getBrandSettings` first for blogId and timezone. Networks: facebook, tiktok, youtube and pinterest (account `logicmanse`). Every promo goes to all four. **Never schedule an Instagram post in Metricool** (Ani's rule, 2026-12-02): the Facebook Page is linked to Instagram, so posting to both put every video on Instagram twice. Post to Facebook only; the link carries it to Instagram. This overrides every Instagram instruction below. The Instagram copy takes Facebook's video and caption.
- **Pinterest**: one video pin per post. `pinterestData = {boardId: "<exact board name>", pinTitle (<=100 chars, keyword-first, e.g. "Crispy Masala Dosa Recipe | Kerala Breakfast"), pinLink: <the verified book page URL from section 12>, isAiGenerated: true}`; set `videoThumbnailUrl` to the thumbnail Drive link. Caption = keyword-rich 2-3 sentences + the URL + 3-5 hashtags. Metricool resolves an exact board name to its id. Board by theme (live list: `curl -sL -A "Mozilla/5.0" https://ca.pinterest.com/logicmanse/ | grep -oE '"url":"/logicmanse/[^"]+/"' | sort -u`):
  - Leia Coloring Book: `Leia the Superhero Dog` (also fits `Dog Coloring Pages`, `Printable Kids Activities`)
  - Family Table Favorites (any volume): `Family Table Favorites - East/West Recipes`
  - Mediterranean cook book: `Mediterranean Recipes`
  - Heart Health Monitor Log: `Heart Health & Caregiving` (also `Medical Log Printables`)
  - Rental Log: `Landlord & Rental Printables` (also `Property Management Printables`)
  - Renovation Repair Log: `Home Renovation & Repair Printables`
  - Kindergarten Education Workbook: `Kindergarten Learning Printables` (also `Printable Kids Activities`)
  Never use the `Social` board for promos. There is no Pinterest connector and Metricool can't create boards: for a new title with no fitting board, create one in Claude in Chrome (ca.pinterest.com/logicmanse/_saved/ → Create → Board → name → Enter → Done), check the board URL returns 200, then add it to this list. Pinterest ignores `videoThumbnailUrl`, so leave it out of pin-only posts.
- `media` = the public Drive link (Metricool imports it). `videoThumbnailUrl` = the thumbnail's Drive link (Instagram/Facebook/YouTube; TikTok only on Business accounts).
- `facebookData.type = REEL`, `youtubeData` = `{type: "short", title (<100 chars), madeForKids (see below), privacy: "public", category, tags}`, `tiktokData.privacyOption = PUBLIC_TO_EVERYONE`.
- **Always set the AI-content flags to true** (Ani's standing rule; his VO and art are AI): `youtubeData.isAiGeneratedContent`, `tiktokData.isAigc`, `pinterestData.isAiGenerated`. They can't be edited after publishing.
- "Post now": Metricool rejects past times, so schedule 5-8 minutes ahead of the current America/New_York time (note: DST ended Nov 1, offset is -05:00). Confirm with `getScheduledPosts` that each network reads `PUBLISHED` and report the `publicUrl`s.
- Post text: hook line, what's inside, buy link, the A/B poll, hashtags. Do not claim anything the book doesn't contain.
- Don't automate Instagram/TikTok cover edits afterward: not possible from the web or Metricool once published.
- **One `createScheduledPost` per network** (not one post with all providers) so each gets its own caption, link treatment and hashtag set. Save all the captions first as a stamped `<name>-social-copy_<stamp>.md` next to the video.
- `youtubeData`: set `category` (`HOWTO_STYLE` for recipes, `EDUCATION` for workbooks, `ENTERTAINMENT` for coloring/activity books) and 8-10 `tags` (topic, title, `logicmanse`, `shorts`). `madeForKids: false` for cook books, log books and **the narrated Leia story videos**, which are for all ages (Ani, 2026-12-05): keep their titles, descriptions, tags and hashtags free of "for kids", "kids story" and age ranges. Other Leia book promos keep `madeForKids: true` unless Ani says otherwise. Shorts titles end with `#shorts`; a story's wide film goes up as a regular video (`type: "video"`), not a Short. On TikTok set `title` and `commercialContentOwnBrand: true` (we promote our own book).

## 12. CTA site link: verify before every post
The CTA must point to the title's own page on logicmanse.ca, never a guess.
1. Find the slug from the live books index: `curl -sL https://www.logicmanse.ca/books/ | grep -oE 'href="/books/[^"]+"'`.
2. Confirm the page returns 200 and its `<title>` names the book: `curl -s -o /dev/null -w '%{http_code}' <url>`. Pull the real facts (recipe/page counts, formats, Etsy/Amazon buttons) from the page text for the caption.
3. Known pages: Leia `https://www.logicmanse.ca/books/leia-coloring-book/`; Family Table Favorites Vol. 1 `https://www.logicmanse.ca/books/family-table-favorites-vol1/` (72 recipes, 15 sections, 158 pages, Etsy PDF + Amazon paperback). Renovation & Repair Record Book `renovation-repair-record-book` (8.5x11, 108 pages, undated, up to 4 properties x 5 projects, free 18-tab digital tracker, Etsy PDF + Amazon paperback). Other book pages: `heart-health-log-book` (index now also lists `heart-health-library`), `rental-property-record-book`, `leias-adventures`. Kindergarten Education Workbook `leia-kindergarten-workbook` (live, checked Dec 12 2026; 110 pages, ages 4-6, 7 lands, free printables, Etsy PDF + Amazon paperback). The books index does not list every page, so also check `https://www.logicmanse.ca/sitemap.xml`. If a title has no page yet, stop and tell Ani instead of linking the home page.
4. Link treatment: Facebook and YouTube get the full clickable `https://` URL. Instagram and TikTok captions don't make links clickable, so write `👉 Link in bio: logicmanse.ca/books/<slug>`. Put the same URL in the video's end card text when it fits.
5. For a recipe video, name the recipe's page numbers in the book (from `book_data.json`), e.g. "Full recipe on pages 18-19".

## 13. Hashtags
- **Count**: 5 per post on every network (Instagram now caps at 5; 3-5 performs best on TikTok, Facebook and YouTube). Put them on the last line of the caption.
- **Mix**: 1 dish or subject tag + 1 cuisine/region tag + 1 broad category tag + 1 product tag + 1 audience/format tag. Examples:
  - Cook books: `#MasalaDosa #KeralaFood #SouthIndianFood #Cookbook #FamilyRecipes` (TikTok swaps the last for `#recipe`; YouTube swaps it for `#Shorts`).
  - Leia/children's: `#ColoringBook #KidsActivities #DogLovers #ScreenFreeFun #KidsBooks`.
  - Log books/planners: `#HealthTracker #LogBook #Planner #Organization #SelfCare` (adjust to the book).
- CamelCase on Facebook/YouTube for readability; lowercase is fine on Instagram/TikTok.
- No banned or spammy tags (`#follow4follow`, `#like4like`), no tag unrelated to the video, no brand tags of other companies.
- End with an engagement prompt before the hashtags (an A/B choice tied to real next content, e.g. "Comment 🥥 for coconut chutney or 🍲 for chicken stew & appam", only naming recipes that are in the book).

## 14. Cook book (FTF) cinematic recipe videos (proven on Masala Dosa, Nov 2026)
- Source data: `Cook Book Digital Product\Family Table Favorites HQ\01_Volume_1\Layout\book_data.json` (ingredients, steps, pages); hero photo from `01_Volume_1\Source_Photos\reference_imagineart_pics\`. Project lives at `04_Marketing\Social_Media\<Recipe>_Test\hf-<recipe>\`.
- **No real people's faces.** Ani rejected stock clips showing faces. Default (free, section 15): Ken Burns / macro push-ins on the existing AI feature photos, built in HyperFrames, finished with ffmpeg. Paid fallback only if the free version can't carry the shot (section 15): faceless AI clips via vidIQ `vidiq_generate_video`, model `seedance-2-fast`, 720p, 9:16, 4s (120 credits each). Prompt pattern: "Cinematic vertical food film, macro close-up of <step>, warm golden window light, shallow depth of field, slow push-in. No people, no faces, no hands, no text." One clip per recipe step (soak, temper, masala, pour, fold, plated beauty shot); about 5-6 clips is ~600-720 credits, so state the total before submitting. Stretch a 4s clip to a 7s line with `data-playback-rate` (~0.56).
- Narration: Indian-accented voice **Dhara `ZbxPfVOKktgkLqi5LCBx`** (eleven_v4, `[warm]` tag), ~75 words for ~30s. If the API generation reports `failed`, Ani can download the take from the ElevenLabs flow page (saved as `New tts node.mp3` in Downloads).
- Music: use a free cozy track from `logicmanse-video-exports\assets\audio\music` (or `media-use` resolve) first; `vidiq_generate_music` (25 credits) only if nothing fits, e.g. "warm cheerful cooking-show music, acoustic guitar and ukulele, hand percussion, bansuri flute, 100 bpm, instrumental", volume 0.22 under the VO.
- Film look: warm soft-light gradient, vignette, animated SVG grain, 190px letterbox bars, slow push-in on every clip, word-timed captions. End card over the plated beauty shot: book name, recipe pages, then post with the section 12 link.
- HyperFrames gotcha: never nest a timed `<video>` inside a timed wrapper (check error `video_nested_in_timed_element`); give the `<video>` itself `class="clip scene"` with `width/height:100%; object-fit:cover`.

Interior page visuals for log books: render pages from the title's DIGITAL PDF with PyMuPDF (`page.get_pixmap(dpi=150)`) and crop the front cover from the wrap cover PDF (right half after the spine); both are free, text-accurate assets.

## 15. Make videos with free tools first: HyperFrames + ffmpeg (Ani's rule, Nov 2026)
vidIQ generation costs real credits (120 per 4s clip, 25 per music track). Default to the free stack and use vidIQ only when it genuinely can't do the job.
- **Free stack (default).** Visuals from assets we already own: book cover and 3D mockups, interior spreads, the AI feature photos (`logicmanse-video-exports\assets\photos`, `assets\book-mockups`), real photos for Leia. Build in HyperFrames: GSAP slow push-ins / Ken Burns / parallax, crossfades, masks, steam or particle overlays, word-timed captions, film look (grade, vignette, grain, letterbox). ElevenLabs voiceover stays (one take). Music from `assets\audio\music`.
- **ffmpeg does the finishing and the glue**: trim and speed (`setpts`/`atempo`), crop/scale to 1080x1920 (`scale=...:force_original_aspect_ratio=increase,crop=1080:1920`), cut a thumbnail frame (`-ss <t> -frames:v 1`), mix and loudness-normalise audio (`amix`, `loudnorm`), concat, and compress for social (`libx264 -crf 26`, under 10 MB, `scripts/compress_social.sh`). Pillow for stills and thumbnails. All of it runs locally for $0.
- **When vidIQ is allowed:** only if a shot needs real motion that stills + HyperFrames cannot fake (e.g. pouring batter, steam, a hero food shot) or Ani asks for it. Then: run `vidiq_balance`, state the credit cost in one line, generate the fewest clips (usually the hook and one hero shot; reuse them), and do not generate music if a library track fits. Never spend credits just because it is easier.
- Never fall back to stock footage with people's faces (Ani rejected it).
- Record in the cue sheet which shots were free and which used credits, so cost is visible.

## 16. Post inventory and duplicate protection (set up Nov 2 2026)
One ledger tracks every post on every network so nothing is posted twice and nothing is missing.
- Location: `C:\Users\aniph\OneDrive\claude\LogicManse Social Inventory\` (`social-inventory.json` is the source of truth; `.md` and `.csv` are generated; daily reports in `reports\`). One row per (`asset_key`, network). `asset_key` = `<title-slug>-<YYYY-MM-DD>`; pins re-using an older asset use `backfill-<name>`; hand-posted pre-Metricool items use `legacy-...`.
- Tool: `python ~/.claude/skills/logicmanse-promo-video/scripts/inventory.py` with `check ASSET_KEY NETWORK` (exit 1 = already posted/scheduled: do NOT schedule again), `upsert '<json row>'`, `render`, `gaps` (assets missing a network; image posts only need Facebook and Pinterest).
- **Before scheduling any post:** `check` each network. **Right after scheduling:** `upsert` the row (status SCHEDULED, metricool_id, when, board, ai_flag, drive_file). The 4 AM report flips rows to PUBLISHED and fills the URLs.
- A new promo is complete only when `gaps` shows nothing for it: Facebook, TikTok, YouTube and Pinterest all live or scheduled (image posts: Facebook, Pinterest). Instagram is fed by Facebook.
- Metricool is the only way future posts go out. Anything hand-posted gets recorded as `legacy` and, if it is a book promo, gets a Pinterest backfill.

## 17. Daily 4 AM status report (scheduled task `daily-social-status-report`)
Runs every day at about 4 AM (the app must be open or it runs at next launch). It syncs the inventory with Metricool, finds posts made outside Metricool (IG/FB/YouTube/TikTok/Pinterest analytics), flags failures, duplicates, missing networks, wrong boards and AI-flag gaps, checks Google Drive against local stamped files (copies what is missing), pulls analytics per network, lists the next 7 days of scheduled posts, writes `reports\social-status_<date>_0400.md`, emails it to the LogicManse Google account and sends a push notification. It never publishes, edits or deletes posts. Instagram copies that arrive through the Facebook link are expected: do not report them as hand-posted or missing, but do flag two copies of one video. To change the schedule or content use `update_scheduled_task` on that taskId.

## 18. Backfill and sync playbook
- **Backfill Pinterest:** for each book promo asset missing a pin (inventory `gaps`, or a `legacy` post with promo value): copy the stamped file into `H:\My Drive\Social Posts\<theme>\` with `stamp.py --dest`, get its Drive id with `search_files`, schedule one pin per day at 9:00 AM ET on the title's board (section 11), then `upsert` as `backfill-<name>`. Skip personal posts (birthdays, beauty days). Don't burst more than 2 pins a day; Pinterest rewards a steady drip.
- **Drive in sync:** every video/thumbnail used in a post must exist stamped in `Social Posts\<theme>\` and be recorded in the row's `drive_file`.
- Metricool `media` accepts a Drive link or any public URL; a Metricool `static.metricool.com` URL from an earlier post can be reused for a new pin of the same asset.
- Pinterest image pins want portrait art (about 2:3); resize covers with Pillow to 1200 px wide. Video pins accept 9:16 and 1:1.

## 19. Narrated story videos that lead into the Leia books (proven on "The Boy, the Bear and the Three Berries", Nov 2026)
Code: `ftf-video-engine/stories/<story>/` (cook loop + `cinematic` skill). Outputs: OneDrive `claude\leia-stories\<story>\`.
- **Ani's review gates:** key stills, then a draft, then the final render. Each round's feedback is logged in `cook/ROUNDS.md`.
- **Voiceover first.** Transcribe with word timestamps (faster-whisper small; Hugging Face is blocked in the cloud, so fetch the CT2 model from npm). Every beat, mouth movement and caption is timed to the words.
- **vidIQ scenes (Ani chose them for story videos, so section 15's free-first rule doesn't apply here):**
  - Render our own 2D scene, take a *clean* still per beat with `render.mjs --clean --stills`, and avoid frames that are mid-transition, which ghost.
  - Make one image-to-video clip per beat: `minimax-h3`, 768p, 16:9, 4–11 s, about 7.5 credits per second. Prompt pattern: "Hand-drawn 2D animated film in the exact style of the start frame … one action … Keep the characters' designs, colors and proportions exactly as in the start frame. No speech, no narration, no text."
  - Starting from our own frames keeps characters on-model across all 23 clips. A 2.5-minute story is about 23 clips and about 1,100 credits; test one clip first and state the total before the batch.
  - Limits: 5 open upload links at a time (upload in batches of 5), and about 10 generation jobs at a time.
  - The Default cloud environment allows `mcp.vidiq.com` and `videogen.vidiq.com` (the clip download host).
  - Record every clip (slot, start frame, job, url) in `vidiq/clips.json`.
- **Assembly:**
  - Trim and crop each clip to its slot and hold the last frame if it is short.
  - Render captions and cues as a *transparent* layer (PNG frames to qtrle `.mov`) and overlay it on the clips.
  - Lay the score and voiceover bed underneath, and loudness-normalise once to −16 LUFS.
- **Karaoke captions (Ani asked for these):**
  - Words come from the transcript. A gold pill glides word to word (ease-out over about 0.16 s, slight pop) and spoken words turn gold.
  - The dark text must follow the pill, not the timing, or the next word goes dark before the pill reaches it.
  - Run a ×1.5 word gap and a soft dark band behind the line so it reads over any picture.
- **Story cues (Ani asked for these):**
  - Ink-outlined idea bulbs, hearts, sparkles, berry-share thought bubbles, anger marks, steam, question marks, and +1 / 1 + 1 + 1 counters.
  - Each pops in with an overshoot on the matching spoken word.
  - Place cues from the generated clip frames, not the source stills, because vidIQ moves the camera.
- **Ending order (Ani, 2026-12-04/05): keep the audience.** Story → like/subscribe/comment card with the narrator's line (fades in over the story's last frame) → back to the open book at "The End" → Leia's storybook bridge and two-zone book card → on the YouTube cut only, an end screen in the same scene: Leia's clip shrinks into a 620x349 "watch next" slot, with a 296 px subscribe circle and a second 620x349 slot, for YouTube's own end-screen elements (set in YouTube Studio after upload; Metricool cannot). Engine: `stories/_engine/ending/` with `story.cta` and `story.endscreen`; details in the `kids-story-studio` skill, stage 8.
- **Ending: storybook bridge, then a two-zone CTA (Ani's rule).** Never hard-cut from the story to a promo, and never cover Leia.
  - Cut the story after the last caption and before its fade. That last frame becomes the right page of an open storybook, with "The End" on the left page.
  - The page turns with a paper sound. Its back reads "Loved this story? A real-life animal friend is waiting on the next page…". The new right page is frame 1 of Leia's vidIQ clip, and the camera pushes into it.
  - Leia then gets about 4 s full frame. Her hook text sits in the sky and fades *before* anything moves.
  - Her clip then glides into a framed left zone and keeps playing. The LogicManse card, covers and "Visit logicmanse.ca" button live only in the right zone.
  - Music crossfades 0.8 s into the friends' theme, with a chime when Leia's page lands. Check that the ending's music sits within about 2 dB of the voiced sections.
  - Check a stills sheet across the whole ending for overlaps before rendering.
  - Template and checklist: `ftf-video-engine/stories/three-berries/cta/` (README, `config.js`, `cta.html`, `render-cta.mjs`). A new story only changes `config.js` and the Leia clip.
- **Sizes:** `device_commit_files` takes at most 25 MB per file. Deliver a crf 27–29 copy (about 23 MB for 2.5 minutes at 1080p) and keep the crf 20 master in `build/`.

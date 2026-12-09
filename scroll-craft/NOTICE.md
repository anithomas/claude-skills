# Notice

scroll-craft by Nate Herk (nateherkai), https://github.com/nateherkai/scroll-craft, MIT. Not vendored here: `scripts/setup.sh` fetches the reviewed commit 75d81f7 (2026-09-30) to `~/scroll-craft`.

- Network use in its scripts: only `kie.mjs`, which calls kie.ai (and uploads reference images to kieai.redpandaai.co) when generating assets. It needs `KIE_AI_API_KEY` and costs credits. Building from your own photos and footage uses no network and no key.
- Never put the key in a file that is committed; use an environment variable or an untracked `.env`.

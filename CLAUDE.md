# heap-ntg4: Google Antigravity + react-native

<!-- GENERATED from registry.json by 2-shared/qa-kit/registry.py. Do not edit: change the registry entry. -->

Docs QA harness for CopilotKit + Google Antigravity (react-native): https://docs.copilotkit.ai/react-native/google-antigravity. One route per doc page, doc code verbatim, one clip per page. The goal is to show doc defects; fixes that hide one are banned. Overview: [README.md](README.md).

## Rules

`.qa/` is the vendored copy of the shared tooling and rules (written by the sync script; never edit it here). Only the core is always loaded; open the pack for the job at hand.

@.qa/rules/CORE.md

- Building or changing a page, probing, findings: [.qa/rules/packs/build.md](.qa/rules/packs/build.md)
- Recorder actions, evidence, Notepad note: [.qa/rules/packs/clip.md](.qa/rules/packs/clip.md)
- Narration: [.qa/rules/packs/voice.md](.qa/rules/packs/voice.md)
- Doc drift and versions: [.qa/rules/packs/drift.md](.qa/rules/packs/drift.md)
- Report rows: [.qa/rules/packs/report.md](.qa/rules/packs/report.md)
- Reviewing clips: [.qa/rules/packs/review.md](.qa/rules/packs/review.md)

## This repo

- GitHub: `MMMustafakamran/heap-ntg4` (branch `main`), peer `copilotkit-antigravity-react-native`.
- Ports (never 3000 / 8000):
  - **8150**: Metro bundler
  - **8151**: Copilot Runtime (doc's server.ts)
  - **8152**: Antigravity quickstart agent (backend/main.py)
  - **8153**: per-page Copilot Runtimes (harness-runtime.ts)
  - **8154**: page agents
  - **8155**: page agents
  - **8156**: page agents
  - **8157**: page agents
  - **8158**: page agents
  - **8159**: Gemini key/model pool
  - **8160**: emulator screen mirror (recorder frontendUrl)
- Keys: `GEMINI_API_KEY`, `GEMINI_POOL_KEYS`, `OPENAI_API_KEY`, `CPK_INTELLIGENCE_API_KEY`. Names in `.env.example`; values in gitignored env files locally and GitHub secrets in CI. Never print or commit them.
- Start everything: `bash start-all.sh`. Recorder: `autorecorder/` (`npm run record -- --pages=<id>`, `doctor`); `autorecorder/core/` is generated, never edited here.
- `assignment.json` is the single record per page: status, findings, clip and Loom link, and for a finding clip its doc evidence, Notepad note and level (`finding`).

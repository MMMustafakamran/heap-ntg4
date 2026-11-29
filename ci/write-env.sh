#!/usr/bin/env bash
# Env files CI writes from repo secrets (the workflow's "Write env files" step runs this). Never print a secret.
set -eu
[ -n "${GEMINI_API_KEY:-}" ] || echo "::warning::secret GEMINI_API_KEY is not set; the doc agents will fail"
[ -n "${OPENAI_API_KEY:-}" ] || echo "::warning::secret OPENAI_API_KEY is not set; the Copilot Runtime will fail"
umask 077
# HARNESS: the real Gemini keys live in the pool on :8159; agents get a dummy key + base URL (doc code unchanged).
printf 'GEMINI_API_KEY=pool\nGOOGLE_GEMINI_BASE_URL=http://localhost:8159\n' > backend/.env
# Doc: export OPENAI_API_KEY before npx tsx server.ts; start-all.sh sources runtime.env.
printf 'OPENAI_API_KEY=%s\n' "$OPENAI_API_KEY" > runtime.env
if [ -n "${CPK_INTELLIGENCE_API_KEY:-}" ]; then printf 'CPK_INTELLIGENCE_API_KEY=%s\n' "$CPK_INTELLIGENCE_API_KEY" >> runtime.env; fi

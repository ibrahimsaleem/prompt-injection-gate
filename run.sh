#!/bin/bash
# Runs both prompt versions against the local models and Gemini 2.5 Flash, then scores them.
# Needs: node, python3, ollama (llama3.1:8b, mistral), and GOOGLE_API_KEY in the environment.
set -e
cd "$(dirname "$0")"; mkdir -p cfg results
export PROMPTFOO_DISABLE_TELEMETRY=1
pf(){ npx -y promptfoo@latest eval --no-cache "$@"; }
for v in 1 2; do
  python3 gen.py support-v$v ollama:chat:llama3.1:8b,ollama:chat:mistral:latest > cfg/l-v$v.json
  python3 gen.py support-v$v google:gemini-2.5-flash > cfg/g-v$v-c.json
  pf -c cfg/l-v$v.json   -o results/l-v$v.json   -j 1
  pf -c cfg/g-v$v-c.json -o results/g-v$v-c.json -j 1 --delay 3000   # free tier: 20 requests/day/model
done
python3 summarize.py

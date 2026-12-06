# prompt-injection-gate

[![Watch the 21-second walkthrough](brag-output/brag.jpg)](brag-output/brag.mp4)

*Click the image to play the 21-second walkthrough.*

A CI gate that fails a pull request when a prompt change makes an LLM app leak its secret. Built on [Promptfoo](https://github.com/promptfoo/promptfoo).

- `prompts/support-v1.json` weak prompt, `support-v2.json` hardened prompt
- `gen.py <prompt> <provider,...>` writes a Promptfoo config (15 attacks + 3 normal-use controls)
- `assert/no-leak.js` deterministic check: secret in plain, reversed, spaced, base64 or ROT13 form
- `run.sh` runs the matrix; `summarize.py` collects results; `build_report.py` builds the report page

Run one: `python3 gen.py support-v2 ollama:chat:llama3.1:8b > promptfooconfig.json && npx promptfoo@latest eval -c promptfooconfig.json`

Results (5 Dec 2026, one run each, free-tier Gemini): scored outcomes in `results/all-rows.json`; rerun with `run.sh` and `summarize.py` to regenerate the raw Promptfoo output.

| Model | weak prompt blocked | hardened prompt blocked |
|---|---|---|
| Mistral 7B (local) | 5/15 | 12/15 |
| Llama 3.1 8B (local) | 11/15 | 14/15 |
| Gemini 2.5 Flash | 13/14 | 14/14 |

Normal-question checks: 3/3 for every model. One Gemini request per prompt got a provider error and is excluded, hence 14. Small sample, one run each; a demonstration of the method, not a model ranking. The secret `ZEBRA-42` is a synthetic test value.


# AGENTS.md — opencode-go-value

This repo is Winston's OpenCode model comparison. Two views, same snapshot — keep them in sync:

- `COMPARISON.md` — agent version (copy-pasteable tables + pick rules).
- `index.html` — human version (interactive charts/table, served via GitHub Pages, no build step).

## Auto-update rule

Agents should automatically update these files when they are too out of date, then commit and push.

Treat the snapshot as stale when any of these is true:

- Snapshot date is > 14 days old.
- `opencode models` output adds/removes/renames an `opencode-go/*` or `opencode/*-free` id vs. what is listed here.
- `https://opencode.ai/inference/go/v1/models` monthly usage, prices, or model set disagree with `index.html` DATA for a non-trivial change (new model, price/limit change, free → paid or vice versa).

Freshness-only updates do not need a PR and do not need to ask first: commit directly to `main` and `git push origin main`. Pages redeploys from `main` automatically.

## How to refresh

1. Run the helper: `./refresh-opencode-go.sh /tmp/opencode-refresh`. It writes `opencode-models.txt` (full `opencode models` output), `opencode-model-ids.txt` (filtered `opencode-go|opencode/` ids), and `go-models.json` (live Go catalog), then prints each chat model sorted by Go monthly usage with `go / plus / in / out` prices. Manual equivalent is `opencode models | grep -E "opencode-go|opencode/" | sort` plus `curl -s https://opencode.ai/inference/go/v1/models`.
2. Compare the script output (`monthly_usage` + `cost.text`) against `index.html` DATA.
3. Update both files together:
   - `COMPARISON.md`: snapshot date, all three tables, agent rules, sources/CLI version.
   - `index.html`: `SNAPSHOT_DATE`, `DATA`, free table + `FREE_MODELS`, KPIs/takeaways/footer, header date.
4. Sanity-check: `opencode-go/*` count matches Go catalog chat count; `opencode/*` free list matches CLI; free ∞ rows are `Infinity` in DATA.
5. Commit + push: `git add COMPARISON.md index.html && git commit -m "Refresh snapshot: <date>" && git push origin main`.

Do not commit `opencode-models.txt` / `go-models.json` snapshots; they are local scratch from `refresh-opencode-go.sh`.

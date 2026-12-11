# OpenCode Go — Model Comparison (agent version)

Snapshot: 11 Dec 2026. Human interactive version: `index.html` / https://winstoncheong.github.io/opencode-go-value/
Sources: Go limits/prices `https://opencode.ai/inference/go/v1/models`, allowance rules `https://opencode.ai/docs/go`, Intelligence Index v5 (Artificial Analysis), CLI `opencode models` v2.5.1.

Winston has Go-only ($10/mo). `opencode-go/*` shares one allowance pool. `opencode/*` free models are outside Go and still usable, but rate-limited.

Allowance math (Go): 5h limit = 20% of monthly $, weekly = 50% (resets Mon 00:00 UTC), monthly = 100%. Higher monthly $ = cheaper = more requests. Est. req/5h are OpenCode Console estimates from typical traffic; yours varies with cache, reasoning length, effort.

## Agent rules

- Bulk / high-volume agentic work: `opencode-go/hy4-flash` (~60.7k req/5h), `opencode-go/muse-spark-1.3-contributor` (~45.3k), `opencode-go/deepseek-v4.1-flash` (~43.3k), `opencode-go/mimo-v2.6-flash` (~30.1k). Prefer free ∞ first when they suffice.
- Free ∞ first (Go, no allowance burn): `opencode-go/beam-contributor`, `opencode-go/iceman-contributor-free`, `opencode-go/subq-savant-1.4-free`, `opencode-go/muse-ember-1.1-free`.
- Go window exhausted: fall back to `opencode/*` free (rate-limited). Best bets: `opencode/muse-ember-1.1-free` (IQ 41), `opencode/deepseek-v4.1-flash-free` (IQ 33), `opencode/mimo-v2.6-flash-free` (~27).
- Hard / correctness-critical: `opencode-go/gemini-4-argon` (IQ 50, ~142 req/5h), `opencode-go/kimi-k3.1-pro` (IQ 47, T-Bench ~68.2%), `opencode-go/minimax-m4` (IQ 47), `opencode-go/glm-5.4` (IQ 42, ~198 req/5h).
- Balanced: `opencode-go/deepseek-v4.1-flash` (IQ 33 × 43k req), `opencode-go/glm-5.3` (IQ 32, $200 allowance), `opencode-go/claude-haiku-5-5` (IQ 36, ~3.9k req).
- Avoid for bulk: `kimi-k3` (~98 req/5h), `gemini-4-argon` (~142), `qwen3.8-max` (~162). Shared pool: $1.50 on a $15 model burns 10% of the month, same as $6 on a $60 model.
- Winston's stated prefs (global AGENTS.md, 11 Dec): Muse 1.3 Contributor, Hy4-flash, Muse Ember 1.1 free, SubQ Savant 1.4 free, DeepSeek V4.1 Flash for speed.

## Go paid models — most usable first (Go $10 plan)

| CLI id | Monthly $ (Go / Plus / Teams) | Est req / 5h (Go / Plus) | In $/1M | Out $/1M | AA IQ v5 | T-Bench | Note |
|---|---|---:|---:|---:|:---:|:---:|---|
| `opencode-go/hy4-flash` | 100 / 200 / 105 | 60700 / 121000 | 0.07 | 0.281 | — | 19.2%† | needs Global region. vs MS 1.3 tied 41–41 (llm-stats) |
| `opencode-go/deepseek-v4.1-flash` | 100 / 200 / 105 | 43300 / 86700 | 0.15 | 0.6 | 33 max v5.0.1 | 33.8% | needs Global region; 2x price weekday UTC peak |
| `opencode-go/muse-spark-1.3-contributor` | 60 / 120 / 65 | 45300 / 90600 | 0.10 | 0.20 | 37 max v5.0.2 | 33.3% | trains on prompts; limited regions |
| `opencode-go/muse-spark-1.2-contributor` | 60 / 120 / 65 | 45300 / 90600 | 0.10 | 0.20 | — (1.3 scores 37) | — | trains on prompts; limited regions |
| `opencode-go/mimo-v2.6-flash` | 60 / 120 / 65 | 30100 / 60200 | 0.14 | 0.28 | — | — |  |
| `opencode-go/longcat-2.5` | 60 / 240 / 65 | 11400 / 45700 | 0.30 | 1.20 | — | — | needs Global region |
| `opencode-go/glm-5.3-flash` | 60 / 180 / 65 | 6320 / 18900 | 0.15 | 0.50 | 28 max | — |  |
| `opencode-go/qwen3.8-flash` | 30 / 90 / 35 | 5400 / 16200 | 0.15 | 0.47 | — | — |  |
| `opencode-go/qwen3.7-plus` | 60 / 180 / 65 | 4310 / 12900 | 0.40 | 1.60 | — | — |  |
| `opencode-go/gpt-6-luna` | 15 / 60 / 20 | 4230 / 16900 | 0.10 | 0.50 | — | — |  |
| `opencode-go/minimax-m3.1-flash` | 20 / 80 / 25 | 3880 / 15500 | 0.15 | 0.60 | 29 max | 25.8% |  |
| `opencode-go/claude-haiku-5-5` | 15 / 60 / 20 | 3850 / 15400 | 0.10 | 0.50 | 36 max v5 launch | — |  |
| `opencode-go/mimo-v2.6-pro` | 15 / 60 / 20 | 3260 / 13000 | 0.435 | 0.87 | — | — |  |
| `opencode-go/minimax-m3` | 60 / 180 / 65 | 3210 / 9620 | 0.30 | 1.20 | — | — |  |
| `opencode-go/hy4` | 60 / 240 / 65 | 2710 / 10800 | 0.834 | 2.501 | — | — |  |
| `opencode-go/glm-5.3` | 200 / 400 / 205 | 2640 / 5280 | 1.40 | 4.40 | 32 max v5.0.1 | 41.9% | highest $ allowance |
| `opencode-go/gpt-5.6-luna` | 15 / 60 / 20 | 2050 / 8200 | 0.20 | 1.20 | — | — |  |
| `opencode-go/step-5` | 60 / 180 / 65 | 1700 / 5110 | 1.00 | 2.70 | 29 preview | 33.3% | limited-time promo |
| `opencode-go/deepseek-v4-pro` | 15 / 60 / 20 | 1040 / 4180 | 0.66 | 1.98 | 23 0813 max | 14.1% | 2x price weekday UTC peak |
| `opencode-go/minimax-m4` | 15 / 60 / 20 | 790 / 3160 | 0.80 | 3.10 | 47 max AA changelog 4 Dec | — | new |
| `opencode-go/kimi-k3.1-pro` | 60 / 120 / 65 | 588 / 1180 | 2.00 | 10.00 | 47 max v5.0.2 | 68.2% | top coding score |
| `opencode-go/qwen4-max` | 15 / 60 / 20 | 463 / 1850 | 1.50 | 4.50 | — | — |  |
| `opencode-go/glm-5.4` | 15 / 60 / 20 | 198 / 792 | 1.40 | 4.40 | 42 max v5.0.2 | — | new |
| `opencode-go/grok-4.7` | 15 / 60 / 20 | 169 / 676 | 2.00 | 6.00 | — | — | 30-day retention |
| `opencode-go/qwen3.8-max` | 15 / 60 / 20 | 162 / 647 | 2.00 | 6.00 | 34 0902 max | 38.9% |  |
| `opencode-go/gemini-4-argon` | 15 / 60 / 20 | 142 / 566 | 4.00 | 20.00 | 50 high v5 launch | — | smartest, smallest allowance |
| `opencode-go/kimi-k3` | 15 / 60 / 20 | 98 / 392 | 3.00 | 15.00 | — (successor K3.1 Pro: 47) | ~12.6% | lowest req allowance |

† = vendor-run score, not independently verified.

## Go free ∞ (no allowance burn, limited-time promo)

| CLI id | Intelligence | Data / region |
|---|---|---|
| `opencode-go/beam-contributor` | AA IQ 18 (vendor claims much higher) | trains · 30d · region-restricted |
| `opencode-go/iceman-contributor-free` | as iceman-free | trains · Not ZDR |
| `opencode-go/subq-savant-1.4-free` | RULER 92.6@4M · DeepSWE 66.4 · GPQA 92.4 (vendor) | no training · reviewed for misuse |
| `opencode-go/muse-ember-1.1-free` | AA IQ 41 (same base as opencode/ free) | no training per Go catalog · limited regions · added 11 Dec |

## opencode free (outside Go — usable on Go-only, rate-limited)

From `opencode models` v2.5.1, 11 Dec 2026 + `/inference/v1/models` check. Daily request limit + tighter rate limits (exact number unpublished; was “200/day” until ~22 Oct 2026).

| CLI id | Maker · country | Intelligence | Your data |
|---|---|---|---|
| `opencode/big-pickle` | Unknown (stealth since Oct 2025) | — | may be used to train |
| `opencode/deepseek-v4.1-flash-free` | DeepSeek · China | AA IQ 33 | zero retention |
| `opencode/flint-v1.1-free` | Recursive (Flint 1.1) · USA | TB2.1 54.9 · SWE-V 74.2 (vendor, 1.0) | may train · 30d |
| `opencode/hy4-flash-free` | Tencent · China | ~24 (AA read); TB4.0 19.2 (vendor) | zero retention |
| `opencode/iceman-free` | Unknown (Microsoft-MAI rumor unconfirmed) | GSM8K-50 80% (Dracon, harness) | retained + trains |
| `opencode/mimo-v2.6-flash-free` | Xiaomi · China | AA IQ ~27 | zero retention |
| `opencode/muse-ember-1.1-free` | Meta · USA | AA IQ 41 | terms unconfirmed — treat as trains |
| `opencode/nemotron-3.5-lightning-free` | NVIDIA · USA | AA IQ 6 | trial use — no confidential data |
| `opencode/nemotron-3.5-super-vl-free` | NVIDIA · USA | AA IQ ~14 | trial use — no confidential data |
| `opencode/seaglass-alpha-free` | Unknown (stealth) | — | retained + trains |
| `opencode/tidepool-alpha-free` | Unknown (stealth; in CLI 11 Dec, missing from API — disappearing) | — | retained + trains |
| `opencode/subq-savant-1.4-free` | Subquadratic · USA | RULER 92.6@4M · DeepSWE 66.4 · GPQA 92.4 (vendor, Go twin) | no training (Go twin) · reviewed for misuse |

Notes: `opencode/jev-1.13-free` in API but not in CLI v2.5.1 (Jev decision model, check before using). Retired: `opencode/tinsel-alpha-free` (gone 11 Dec), `opencode/flint-40b-free` → renamed `flint-v1.1-free`.

## Refresh

```bash
./refresh-opencode-go.sh [outdir]
# then open index.html and press Refresh live limits
# Go catalog: curl -s https://opencode.ai/inference/go/v1/models
# CLI: opencode models | grep -E "opencode-go|opencode/"
```

Caveats: est. req/5h vary with cache hits, reasoning length, effort. Free ∞ are limited-time and some train on prompts. AA scores are max-effort snapshots; effort moves scores.

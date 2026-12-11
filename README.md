# opencode-go-value

Interactive comparison: OpenCode Go — which models can you use the most?

- `index.html` — human version: standalone interactive page (no build step). Charts, sortable table, free-model fallback section. Served at https://winstoncheong.github.io/opencode-go-value/
- `COMPARISON.md` — agent version: same 11 Dec 2026 snapshot as copy-pasteable tables + pick rules (`opencode-go/*` IDs, Go allowance math, free fallback order).

Live data sources (9–11 Dec 2026 snapshots, refreshable in-page):
- Go limits/prices: `https://opencode.ai/inference/go/v1/models`
- Allowance rules: `https://opencode.ai/docs/go`
- Intelligence: Artificial Analysis Intelligence Index v5
- CLI snapshot: `opencode models`

## Refresh

```bash
./refresh-opencode-go.sh [outdir]
```

Then open `index.html` and press **Refresh live limits**.

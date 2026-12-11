# opencode-go-value

Interactive comparison: OpenCode Go — which models can you use the most?

`index.html` is a standalone static page (no build step). It compares Go chat models by monthly $ allowance, est. requests / 5h, token prices, and Artificial Analysis Intelligence Index v5, plus the free `opencode/` models you can still fall back to on a Go-only subscription (rate-limited).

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

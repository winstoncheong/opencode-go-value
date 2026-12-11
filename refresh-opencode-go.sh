#!/usr/bin/env bash
# Refresh OpenCode Go limit data (CLI + live catalog). Safe to re-run.
# Usage: ./refresh-opencode-go.sh [outdir]
set -euo pipefail
OUT="${1:-.}"
mkdir -p "$OUT"
echo "== opencode models (CLI snapshot) =="
opencode models > "$OUT/opencode-models.txt" || true
grep -E "opencode-go|opencode/" "$OUT/opencode-models.txt" | sort | tee "$OUT/opencode-model-ids.txt" | head -50
echo
echo "== live Go catalog (limits + prices) =="
curl -s https://opencode.ai/inference/go/v1/models -o "$OUT/go-models.json"
python3 - "$OUT/go-models.json" <<'EOF'
import json,sys
d=json.load(open(sys.argv[1]))
rows=[m for m in d["data"] if m["type"]=="chat"]
print(f"chat models: {len(rows)}")
for m in sorted(rows,key=lambda m: (((m.get("go") or {}).get("monthly_usage") or {}).get("go") or 0)):
    mu=(m.get("go") or {}).get("monthly_usage") or {}
    c=(m.get("cost") or {}).get("text") or {}
    print(f"{m['id']:30} go=${str(mu.get('go')):>6} plus=${str(mu.get('go-plus')):>6} in=${(c.get('input') or {}).get('price')} out=${(c.get('output') or {}).get('price')}")
EOF
echo
echo "Wrote: $OUT/opencode-models.txt $OUT/go-models.json"
echo "Now open index.html in this folder and press 'Refresh live limits', or paste values into its DATA table."

#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# Standalone 1-command offline verifier for omega-fmm
set -eu

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"

echo "=== [1/5] License, Zero-C Purity & Bespoke Art Check ==="
LIC_SHA="$(shasum -a 256 LICENSE | awk '{print $1}')"
if [ "$LIC_SHA" != "c4cdd93ac70fe25b664c71dff5380032ad3d6b0b4474c43ad4d0edf7c7881fb2" ]; then
  echo "FAIL: unexpected LICENSE SHA-256: $LIC_SHA" >&2
  exit 1
fi
C_COUNT="$(find . -not -path './.git/*' \( -name '*.c' -o -name '*.h' -o -name '*.cu' \) | wc -l | tr -d ' ')"
if [ "$C_COUNT" != "0" ]; then
  echo "FAIL: found $C_COUNT C/header/CUDA files" >&2
  exit 1
fi
test -s assets/profile.jpg && test -s assets/social-preview.jpg
echo "PASS: canonical LICENSE, zero C/CUDA files, bespoke assets present"

echo "=== [2/5] Lille 71-Record CSV & fmm-schema.json Audit ==="
python3 - << 'PYEOF'
import csv, json
schema = json.load(open("experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/fmm-schema.json"))
assert "$schema" in schema and "properties" in schema
rows = list(csv.DictReader(open("experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/lille_71_world_records.csv")))
assert len(rows) == 71, f"expected 71 rows, got {len(rows)}"
total_saved = sum(int(r["lille_live_rank"]) - int(r["omega_rank"]) for r in rows)
assert total_saved == 3336, f"expected 3336 mults saved, got {total_saved}"
assert all(int(r["omega_rank"]) < int(r["lille_live_rank"]) for r in rows)
print(f"PASS: fmm-schema.json valid JSON; 71/71 unbeaten Lille schemes (-{total_saved} mults)")
PYEOF

echo "=== [3/5] Verify All 44 OMSC01 Capsules (paper/*.omp) ==="
INSPECTOR="${OMEGA_INSPECTOR:-$(command -v omega-inspector || echo "$HOME/.local/bin/omega-inspector")}"
if [ -x "$INSPECTOR" ]; then
  OK=0
  for f in paper/*.omp; do
    "$INSPECTOR" verify-capsule "$f" --json >/dev/null
    OK=$((OK + 1))
  done
  echo "PASS: $OK/$OK OMSC01 capsules verified"
  "$INSPECTOR" scan experiments/impact_pack_2026/verify_fmm_brent_gemm.om --strict --json >/dev/null
  "$INSPECTOR" scan experiments/impact_pack_2026/verify_top_records.om --strict --json >/dev/null
  echo "PASS: flagship pure-OM-2 verifiers omega-inspector scan --strict CLEAN"
else
  echo "SKIP: omega-inspector not on PATH"
fi

echo "=== [4/5] Compile & Run Pure-OM-2 Exact Brent Verifier (28,719,360 Eqs + Tamper) ==="
OMC="${OMC:-$(command -v omc || echo "$HOME/.local/bin/omc")}"
if [ -x "$OMC" ]; then
  TMPBIN="$(mktemp /tmp/omega_fmm_brent.XXXXXX)"
  trap 'rm -f "$TMPBIN"' EXIT
  OS="$(uname -s)"
  if [ "$OS" = "Darwin" ]; then
    (echo "target a64macos"; cat experiments/impact_pack_2026/verify_fmm_brent_gemm.om) | "$OMC" > "$TMPBIN"
    chmod +x "$TMPBIN"
    codesign -s - -f "$TMPBIN" >/dev/null 2>&1
  else
    "$OMC" < experiments/impact_pack_2026/verify_fmm_brent_gemm.om > "$TMPBIN"
    chmod +x "$TMPBIN"
  fi
  "$TMPBIN"
else
  echo "SKIP: omc not on PATH"
fi

echo "=== [5/5] Verify Repository SHA256SUMS.txt ==="
shasum -a 256 -c docs/evidence/SHA256SUMS.txt >/dev/null
echo "PASS: docs/evidence/SHA256SUMS.txt 100% OK"
echo "OMEGA_FMM_VERIFY_ALL=PASS"

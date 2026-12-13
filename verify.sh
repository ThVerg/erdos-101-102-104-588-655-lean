#!/usr/bin/env bash
# Build the four proofs and check that each one proves the pinned Formal Conjectures
# statement using only the three standard axioms.
set -euo pipefail
cd "$(dirname "$0")"
lake exe cache get
log=$(mktemp)
lake build 2>&1 | tee "$log"
want="'OMA.solution' depends on axioms: [propext, Classical.choice, Quot.sound]"
n=$(grep -cF "$want" "$log" || true)
if grep -q "sorryAx" "$log"; then echo "FAIL: sorryAx found"; exit 1; fi
if [ "$n" -ne 4 ]; then echo "FAIL: expected 4 clean axiom reports, found $n"; exit 1; fi
echo "OK: all four proofs check against the pinned statements with standard axioms only."

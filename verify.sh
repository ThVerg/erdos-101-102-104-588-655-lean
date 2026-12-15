#!/usr/bin/env bash
# Build the six proofs and check that each one proves the pinned Formal Conjectures
# statement using only the three standard axioms.
set -euo pipefail
cd "$(dirname "$0")"
lake exe cache get
log=$(mktemp)
lake build 2>&1 | tee "$log"
want="'OMA.solution' depends on axioms: [propext, Classical.choice, Quot.sound]"
if grep -q "sorryAx" "$log"; then echo "FAIL: sorryAx found"; exit 1; fi
for n in 98 101 102 104 588 655; do
  if ! grep -F "Checks/Erdos$n.lean" "$log" | grep -qF "$want"; then
    echo "FAIL: Checks/Erdos$n.lean did not report exactly the standard axioms"; exit 1
  fi
done
echo "OK: all six proofs check against the pinned statements with standard axioms only."

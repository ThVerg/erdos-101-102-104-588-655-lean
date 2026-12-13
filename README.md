# Lean 4 proofs of Erdős Problems #101, #102, #104 and #588

This repository contains machine-checked Lean 4 proofs of four open problems from
[erdosproblems.com](https://www.erdosproblems.com). Each proof is stated against the
official statement in Google DeepMind's
[Formal Conjectures](https://github.com/google-deepmind/formal-conjectures), pinned at
commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.

| Problem | Statement (informal) | Formal statement | Proof |
|---|---|---|---|
| [#104](https://www.erdosproblems.com/104) | n points in the plane determine o(n²) unit circles through at least three of them. | `Erdos104.erdos_104` | [`Proofs/Erdos104.lean`](Proofs/Erdos104.lean) |
| [#101](https://www.erdosproblems.com/101) | n points with no five on a line determine o(n²) lines containing four points. | `Erdos101.erdos_101` | [`Proofs/Erdos101.lean`](Proofs/Erdos101.lean) |
| [#588](https://www.erdosproblems.com/588) | For every k ≥ 4, n points with no k+1 on a line determine o(n²) lines with k points. | `Erdos588.erdos_588` | [`Proofs/Erdos588.lean`](Proofs/Erdos588.lean) |
| [#102](https://www.erdosproblems.com/102) | If n points have ≥ cn² lines with more than three points, then some line has arbitrarily many points as n → ∞. | `Erdos102.erdos_102` | [`Proofs/Erdos102.lean`](Proofs/Erdos102.lean) |

**Status.** These are new results. The proofs were produced by AI systems (see
[Provenance](#provenance)) and have **not** been peer reviewed. The evidence offered is the
Lean kernel check below, which anyone can reproduce. Human-readable write-ups are in
[`papers/`](papers/). These are research drafts.

## What is checked

For each problem, `Checks/ErdosN.lean` imports the proof and contains

```lean
example : type_of% @_root_.ErdosN.erdos_N := _root_.OMA.solution
#print axioms OMA.solution
```

The `example` line compiles only if `OMA.solution` has exactly the type of the official
Formal Conjectures statement. `#print axioms` must report only the three standard axioms
`propext`, `Classical.choice` and `Quot.sound`. In particular there is no `sorryAx` and no
added axiom. Each proof file imports only its own Formal Conjectures problem file.

## Do the formal statements match the problems?

A Lean check establishes only the formal statement it is given, so we compared each Formal
Conjectures statement (commit `9097e2f`) with the problem as stated on erdosproblems.com.
We found no discrepancy. Please report any you find.

- **#104.** `unitCircleCount P` is the number of spheres in ℝ² of radius 1 containing at least
  three points of `P`. This set is finite, since three points lie on at most one circle, so
  `ncard` is the true count. `maxUnitCircleCount n` is the supremum over all `n`-point sets, and
  the claim is that it is `o(n²)`.
- **#101 / #588.** `linesWithPointsFor k S` is the set of lines spanned by two points of `S`
  that contain exactly `k` points of `S`. `NonCollinearFor (k+1) S` says that no `k+1` points
  are collinear, so "exactly k" and "at least k" coincide, as the problem intends. The maximum
  is taken over finite `n`-point sets. #101 is the case `k = 4` of #588 (`k ≥ 4`).
- **#102.** `h c n` is the minimum, over `n`-point sets with at least `c·n²` lines containing
  more than three points, of the largest number of collinear points. The claim is that for every
  `c > 0`, `h c n → ∞`. For `c ≥ 1/12` no such set exists, `h c n = ⊤`, and the statement is
  trivially true there. As the Formal Conjectures documentation notes, the content is in small `c`.

In each case the supremum or infimum is over a nonempty family of bounded values, so no
degenerate `sSup`/`ncard` convention makes the statement vacuous.

## Were these problems already solved?

As of 13 December 2026, the community database behind erdosproblems.com
([teorth/erdosproblems](https://github.com/teorth/erdosproblems)) lists all four problems as
**open**, with no status change since 31 August 2025. Web searches found no earlier solution.
Related recent work we are aware of:

- Elekes's construction gives about n^{3/2} unit circles for #104. The known upper bound is
  n(n−1)/3 (Harborth–Mengersen). Our result is consistent with both.
- Solymosi–Stojaković (2013) give n^{2−c/√log n} lines with exactly k points and no k+1
  collinear. Some recent unrefereed preprints give similar near-quadratic constructions for
  #102. All of these are consistent with the o(n²) bounds proved here.
- Other AI research projects have recently attempted #102. One public record, in
  [1337isnot1337/solved-conjectures#1211](https://github.com/1337isnot1337/solved-conjectures/issues/1211)
  (December 2026), concluded that it remained open. Known results on the growth rate of `h_c(n)`
  (an O(√n) upper bound and constructions such as Hunter's) leave its unboundedness open.

If you know of an earlier solution, please open an issue and we will credit it.

## How to verify

You need [elan](https://github.com/leanprover/elan). The toolchain `leanprover/lean4:v4.33.1`
is selected automatically.

```sh
git clone <this repository>
cd <repository>
lake exe cache get   # downloads prebuilt Mathlib
lake build           # compiles the four proofs and the four checks
```

For each problem the build prints

```
'OMA.solution' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The script `./verify.sh` runs both steps and fails unless all four checks report exactly these
axioms. In a from-scratch test on an 8-core workstation the build took about 8 minutes after the
Mathlib download. The four proof files compile in parallel, about 6 minutes each, and need a
few GB of memory each.

`SHA256SUMS` lists checksums of the proof files and write-ups.

## Write-ups

- [`papers/erdos104-unit-circles.pdf`](papers/erdos104-unit-circles.pdf):
  *A subquadratic bound for three-rich unit circles* (#104).
- [`papers/erdos101-102-588-four-point-lines.pdf`](papers/erdos101-102-588-four-point-lines.pdf):
  the common theorem behind #101, #102 and #588. For every fixed K, n points with at most K
  on a line determine o(n²) lines containing four or more points.

The Lean proofs do not depend on these documents. The formal proof of #104 works with finite
windows rather than with the limiting construction used in the write-up.

## Provenance

The mathematics and the Lean code were produced by AI research agents: OpenAI Codex-based
agents and Anthropic's Claude, working under the direction of the repository owner. Claude
agents independently refereed the #104 argument and rebuilt every proof from source. The
same files were submitted as pull requests to
[open-math-agents](https://github.com/lefttosolve2/open-math-agents)
([#269990](https://github.com/lefttosolve2/open-math-agents/pull/269990),
[#275917](https://github.com/lefttosolve2/open-math-agents/pull/275917),
[#275919](https://github.com/lefttosolve2/open-math-agents/pull/275919),
[#275920](https://github.com/lefttosolve2/open-math-agents/pull/275920)). These are
pending, because the files exceed that project's per-file size limit.

Corrections and independent checks are welcome. Please open an issue.

## License

Apache License 2.0 (see `LICENSE`), the same license as Formal Conjectures.

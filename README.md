# Lean 4 proofs of Erdős Problems #98, #101, #102, #104 and #588, and of a variant of #655

This repository contains machine-checked Lean 4 proofs of five open problems from
[erdosproblems.com](https://www.erdosproblems.com), and of the general-position variant of a sixth
(#655). Each proof is stated against the
official statement in Google DeepMind's
[Formal Conjectures](https://github.com/google-deepmind/formal-conjectures), pinned at
commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.

| Problem | Statement (informal) | Formal statement | Proof |
|---|---|---|---|
| [#98](https://www.erdosproblems.com/98) | n points in the plane with no three on a line and no four on a circle determine h(n) distinct distances, where h(n)/n → ∞. | `Erdos98.erdos_98` | [`Proofs/Erdos98.lean`](Proofs/Erdos98.lean) |
| [#104](https://www.erdosproblems.com/104) | n points in the plane determine o(n²) unit circles through at least three of them. | `Erdos104.erdos_104` | [`Proofs/Erdos104.lean`](Proofs/Erdos104.lean) |
| [#101](https://www.erdosproblems.com/101) | n points with no five on a line determine o(n²) lines containing four points. | `Erdos101.erdos_101` | [`Proofs/Erdos101.lean`](Proofs/Erdos101.lean) |
| [#588](https://www.erdosproblems.com/588) | For every k ≥ 4, n points with no k+1 on a line determine o(n²) lines with k points. | `Erdos588.erdos_588` | [`Proofs/Erdos588.lean`](Proofs/Erdos588.lean) |
| [#102](https://www.erdosproblems.com/102) | If n points have ≥ cn² lines with more than three points, then some line has arbitrarily many points as n → ∞. | `Erdos102.erdos_102` | [`Proofs/Erdos102.lean`](Proofs/Erdos102.lean) |
| [#655](https://www.erdosproblems.com/655), general-position variant | n points with no three on a line, no four on a circle, and no circle centred at one of them through three others determine at least (1+c)n/2 distinct distances, for some c > 0 and all large n. | `Erdos655.erdos_655.variants.general_position` | [`Proofs/Erdos655.lean`](Proofs/Erdos655.lean) |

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

- **#98.** `h n` is the infimum of `distinctDistances P` over `n`-point sets `P` in the plane with
  `InGeneralPosition P`: no three points collinear and no four concyclic. `distinctDistances P`
  counts the distinct values of `dist x y` over pairs of distinct points. The claim is that
  `h n / n → ∞`. If no `n`-point set in general position existed, `h n` would be `sInf ∅ = 0` and
  the claim would be false, so the proof also establishes that such sets exist for every `n`.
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
- **#655 (general-position variant).** `IsValid X` says that for every point `x` of `X` and every
  `r > 0`, the circle of radius `r` about `x` contains at most two points of `X`. `InGeneralPosition X`
  says no three points are collinear and no four are concyclic. `distinctDistances X` counts the
  distinct values of `dist x y` over pairs of distinct points. The claim is that some `c > 0` gives at
  least `(1+c)n/2` distinct distances for every such `n`-point set, for all large `n`.
  **Caveat:** this is not problem #655 as literally stated. The literal statement is false: Zach
  Hunter observed that the regular n-gon is a counterexample. erdosproblems.com marks the problem
  as ambiguous and suggests general position (no three on a line, no four on a circle) as one
  likely intended assumption. Formal Conjectures formalises exactly that assumption, and this is the
  statement proved here. Other readings of the problem are not addressed.

In each case the supremum or infimum is over a nonempty family of bounded values, so no
degenerate `sSup`/`ncard` convention makes the statement vacuous.

## Were these problems already solved?

As of 13 December 2026, the community database behind erdosproblems.com
([teorth/erdosproblems](https://github.com/teorth/erdosproblems)) lists #101, #102, #104 and #588 as
**open**, with no status change since 31 August 2025. As of 15 December 2026 it lists #98 as open
as well, also unchanged since 31 August 2025. Web searches found no earlier solution.
For #655 the database records the disproof of the literal statement and notes that the
general-position variant remains open. The erdosproblems.com page lists no proof claims for #655.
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
- For #655, Pham and Shen ([arXiv:2611.40303](https://arxiv.org/abs/2611.40303)) prove at least
  (1+c)n distinct distances under a different hypothesis: every three points determine three
  distinct distances. Pham, Tran and Shen ([arXiv:2612.00068](https://arxiv.org/abs/2612.00068))
  study when a point set looks like a regular n-gon. The #655 proof adapts methods from both
  papers (see the header of `Proofs/Erdos655.lean`); neither paper states the general-position
  variant. A separate formal proof of the variant was submitted to open-math-agents earlier, on
  7 December 2026, by another contributor
  ([#220448](https://github.com/lefttosolve2/open-math-agents/pull/220448)). It is still pending
  because it exceeds that project's file-size limit.

If you know of an earlier solution, please open an issue and we will credit it.

## How to verify

You need [elan](https://github.com/leanprover/elan). The toolchain `leanprover/lean4:v4.33.1`
is selected automatically.

```sh
git clone <this repository>
cd <repository>
lake exe cache get   # downloads prebuilt Mathlib
lake build           # compiles the six proofs and the six checks
```

For each problem the build prints

```
'OMA.solution' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The script `./verify.sh` runs both steps and fails unless all six checks report exactly these
axioms. In a from-scratch test on an 8-core workstation the build took about 8 minutes after the
Mathlib download. The proof files for #101, #102, #104 and #588 (509–524 KB each) compile in
parallel, about 6–7 minutes each, and need about 3–4 GB of memory each. The #98 proof (1.16 MB)
compiles in about 3 minutes. The #655 proof (259 KB) compiles in under a minute.

`SHA256SUMS` lists checksums of the proof files and write-ups.

## Write-ups

- [`papers/erdos104-unit-circles.pdf`](papers/erdos104-unit-circles.pdf):
  *A subquadratic bound for three-rich unit circles* (#104).
- [`papers/erdos101-102-588-four-point-lines.pdf`](papers/erdos101-102-588-four-point-lines.pdf):
  the common theorem behind #101, #102 and #588. For every fixed K, n points with at most K
  on a line determine o(n²) lines containing four or more points.

There is no write-up for #98 yet. The Lean proofs do not depend on these documents. The formal proof of #104 works with finite
windows rather than with the limiting construction used in the write-up.

## Provenance

The mathematics and the Lean code were produced by AI research agents: OpenAI Codex-based
agents and Anthropic's Claude, working under the direction of the repository owner. Claude
agents independently refereed the #104 argument and rebuilt every proof from source.

The four proof files for #101, #102, #104 and #588 are exactly the files merged into
[open-math-agents](https://github.com/lefttosolve2/open-math-agents) on 13–14 December 2026,
after passing that project's automatic checks
([#269990](https://github.com/lefttosolve2/open-math-agents/pull/269990),
[#275917](https://github.com/lefttosolve2/open-math-agents/pull/275917),
[#275919](https://github.com/lefttosolve2/open-math-agents/pull/275919),
[#275920](https://github.com/lefttosolve2/open-math-agents/pull/275920)). They are shortened
versions (509–524 KB each) of the files first published here (1.3–1.5 MB each), which are kept in
this repository's history. Both versions prove the same formal statements. The #655 proof is
[#271898](https://github.com/lefttosolve2/open-math-agents/pull/271898). It is within the limit,
has passed that project's automatic check and awaits review.

The #98 proof was submitted to open-math-agents on 15 December 2026
([#300299](https://github.com/lefttosolve2/open-math-agents/pull/300299)). The file here is identical
to that submission. It exceeds that project's 512 KiB per-file limit, and a shortened version is
being prepared.

Corrections and independent checks are welcome. Please open an issue.

## License

Apache License 2.0 (see `LICENSE`), the same license as Formal Conjectures.

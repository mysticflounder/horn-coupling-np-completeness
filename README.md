# Abstract three-axis Horn coupling is NP-complete on occurrence-simple alternating paths

This repository holds a proof note by Adam McKenna (2026), a Lean 4 formalization of the
finite content of its constructions, an end-to-end finite checker, and the audit report. The
note, the Lean files, the checker and the audit were produced with AI assistance (Claude,
Anthropic). The referees of the audit were model agents, not human referees.

- Note: [paper/horn-np-complete-2026-12-18.md](paper/horn-np-complete-2026-12-18.md) (source),
  [.pdf](paper/horn-np-complete-2026-12-18.pdf) and [.tex](paper/horn-np-complete-2026-12-18.tex)
  (both generated from the Markdown; see Provenance)
- Audit report: [paper/skeptic-horn-np-complete-2026-12-18.md](paper/skeptic-horn-np-complete-2026-12-18.md)
- Lean: [lean/ModularSchur/](lean/ModularSchur/), the modules `HornIndepCore`,
  `HornIndepMatching`, `HornIndepThreeVertex`, `HornIndepPaths` and `HornIndepAudit`. They
  import only Mathlib and use the namespace `ModularSchur.HornIndep`.
- Finite checker: [scripts/check_horn_np_reduction.py](scripts/check_horn_np_reduction.py)
- Archive: Zenodo, DOI [10.5281/zenodo.25421232](https://doi.org/10.5281/zenodo.25421232)
  (all versions); release `v1.0.0` is
  [10.5281/zenodo.25421233](https://doi.org/10.5281/zenodo.25421233). The archived `v1.0.0`
  snapshot predates these DOI lines.

## Results

The problem is abstract three-axis Horn coupling (HC), defined in §1 of the note. Restrictions
1–8 and the readings under which they are proved are in §0 of the note.

- **Theorem A.** HC restricted to instances that satisfy restrictions 1–7 is NP-complete. The
  reduction from Independent Set also produces instances that satisfy restriction 8, so HC is
  NP-hard on the instances that satisfy restrictions 1–8; NP-completeness on that class holds
  in the promise sense (the class is promised, not recognized).
- **Theorem B.** HC restricted to instances in which every component is a three-vertex path
  a – s – b with a ∈ P, s ∈ Z, b ∈ Q, and which satisfy restrictions 4, 5 and 7, is
  NP-complete. The reduction also produces restriction 8.
- The two classes are incomparable (§2 of the note).

Labels:

| Claim | Label |
|---|---|
| Theorems A and B | PROVEN (pen-and-paper), adversarially audited, conditional on the published NP-completeness of Independent Set (Karp 1972; bibliographic data not re-read) and on the readings of §0 of the note |
| Δ = α(G) for both constructions, restrictions 2, 4, 5, 6, 7 and the typing, restrictions 1 and 3 for each block, restriction 8 for the explicit matching, the cardinalities of §3 | PROVEN (Lean), core axioms only: `propext`, `Classical.choice`, `Quot.sound` (`HornIndepAudit`) |
| The two constructions satisfy their restrictions and Δ = α(G) on every graph with at most 7 vertices | EMPIRICALLY VERIFIED (`scripts/check_horn_np_reduction.py`; scope in §7 of the note) |

## What is not proved or not formalized

- The Lean files do not formalize the class NP, polynomial size and time of the two maps, the
  promise reading of Theorem A(b), or Karp's theorem. The NP-completeness conclusion rests on
  the pen-and-paper proof.
- The Lean files state restrictions 1 and 3 for each block of the construction (exact
  neighbour sets, alternation of the sides along the path, deficiency 1 per block), not for
  connected components of the support graph.
- Read literally, with "component" meaning every connected component of the support graph,
  the source statement of restrictions 1 and 3 is false for the source's own construction
  (§0 of the note). The note proves the statement under the readings stated there.
- The note makes no novelty claim and no claim about ordinary Modular Schur numbers or
  six-colour Schur colourings.

## Build and check

```
cd lean
lake exe cache get
lake build          # builds the five modules; HornIndepAudit prints the axioms
cd ..
uv run scripts/check_horn_np_reduction.py --max-n 7
```

The Lean toolchain is `leanprover/lean4:v4.37.0` with Mathlib at the revision pinned in
`lean/lakefile.toml` and `lean/lake-manifest.json`. The checker is a `uv` script that declares
its own dependencies (`python-sat`, `networkx`).

## Provenance

This repository is assembled from a private working repository. The files below were copied on 2026-12-19 (UTC). The Lean files, the checker, the
license and the toolchain file are byte-identical to the working copies. The note and
the audit report differ from the working copies only in link targets: relative links
are retargeted to this repository, links to project-internal documents (not published
here) are replaced by plain text, and one sentence on the source project's
proof-blueprint index says that the index is not part of this repository. The audit
report pins the SHA-256 of the working copy of the note
(`a957d964a3e28e0b6fbe3f1420a212f34061bf0339c02fdcb116cd591790e09a`), which is the
third column of the note's row below. `lean/ModularSchur.lean` (the five imports),
`lean/lake-manifest.json` and `lean/lakefile.toml` are written for this repository
(same pinned Mathlib revision, package name `HornCoupling`). The `.tex` and `.pdf` of
the note are generated during assembly from the Markdown note (pandoc 3.14, pdfTeX 3.141592653-2.6-1.40.29 (TeX Live 2026)); they are
not in the working repository, and in them the relative links of the note are
absolute links to this repository.

| File | Copy | SHA-256 of the working copy (first 16 hex digits) | SHA-256 of the file here (first 16) |
|---|---|---|---|
| `LICENSE` | identical | `b40930bbcf80744c…` | `b40930bbcf80744c…` |
| `scripts/check_horn_np_reduction.py` | identical | `293136d97c2eccf6…` | `293136d97c2eccf6…` |
| `lean/lean-toolchain` | identical | `32041a819f6cae66…` | `32041a819f6cae66…` |
| `lean/ModularSchur/HornIndepCore.lean` | identical | `f6e063ebbda1271e…` | `f6e063ebbda1271e…` |
| `lean/ModularSchur/HornIndepMatching.lean` | identical | `c9b4e817131cff93…` | `c9b4e817131cff93…` |
| `lean/ModularSchur/HornIndepThreeVertex.lean` | identical | `e3118025d29c93e8…` | `e3118025d29c93e8…` |
| `lean/ModularSchur/HornIndepPaths.lean` | identical | `4fca83cb4cdc157a…` | `4fca83cb4cdc157a…` |
| `lean/ModularSchur/HornIndepAudit.lean` | identical | `161d39566fdba621…` | `161d39566fdba621…` |
| `paper/horn-np-complete-2026-12-18.md` | links rewritten | `a957d964a3e28e0b…` | `bd9c741c01c832fd…` |
| `paper/skeptic-horn-np-complete-2026-12-18.md` | links rewritten | `0473d64ef43530c2…` | `de28bcab327dd3ac…` |
| `paper/horn-np-complete-2026-12-18.tex` | generated from the note | — | `ea8753bd5ff8e627…` |
| `paper/horn-np-complete-2026-12-18.pdf` | generated from the note | — | `ae8ccd409ffb2996…` |

## License

Apache-2.0, see [LICENSE](LICENSE).

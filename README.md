# Abstract three-axis Horn coupling: NP-completeness on occurrence-simple alternating paths and W[P]-completeness in support deficiency

This repository holds three notes by Adam McKenna (2026) on abstract three-axis Horn coupling
(HC), the Lean 4 formalizations of the finite content of their constructions, finite checkers
for them, and the audit reports. Two of the notes state the same NP-completeness results and the
third states a different result:

- the NP-completeness note of 2026-12-18, which gave the repository its name,
- the NP-completeness proof note of 2026-12-20, a rewrite of that note as a standalone proof
  note with the same results (Theorems A and B) and the same section numbering, and
- the W[P]-completeness proof note of 2026-12-20, on the same abstract problem parameterized by
  the support deficiency.

AI assistance: the notes, the Lean files, the checkers and the audit reports were produced with
AI assistance. For the NP-completeness note of 2026-12-18, its Lean files, its checker and its
audit report, the assisting model was Claude (Anthropic), and the referees of that audit were
model agents, not human referees. For the two proof notes of 2026-12-20, their audit reports,
the W[P] checker and the W[P] Lean files, the commit records of the source project show the
following (a commit record "names" a model when its message has a `Co-Authored-By` line for it;
a record shows the committing assistant, which need not be the author of the text):

- The NP proof note: the five commits of 2026-12-20 that created it, revised it after the
  first and after the second audit pass, recorded the audit outcome in it and adjusted the
  wording of that paragraph for typesetting name Claude Sonnet 5.5.
- The three audit reports of the NP proof note and the record of the build of its Lean files:
  each report was added by one commit of 2026-12-20, and the build record by the commit that
  revised the note after the first pass and corrected by the commit after the second; the
  commits name Claude Sonnet 5.5. The referee was one model agent that the assistant which wrote the note
  started, not a human referee; the same agent made all three passes (the second and the third
  when resumed).
- The W[P] proof note: the nine commits of 2026-12-20 that created it, revised it (after the
  first, the second and the fourth audit pass, for the running-time sentence of §1.3 and for
  §6) and recorded the audit outcomes in it name Claude Sonnet 5.5.
- The six audit reports of the W[P] proof note, of 2026-12-20: each was added by one commit of
  that day, and the six commits name Claude Sonnet 5.5. The referees were model agents that
  the assistant which wrote the note started, not human referees: one agent made the first
  pass, another agent made the second pass and, resumed, the third, and a third agent made the
  fourth pass and, resumed, the fifth and the sixth.
- The W[P] checker and the audit report of the checker: both files are in the one commit of
  2026-12-14 that also created the earlier working document of the source project; it names no
  model, and the report does not state who its referee was.
- `TauHornFormal.lean` and `TauHornReduction.lean`: one commit each, both of 2026-12-14; none
  names a model.
- `TauProjectedHitting.lean` here: written for this repository with Claude (Anthropic); the
  commit records name Claude Sonnet 5.5. It holds the definition `Hits`, copied from the
  module of the same name of the source project, whose one commit (2026-12-14) names no model.
- `TauHornAudit.lean` (one commit, 2026-12-19) and the assembly of this repository: written
  with Claude (Anthropic); the commit records name Claude Sonnet 5.5.

The W[P] proof note is a rewrite of a working document of the source project,
`docs/proofs/horn-circuit-2026-12-14.md`. That document and its earlier audit reports are not
published here; the audit reports of 2026-12-20 below cover the proof note. The proof note
cites the NP-completeness note and says that its proofs do not use it; the NP-completeness
note says in its §8 that it neither uses nor changes the W[P] result. The NP-completeness note
refers to the W[P] note as the "December note"; the link points to the proof note in this
repository (see Provenance for the sentences of the NP-completeness note that were
rewritten for this). The NP proof note cites the W[P] proof note as its reference [2] and says
in its §8 that it does not use it. The NP proof note is the version of the NP-completeness
result to read; the note of 2026-12-18 is kept because the doc comments of the Lean files and
of the NP checker cite its path and its section numbers (which the proof note keeps), because
the W[P] proof note cites it, and because the archived snapshots `v1.0.0` and `v1.1.0` contain it.

## Files

NP-completeness note of 2026-12-18:

- Note: [paper/horn-np-complete-2026-12-18.md](paper/horn-np-complete-2026-12-18.md) (source),
  [.pdf](paper/horn-np-complete-2026-12-18.pdf) and [.tex](paper/horn-np-complete-2026-12-18.tex)
  (both generated from the Markdown; see Provenance)
- Audit report: [paper/skeptic-horn-np-complete-2026-12-18.md](paper/skeptic-horn-np-complete-2026-12-18.md)
- Lean: [lean/ModularSchur/](lean/ModularSchur/), the modules `HornIndepCore`,
  `HornIndepMatching`, `HornIndepThreeVertex`, `HornIndepPaths` and `HornIndepAudit`. They
  import only Mathlib and use the namespace `ModularSchur.HornIndep`.
- Finite checker: [scripts/check_horn_np_reduction.py](scripts/check_horn_np_reduction.py)

NP-completeness proof note of 2026-12-20 (the same Lean files and the same checker):

- Note: [paper/horn-np-complete-proof-note-2026-12-20.md](paper/horn-np-complete-proof-note-2026-12-20.md) (source),
  [.pdf](paper/horn-np-complete-proof-note-2026-12-20.pdf) and
  [.tex](paper/horn-np-complete-proof-note-2026-12-20.tex)
  (both generated from the Markdown; see Provenance)
- Audit reports of 2026-12-20, three passes on successive texts of the note:
  [first pass](paper/skeptic-horn-np-complete-proof-note-2026-12-20.md) (verdict NEEDS WORK,
  no mathematical defect, seven findings on wording, labels and coverage),
  [second pass](paper/skeptic-horn-np-complete-proof-note-2026-12-20-2.md) (NEEDS WORK, two
  findings in the Lean paragraph) and
  [third pass](paper/skeptic-horn-np-complete-proof-note-2026-12-20-3.md) (CERTIFIED for the
  text with SHA-256 `40737ba6fc54ffd75e91967229e741f7193e389dcb9b5c8e95877d17d60ad2c5`; its
  scope is the edits made since the second pass and a sweep of the whole text)
- Record of a build of the five Lean files:
  [paper/horn-np-lean-build-2026-12-20.md](paper/horn-np-lean-build-2026-12-20.md) (their
  SHA-256 values and the 41 print lines of `HornIndepAudit`)
- The doc comments of the Lean files and of the checker cite the note of 2026-12-18 by its
  path in the source project and by section numbers; the proof note keeps those numbers
  (§§0–6). No audit compared the section numbers of those doc comments with the proof note.
- The audit reports give paths of the source project in their text (for example scripts and
  scratch files); those files are not published here.

W[P]-completeness proof note:

- Note: [paper/horn-circuit-proof-note-2026-12-20.md](paper/horn-circuit-proof-note-2026-12-20.md) (source),
  [.pdf](paper/horn-circuit-proof-note-2026-12-20.pdf) and
  [.tex](paper/horn-circuit-proof-note-2026-12-20.tex)
  (both generated from the Markdown; see Provenance)
- Audit reports of 2026-12-20, six passes on successive texts of the note:
  [first pass](paper/skeptic-horn-circuit-proof-note-2026-12-20.md) (verdict NEEDS WORK, no
  mathematical defect, four findings on wording and labels),
  [second pass](paper/skeptic-horn-circuit-proof-note-2026-12-20-2.md) (NEEDS WORK, one
  unlabelled claim),
  [third pass](paper/skeptic-horn-circuit-proof-note-2026-12-20-3.md) (CERTIFIED for the text
  with SHA-256 `b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a`; its scope is
  the sentences changed since the second pass),
  [fourth pass](paper/skeptic-horn-circuit-proof-note-2026-12-20-4.md) (CERTIFIED for the text
  with SHA-256 `6edf9f68e6d5283092c64847244fb81b2b5136740baf06c4116d35aa0a24b2fe`, which
  replaces one sentence of §1.3 on the running time of the reductions; scoped to that passage)
  [fifth pass](paper/skeptic-horn-circuit-proof-note-2026-12-20-5.md) (CERTIFIED for the
  text with SHA-256 `49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd`; scoped
  to the revised passage and the definition of the weighted circuit satisfiability problem for
  a nonnegative integer k) and
  [sixth pass](paper/skeptic-horn-circuit-proof-note-2026-12-20-6.md) (CERTIFIED for the text
  with SHA-256 `9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007`; scoped to
  the one word that §6 changed, "a nonnegative integer k")
- Finite checker for §7 of the note (the six controls):
  [scripts/check_horn_circuit_reduction.py](scripts/check_horn_circuit_reduction.py)
- Audit report of 2026-12-14 of that checker:
  [paper/skeptic-horn-circuit-checker-2026-12-14.md](paper/skeptic-horn-circuit-checker-2026-12-14.md)
- Lean: [lean/ModularSchur/](lean/ModularSchur/), the modules `TauProjectedHitting`,
  `TauHornFormal`, `TauHornReduction` and `TauHornAudit` (the first three are the whole
  project-internal import closure of `TauHornReduction` here). They import Mathlib and each
  other and use the namespaces `ModularSchur.TauProjectedHitting`, `ModularSchur.TauHornFormal`,
  `ModularSchur.TauHornReduction` and `ModularSchur.TauHornAudit`.
  - `TauHornFormal` and `TauHornReduction` use from the module `TauProjectedHitting` of the
    source project only the definition `Hits`, and `TauProjectedHitting.lean` here contains
    only that definition (see Provenance). The rest of that module (projection of hitting-set
    lower bounds, weighted load certificates) belongs to another note of the source project,
    `docs/proofs/tau-projected-hitting-2026-12-14.md`, and is not published here; neither is
    the module `Basic`, which the source project's `TauProjectedHitting.lean` imports.
  - `TauHornAudit.lean` is the working copy with four text replacements that name three
    audited modules instead of four (see Provenance).
  - The doc comments of `TauHornFormal`, `TauHornReduction` and `TauHornAudit` refer to the
    working document of the source project, `docs/proofs/horn-circuit-2026-12-14.md` (§2 and
    §§3–5), which is not published here. The proof note here is its rewrite, and §7 of the
    proof note describes the Lean files; no audit compared the section numbers of those doc
    comments with the proof note.
- The audit report of the checker was written against the working document of the source
  project, not against the proof note. Where it links that document, the link is replaced by
  plain text, and its section names and line anchors refer to the working document. The
  checker is byte-identical to the script that report pins by SHA-256, so its line anchors
  into the checker match.
- The audit reports give paths of the source project in their text (for example the working
  document, scripts and scratch files); those files are not published here.

Archive: Zenodo, DOI [10.5281/zenodo.25421232](https://doi.org/10.5281/zenodo.25421232)
(all versions); release `v1.0.0` is
[10.5281/zenodo.25421233](https://doi.org/10.5281/zenodo.25421233), release `v1.1.0` is
[10.5281/zenodo.25467879](https://doi.org/10.5281/zenodo.25467879) and release `v1.2.0` is
[10.5281/zenodo.25472339](https://doi.org/10.5281/zenodo.25472339). A version DOI identifies
the snapshot of the whole repository, not one note. The archived `v1.0.0` snapshot predates
these DOI lines and contains the NP-completeness note only, not the W[P] proof note; the
archived `v1.1.0` snapshot contains the NP-completeness note of 2026-12-18 and the W[P] proof
note, and predates the DOI line for `v1.1.0`; the archived `v1.2.0` snapshot contains all three
notes and predates the DOI line for `v1.2.0`. Neither earlier snapshot contains the NP proof note.
`.zenodo.json` holds the Zenodo metadata of a release (resource type Preprint); Zenodo uses it
instead of `CITATION.cff` for the archive record, and `CITATION.cff` serves the citation box
of this repository.

## NP-completeness notes: results

The problem is abstract three-axis Horn coupling (HC), defined in §1 of either note.
Restrictions 1–8 and the readings under which they are proved are in §0 of either note. The
two notes state the same theorems.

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
| Theorems A and B, note of 2026-12-18 | PROVEN (pen-and-paper), adversarially audited, conditional on the published NP-completeness of Independent Set (Karp 1972; bibliographic data not re-read) and on the readings of §0 of the note |
| Theorems A and B, proof note of 2026-12-20 | PROVEN (pen-and-paper), using the NP-completeness of Clique cited from Karp 1972 (Definition 3, Theorem 2, Definitions 5 and 6, Main Theorem item 3; read in a scanned copy), relative to the readings of §0 of the note. Audited on 2026-12-20 by a model agent in three passes; the third pass certified the text with SHA-256 `40737ba6fc54ffd75e91967229e741f7193e389dcb9b5c8e95877d17d60ad2c5`. The note here differs from that text only in its closing paragraph on the verification status |
| Δ = α(G) for both constructions, restrictions 2, 4, 5, 6, 7 and the typing, restrictions 1 and 3 for each block, restriction 8 for the explicit matching, the cardinalities of §3 | PROVEN (Lean), core axioms only: `propext`, `Classical.choice`, `Quot.sound` (`HornIndepAudit`, which prints the axioms of 41 declarations; nine further declarations named in §7 of the proof note have no print line there) |
| The two constructions satisfy their restrictions and Δ = α(G) on every graph with at most 7 vertices | EMPIRICALLY VERIFIED (`scripts/check_horn_np_reduction.py`; scope in §7 of either note) |

## NP-completeness notes: what is not proved or not formalized

- The Lean files do not formalize the class NP, polynomial size and time of the two maps, the
  promise reading of Theorem A(b), or Karp's theorem. The NP-completeness conclusion rests on
  the pen-and-paper proof.
- The Lean files state restrictions 1 and 3 for each block of the construction (exact
  neighbour sets, alternation of the sides along the path, deficiency 1 per block), not for
  connected components of the support graph.
- Read literally, with "component" meaning every connected component of the support graph,
  the source statement of restrictions 1 and 3 is false for the source's own construction
  (§0 of the note). The note proves the statement under the readings stated there.
- The notes make no novelty claim and no claim about ordinary Modular Schur numbers or
  six-colour Schur colourings.
- Not formalized, besides the points above (§7 of the proof note): Remark 1.1, Lemma 2.1,
  Proposition 2.2, the reduction from Clique to Independent Set, the literal-reading claim of
  §0 and Lemma 4.1 in the form Δ = max γ(X). Nine declarations (restriction 4 in three
  modules, the two Theorem B counts, and four instance-level forms of restriction 8 and of
  the maximality of the matching) have no `#print axioms` line in `HornIndepAudit`; §7 of the
  proof note says so.
- The audits of the NP proof note ran no `lake build`. The second and the third pass compiled
  the five Lean modules from source with the `lean` binary of the toolchain (exit 0, the 41
  print lines list only the core axioms) and printed the axioms of the nine declarations; the
  [build record](paper/horn-np-lean-build-2026-12-20.md) pins the SHA-256 values of the five
  files, which are the files here. The third report marks three points as non-blocking; one is
  that the note counts the NP-completeness of Clique as one input from the literature while §1
  uses two statements of Karp's paper (Theorem 2 and Main Theorem item 3).

## W[P]-completeness proof note: results

The problem HG is defined in §1.1 of the proof note: disjoint sets P, Q and Z and a list of
edges (support pairs {w, z}, outer pairs {a, b}, full triples {a, b, z} with w ∈ P ∪ Q, a ∈ P,
b ∈ Q, z ∈ Z). A cover selects at least one vertex of each edge. The gain of a cover is
|P ∪ Q| minus its size, Δ is the largest gain, and d is |P ∪ Q| minus the maximum size ν of a
matching in the bipartite graph of the support pairs alone. HG asks whether Δ ≥ g, and the
parameter is d.

- **Theorem.** (a) HG is in W[P]. (b) HG is W[P]-hard, already for the fixed question Δ ≥ 1
  on instances that satisfy all of these restrictions together: there are no outer pairs; every
  component of the support graph with more than one vertex is a path whose outer vertices
  alternate between P and Q along it; every vertex lies in at most one full triple, so distinct
  full triples are disjoint, and no pair lies in two different edges; every vertex lies in at
  most three edges. Hence HG is W[P]-complete, and it remains W[P]-complete on the instances
  of (b).
- Both parts use the definition of W[P] as the class of parameterized problems that are
  fixed-parameter reducible to weighted circuit satisfiability (WCS: given a Boolean circuit and
  k, decide whether some input of weight exactly k makes it true; the parameter is k). The note
  takes this definition from the literature (§1.3): Haak et al. (STACS 2021, pp. 40:2 and
  40:7) describe W[P] in this way and refer to the book of Flum and Grohe, which the note did
  not re-read. The note proves that the weight-exactly-k and the weight-at-most-k versions of
  WCS reduce to each other.
- §6 of the note: Hitting Set with parameter k reduces to HG with d = k + 1. The
  W[2]-completeness of Hitting Set is cited from Inamdar et al. (MFCS 2023) and is not
  re-proved.
- The abstract problem is defined without arithmetic. The note makes no claim about the
  instances that the arithmetic of the Modular Schur problem of the source project produces.

Labels, each from the note and its audit reports or from the output of `TauHornAudit`:

| Claim | Label |
|---|---|
| The theorem (a) and (b): the cost identity and the membership argument of §2, the monotone source problem of §3, the construction of §4 and the exact-gain proposition of §5 | PROVEN (pen-and-paper), relative to the definition of W[P] in §1.3 of the note. Audited on 2026-12-20 by model agents in six passes. The first pass re-derived the lemmas, the proposition and both parts of the theorem, found no mathematical defect, and also tested them on random instances (scope in its report). The first two passes returned NEEDS WORK on wording and labels; the note was revised after each. The third pass certified the text with SHA-256 `b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a`, checking the sentences changed since the second pass and resting on the earlier passes for the rest. The fourth and the fifth pass were scoped to the statement on the running time of the reductions (§1.3) and the passages that it changed; the fifth certified the text with SHA-256 `49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd` and left one point non-blocking (§6 stated the Hitting Set parameter as "an integer k"). The sixth pass was scoped to the one word that §6 changed for it and certified the text with SHA-256 `9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007`; it leaves two points non-blocking (§6 does not state the empty AND, which arises when the Hitting Set instance has no sets, and the basis cell of the §6 row of the status table omits §4 and §6). The note here differs from that text only in its closing paragraph on the verification status |
| The reductions between the weight-exactly-k and weight-at-most-k versions of WCS (§1.3); the reduction of Hitting Set to HG (§6) | PROVEN (pen-and-paper). The W[2]-completeness of Hitting Set, cited in §6, is taken from the literature |
| In `TauHornFormal`: the finite matching-cost identity (`Matching.cost_identity`), the bounded omission propagation (`Matching.closure_subset`, `Matching.stable`, `Matching.accept_of_hits`, `Matching.hits_of_accept`) and the saving criterion in both directions (`Matching.saving_iff`) for abstract Horn rows | PROVEN (Lean), core axioms only: `propext`, `Classical.choice`, `Quot.sound` (`TauHornAudit`) |
| In `TauHornReduction`, for a finite monotone circuit with unrestricted fan-out and a finite set R of private copies: for g > 0, a hitting set C of the rows with |C| + g ≤ (number of outer vertices) exists if an input set S that satisfies the circuit and has |S| + g ≤ |R| exists, and conversely (`Circuit.saving`); with |R| = k + 1 and g = 1, a hitting set smaller than the number of outer vertices exists if an input set of size at most k satisfies the circuit, and conversely (`Circuit.reduction`) | PROVEN (Lean), core axioms only: `propext`, `Classical.choice`, `Quot.sound` (`TauHornAudit`) |
| The finite controls of §7 of the note: six input-fed monotone circuits with k = 0, 1, 2 (18 instances; six of them also checked by exhaustive enumeration of outer assignments, 500,224 in total). Constants and h = ∞ are not tested | EMPIRICALLY VERIFIED by `scripts/check_horn_circuit_reduction.py`, which can be rerun from this repository (see Build and check). Audit of 2026-12-14 of the checker (verdict CERTIFIED for the stated finite scope) replayed the script with SHA-256 `0cd1ae34f7dea6d3f148fac200a9247b04c253dd0a6d98f93ec4a42df0b0e608`, the SHA-256 of the script here. That audit also reports probes with scripts that are not published here (192 physical reductions checked against the RC2 solver, and probes of the membership argument and of the exact-weight conversion); those probes cannot be rerun from this repository |

How the Lean labels were measured: `TauHornAudit` reads the compiled modules
`TauProjectedHitting`, `TauHornFormal` and `TauHornReduction` from the Lean environment, takes
every constant that they declare (definitions, theorems, auxiliary and private constants
included), collects its axioms with Lean's own `collectAxioms`, and fails the build unless they
are among `propext`, `Classical.choice` and `Quot.sound`. It also fails if one of the
constants has the `isUnsafe` or `isPartial` flag or a foreign-function or implementation-
override attribute (the compiler-generated auxiliary constants are not user declarations and
are skipped for these flags). It prints the axioms of every public theorem of the two cited
namespaces and repeats Lean's `#print axioms` for the results of the table. On the files of this
repository it checks 248 constants and prints 31 public theorems. (On the working
copies of the source project, which have four modules, it checks 303 constants and prints 31
public theorems.) The files contain no placeholder, no `native_decide` and no custom axioms.

What is outside Lean (§7 of the note states these points, in part in other words):

- The Lean reduction is the finite monotone-circuit construction with **unrestricted fan-out**:
  each gate has a vertex on each outer side in each private copy. It is not the path
  construction of §4 of the note, and it proves neither the path restrictions nor the degree
  restriction of the theorem. The occurrence restriction of the theorem fails for some of its
  instances: an outer pair can lie in two different full triples, and the outer vertex of a gate
  can occur in the rows of several gates that read it.
- Not formalized: the path and degree restrictions of §4, the reduction of §3 (exact-weight
  circuit to monotone circuit), the circuit form of §2 (the Boolean circuit that unrolls the
  omission propagation), the polynomial bounds on size and time, and the complexity
  classification (the class W[P] and fixed-parameter reductions). Membership in W[P] and the
  W[P]-hardness rest on the pen-and-paper proof.
- The audits of 2026-12-20 read the statements of `TauHornFormal.lean` and
  `TauHornReduction.lean` against the Lean paragraph of §7 of the note, pinned the SHA-256 values
  of the working copies of the Lean files that they read, and ran no Lean build. The axiom statement of §7 rests on the
  output of `TauHornAudit`; the first audit pass relied on a run of 2026-12-19 on the working
  copies, which is not documented in a report published here. The measurement on the files of
  this repository (248 constants, core axioms only), and the build of the reduced
  `TauProjectedHitting.lean` and the edited `TauHornAudit.lean`, were made when this repository
  was assembled and are not covered by any audit report; `lake build` reproduces them.
- The finite controls of §7 are checks of 18 instances of one construction, not a proof. They
  cover input-fed monotone circuits only; constants and h = ∞ are not tested. The probes that
  the checker audit reports besides the script (192 physical reductions, probes of the
  membership argument and of the exact-weight conversion) used scripts that are not published
  here.

## Build and check

```
cd lean
lake exe cache get
lake build          # builds the nine modules; HornIndepAudit and TauHornAudit print the axioms
cd ..
uv run scripts/check_horn_np_reduction.py --max-n 7
uv run --no-cache --no-project python -B scripts/check_horn_circuit_reduction.py
```

The Lean toolchain is `leanprover/lean4:v4.37.0` with Mathlib at the revision pinned in
`lean/lakefile.toml` and `lean/lake-manifest.json`. The first checker is a `uv` script that
declares its own dependencies (`python-sat`, `networkx`). It checks the NP-completeness
constructions only. The second checker uses only the Python standard library and checks the
finite controls of §7 of the W[P] note. Its last output line is `scope: input-fed monotone
circuits only; constants and h=∞ are not tested`.

## Provenance

This repository is assembled from a private working repository. The files below were copied on 2026-12-21 (UTC). The Lean files other than
`TauProjectedHitting.lean` and `TauHornAudit.lean`, the two checkers, the license and the
toolchain file are byte-identical to the working copies. The three notes, the eleven audit
reports and the build record differ from the working copies only in link targets, in paths
and in the sentences listed here. Relative links (also those inside quotations of the notes in the audit reports)
are retargeted to this repository. Links to project-internal documents (not published
here) are replaced by plain text; among them are the links to the working document
`docs/proofs/horn-circuit-2026-12-14.md`, from which the W[P] proof note was written, in the
proof note, in its first audit report and in the audit report of the checker. In the audit
reports of 2026-12-20 the name of a tool of the source project, the absolute paths of the
worktrees and of the scratch directory of the source project, and the name of that
directory are replaced by descriptions.
Three sentences of the NP-completeness note are rewritten. The first says that the source
project's proof-blueprint index is not part of this repository. In the second, the sentence
on the December note no longer says that the December note cites the August NP-completeness
theorem as the earlier result, because the proof note does not cite it. The third attributes
to §2 of the December note the reading of x_w = 1 as an omitted outer vertex and of y_z = 1
as a selected terminal; it now says that §2 of the proof note calls an outer vertex outside C
omitted and a terminal in C selected, and that the reading of x_w and y_z is made in the
NP-completeness note. The links to the December note point to the proof note.
The W[P] checker is the script that its audit report of 2026-12-14
pins by SHA-256 (`0cd1ae34f7dea6d3f148fac200a9247b04c253dd0a6d98f93ec4a42df0b0e608`); the assembly stops if the script differs.
`lean/ModularSchur/TauProjectedHitting.lean` is written for this repository: it holds the
docstring and the definition of `Hits` of the working copy (the assembly checks that both
occur there character for character) and none of the theorems of the working copy. The
working copy imports `Basic.lean`, which is not published here. `TauHornAudit.lean` is the
working copy with four text replacements: it lists three audited modules instead of four
and says so in its comments. On the files of this repository `TauHornAudit` checks
248 constants of three modules; on the working copies it checks 303 constants of four
modules. The audit reports of 2026-12-20 pin SHA-256 values of the working copies of the
Lean files that they read; those values match the files here except for the two files
named above. The build of the files of this repository and its audit output were produced
when this repository was assembled and have not been audited.
`lean/ModularSchur.lean` (the nine imports), `lean/lake-manifest.json` and
`lean/lakefile.toml` are written for this repository (same pinned Mathlib revision,
package name `HornCoupling`). The `.tex` and `.pdf` of each note are generated during
assembly from the Markdown note (pandoc 3.14, pdfTeX 3.141592653-2.6-1.40.29 (TeX Live 2026)); they are not in the working repository,
and in them the relative links of the note are absolute links to this repository.

SHA-256 values of the notes and the audit reports:

- The audit report of the NP-completeness note pins the SHA-256 of the working copy of
  that note (`a957d964a3e28e0b6fbe3f1420a212f34061bf0339c02fdcb116cd591790e09a`), which
  is the third column of the note's row below.
- The NP proof note has three audit reports. The first pins the text with SHA-256
  `e14eeb71c168fc04b261c4a84a232ea0f5fc3667d0a88eb7cff6544e923284a2`, the second
  `22c46225abd81ce5127a13ca13480339c869748d31f92ff0c50eaf9c83b62cf4`, and the third certifies
  `40737ba6fc54ffd75e91967229e741f7193e389dcb9b5c8e95877d17d60ad2c5`. The working copy has SHA-256
  `2f8d433fd62c7d3256b8c5b976843a8b6915847c9a5a181afd3d40cda1327c6e` (the third column of its row below). It differs from the third text
  only in the closing paragraph on the verification status, which records the outcome of
  the audit; the assembly checks this by putting the earlier placeholder paragraph back and
  hashing the result. That paragraph is 20 lines longer than the placeholder, so the line numbers
  of the third report are too small by that number for the lines after it (the list of
  references). The first two reports pin the checker of the NP note by its SHA-256
  (`293136d97c2eccf640f7ba273c927743ad6691de3c5158ad2876fce02a7c3fb0`), which is the SHA-256 of the script here, and the build record pins the
  SHA-256 values of the five `HornIndep` Lean files, which the assembly checks against the
  files here.
- Seven texts of the W[P] proof note matter. Reports one to five pin the texts with SHA-256
  `aec2306ba86f88ccd623eba8b4a49955a372dc8c752c70cefdec3eb3a0c6776f`,
  `58e146ff74fecbf4b50422dd65f868091a86496bd1df672eedcb6ec884e6e7ae`,
  `b58f871bde846855571b0843bb4840d137c199bfc0585583fb8d2f7b0b34915a`,
  `6edf9f68e6d5283092c64847244fb81b2b5136740baf06c4116d35aa0a24b2fe` and
  `49efe110c281b41268df0d2fad85ff0d30f539ab4e7f584264f74436266bdcfd` (the third, the fourth and the fifth certify theirs), and the sixth
  report certifies `9077191ca745a09b8fe07fdad5acb28513bfc580d3dcc586b349e956645c6007`. The working copy has SHA-256
  `f7e3933cccd8a9329e403b8bd12ac48dfa033a01953af249d807f10fac1371b7` (the third column of its row below). It differs from the sixth text
  only in the closing paragraph on the verification status, which records the outcome of
  the audit; the assembly checks this by putting the earlier placeholder paragraph back and
  hashing the result. That paragraph is longer than the placeholder, so the line numbers of
  the sixth report are too small for the lines after it (the list of references). The line
  numbers and quotations of reports one to five fit the texts that they pin, which differ
  from the working copy in the revisions made after each pass.
- The audit report of the checker pins the SHA-256 of the checker (`0cd1ae34f7dea6d3f148fac200a9247b04c253dd0a6d98f93ec4a42df0b0e608`), which is the SHA-256 of the script here.

| File | Copy | SHA-256 of the working copy (first 16 hex digits) | SHA-256 of the file here (first 16) |
|---|---|---|---|
| `LICENSE` | identical | `b40930bbcf80744c…` | `b40930bbcf80744c…` |
| `scripts/check_horn_np_reduction.py` | identical | `293136d97c2eccf6…` | `293136d97c2eccf6…` |
| `scripts/check_horn_circuit_reduction.py` | identical | `0cd1ae34f7dea6d3…` | `0cd1ae34f7dea6d3…` |
| `lean/lean-toolchain` | identical | `32041a819f6cae66…` | `32041a819f6cae66…` |
| `lean/ModularSchur/HornIndepCore.lean` | identical | `f6e063ebbda1271e…` | `f6e063ebbda1271e…` |
| `lean/ModularSchur/HornIndepMatching.lean` | identical | `c9b4e817131cff93…` | `c9b4e817131cff93…` |
| `lean/ModularSchur/HornIndepThreeVertex.lean` | identical | `e3118025d29c93e8…` | `e3118025d29c93e8…` |
| `lean/ModularSchur/HornIndepPaths.lean` | identical | `4fca83cb4cdc157a…` | `4fca83cb4cdc157a…` |
| `lean/ModularSchur/HornIndepAudit.lean` | identical | `161d39566fdba621…` | `161d39566fdba621…` |
| `lean/ModularSchur/TauHornFormal.lean` | identical | `f2c00c0a2202dc08…` | `f2c00c0a2202dc08…` |
| `lean/ModularSchur/TauHornReduction.lean` | identical | `226eec898dd9dd56…` | `226eec898dd9dd56…` |
| `lean/ModularSchur/TauProjectedHitting.lean` | written for this repository (the definition `Hits` only) | `0903fa1db4412a07…` | `f933b611bc9ff4ab…` |
| `lean/ModularSchur/TauHornAudit.lean` | text replaced (three audited modules) | `1a0ccc70b639cd40…` | `3cd7a741555d440a…` |
| `paper/horn-np-complete-2026-12-18.md` | links and three sentences rewritten | `a957d964a3e28e0b…` | `3aa48b9fb925a882…` |
| `paper/skeptic-horn-np-complete-2026-12-18.md` | links and paths rewritten | `0473d64ef43530c2…` | `de28bcab327dd3ac…` |
| `paper/horn-np-complete-proof-note-2026-12-20.md` | links and paths rewritten | `2f8d433fd62c7d32…` | `ba27120348771f42…` |
| `paper/skeptic-horn-np-complete-proof-note-2026-12-20.md` | links and paths rewritten | `5a3e721065f305ee…` | `6d492781b121fa28…` |
| `paper/skeptic-horn-np-complete-proof-note-2026-12-20-2.md` | links and paths rewritten | `adc1350fad566dc5…` | `f53d3b39eb6bd575…` |
| `paper/skeptic-horn-np-complete-proof-note-2026-12-20-3.md` | links and paths rewritten | `fc567712dfcf3e6e…` | `921145fc9761ed71…` |
| `paper/horn-np-lean-build-2026-12-20.md` | identical | `7907617fec4a7d63…` | `7907617fec4a7d63…` |
| `paper/horn-circuit-proof-note-2026-12-20.md` | links and paths rewritten | `f7e3933cccd8a932…` | `be63ced077cc6f5d…` |
| `paper/skeptic-horn-circuit-proof-note-2026-12-20.md` | links and paths rewritten | `2a85cde0526a2bc4…` | `f58f6ec15d4090d2…` |
| `paper/skeptic-horn-circuit-proof-note-2026-12-20-2.md` | links and paths rewritten | `bdc4b95466084ec4…` | `061d9c35fe467b93…` |
| `paper/skeptic-horn-circuit-proof-note-2026-12-20-3.md` | links and paths rewritten | `eb7e7dfd25ad641a…` | `d0fd485b8e17fab9…` |
| `paper/skeptic-horn-circuit-proof-note-2026-12-20-4.md` | links and paths rewritten | `6e734d4e234b0068…` | `eab42d4841470d66…` |
| `paper/skeptic-horn-circuit-proof-note-2026-12-20-5.md` | links and paths rewritten | `67fc007c0668e691…` | `8a0953328ead5ae0…` |
| `paper/skeptic-horn-circuit-proof-note-2026-12-20-6.md` | links and paths rewritten | `4548b4982cb6dbf6…` | `5e3de106ff875d3d…` |
| `paper/skeptic-horn-circuit-checker-2026-12-14.md` | links and paths rewritten | `7bbfeb8ac1bf81ce…` | `035a88a78aaeb4e6…` |
| `paper/horn-np-complete-2026-12-18.tex` | generated from the note | — | `95b200a5c5e8d7af…` |
| `paper/horn-np-complete-2026-12-18.pdf` | generated from the note | — | `e40339a3bda07c05…` |
| `paper/horn-np-complete-proof-note-2026-12-20.tex` | generated from the note | — | `92e10bc9dfe123e7…` |
| `paper/horn-np-complete-proof-note-2026-12-20.pdf` | generated from the note | — | `92c9c92f897ce535…` |
| `paper/horn-circuit-proof-note-2026-12-20.tex` | generated from the note | — | `07efdabed8de4e47…` |
| `paper/horn-circuit-proof-note-2026-12-20.pdf` | generated from the note | — | `48cb692913947cc8…` |

## License

Apache-2.0, see [LICENSE](LICENSE).

# Math Skeptic Audit: NP-completeness of abstract Horn coupling on occurrence-simple paths

**Target**: [horn-np-complete-2026-12-18.md](horn-np-complete-2026-12-18.md)
**Date**: 2026-12-18
**Verdict**: CERTIFIED (pen-and-paper, Theorems A and B, under the readings of §0 of the target and conditional on Karp's published theorem)
**Claims audited**: 10 (O1 and O3–O11 of the target's completion matrix; O2 is bookkeeping and O12, the Lean formalization, does not exist)
**Reviewed draft SHA-256**: `3f6052ceecffe248c2cd3796e063511ea67b94657af7fa019362e2111f640d21`
**Checker SHA-256**: `293136d97c2eccf640f7ba273c927743ad6691de3c5158ad2876fce02a7c3fb0` ([scripts/check_horn_np_reduction.py](../scripts/check_horn_np_reduction.py))

## Summary

**PROVEN (pen-and-paper), conditional on Karp 1972.** HC, the decision problem Δ ≥ k for abstract
three-axis Horn coupling in its cover formulation, is NP-complete on instances satisfying
restrictions 1–7 of the August 2026 occurrence-simple path theorem (Theorem A(a)); the reduction
from Independent Set also produces instances that satisfy restriction 8 (no paid terminal in
some minimum cover), so HC is NP-hard on 1–8 and NP-complete there in the promise sense
(Theorem A(b)). Theorem B is the variant with three-vertex support paths.

The audit had three rounds. Round 1: two independent referees. Referee A re-derived the proof,
wrote its own constructor and solver, and ran 8,792 instances from all labelled graphs on 1–5
vertices plus 2,732 further instances (atlas graphs on 5–7 vertices, stars, K₇, random graphs on
6–10 vertices); it also compared a second solver on 143 instances. Referee B compared the target
with the source files, worked the gain identity by hand and by brute force (9,081 covers of 400
random instances), and mutation-tested the checker. Neither found a mathematical error. They found
one definitional gap (membership of the restricted class in NP, because restriction 8 refers to a
minimum cover), mislabelled and ambiguous passages, an overstated fidelity sentence, and a checker
that did not test matching validity, typing or restriction 8. Round 2: the author rewrote the
note and checker. Round 3: Referee A re-read the rewrite, re-ran 6,594 instances, and found no
mathematical error and no remaining gap; five wording items were fixed in the version reviewed here.

Limits of this audit: the referees are model agents started by the author's session, not human
referees. Karp's theorem is a published input whose bibliographic data were not re-read (the paper
is not in the local library). The statement proved is the one under the readings of §0, which
enlarge the class of the literal source statement. The checker's finite evidence (graphs on at
most 7 vertices) does not enter the proof.

## Findings

### F1: Membership in NP of the restricted class
- **Location**: first version, Theorem A and §5 ("HC restricted to the instances of the class is in NP").
- **Stated label**: PROVEN, audit pending.
- **Evidence present**: certificate argument for HC; restriction 8 is semantic.
- **Actual label**: PROVEN for (a) on the class 1–7 (polynomial-time checkable) and for (b) in the promise sense.
- **Verdict**: CLARIFY, resolved. Theorem A is split into (a) and (b); §2 states which restrictions are checkable.
- **Reason**: Referee A (GAP) and Referee B (F5). Confirmed by Referee A in round 3.

### F2: Labels before the audit
- **Location**: first version §9, rows O2–O8: "PROVEN (pen-and-paper), audit pending".
- **Stated label**: PROVEN while the header said no PROVEN label.
- **Actual label**: CONJECTURED until audited.
- **Verdict**: DOWNGRADE (applied in the intermediate revision), then restored to PROVEN with this audit as the new evidence.
- **Reason**: Referees A and B. No upgrade drift remains: the PROVEN label in the reviewed version has this report as its evidence.

### F3: Fidelity of the §0 readings
- **Location**: first version §0, "The readings add no hypothesis and drop none."
- **Actual label**: interpretation (bookkeeping).
- **Verdict**: CLARIFY, resolved.
- **Reason**: Read with "component" meaning every connected component of the graph on W ∪ Z, the source statement is false for the source's own construction (the isolated heads violate restrictions 1 and 3). The reviewed version states this, lists all readings (support terminal, support component, full terminal, outer label, alternating, paid, restriction 8 for an explicit M), and says that the first two enlarge the class. A last misleading sentence ("No reading narrows…") was replaced in the reviewed version.

### F4: Theorem B statement
- **Location**: first version §0 ("in place of restriction 6") and Theorem B.
- **Verdict**: CLARIFY, resolved. Theorem B replaces restriction 1 by the three-vertex form and has no counterpart of restriction 6; restrictions 1, 2, 3 hold for its instances; the two classes are incomparable, checked by concrete instances (one-edge graph for A; arcs u → v, u → v′ for B).

### F5: Proof by reference in §6
- **Location**: first version §6 ("applies word for word", "exactly as in Lemma 4.3").
- **Verdict**: CLARIFY, resolved. Lemmas 4.1–4.3, Proposition 4.4 and Lemma 5.1 now treat both constructions through the block formula (★) with an explicit proof for B at each point of difference (Lemma 4.2). Referee A (round 3) verified that no step works for A only.

### F6: Lemmas 3.3, 4.1, 4.2, 4.3, Proposition 4.4, Lemma 5.1
- **Verdict**: OK. Both referees re-derived each step independently. Run-neighbourhood disjointness in Lemma 4.2, the four boundary cases (including D = 0), the inequality direction in Lemma 4.3, the size of the cover C_I, maximality of M, and unpaid status of every terminal in C_I were checked.

### F7: Evidence claims about earlier checkers
- **Location**: first version §7 ("none builds the instance").
- **Verdict**: CLARIFY, resolved. The claim is now limited to the reconstructed replay checkers of the full-evidence corpus, which test only the normalized identity and the path-gain lemma. The original August checker sources are not in the repository.

### F8: Strength of the finite checker
- **Location**: first version of scripts/check_horn_np_reduction.py, restriction 8 and typing.
- **Verdict**: CLARIFY, resolved. Referee B's mutations (a matching with wrong owners, swapped P/Q labels, no paid-terminal clauses) went undetected. The script now checks typing, disjointness, that M consists of support pairs with distinct owners and has maximum size, restriction 8 against a non-vacuity control (the paid-terminal clauses change the optimum on some random instances), and six negative controls, each rejected on every applicable graph. One control is asserted to pass the restriction checks and to be rejected by Δ ≠ α(G).

### F9: Karp citation
- **Location**: target §1, O1.
- **Stated label**: PROVEN (published input).
- **Evidence present**: citation of Karp 1972 and the complement-graph step; not in references.json or the docs library.
- **Actual label**: PROVEN as a published theorem; bibliographic data not re-read.
- **Verdict**: CLARIFY, open. The target states that the paper was not re-read; the verdict above is conditional on it.

### F10: Novelty and scope wording
- **Verdict**: OK after edit. The target makes no novelty claim (HEURISTIC, findings §5) and no claim for the CRT-prefix family, ordinary Modular Schur or fixed-k Schur colouring.

### F11: Notation clashes
- **Verdict**: OK after edit. The path of v is W_v ∪ S_v; the degree is D_v and the deficiency d; the selection set in Lemma 4.3 is U(X); the deletion set in Proposition 4.4 is F.

## Computations run by the auditors (all EMPIRICALLY VERIFIED, scope as stated)

- Referee A, round 1: all labelled graphs on 1–5 vertices, 4 random orientation and slot choices each, both constructions: 8,792 instances, Δ = α(G) every time, restrictions held, forbidding paid terminals left the minimum cover size unchanged; 2,468 atlas instances on 5–7 vertices; 264 instances (stars K₁,₃, K₁,₆, K₁,₈ in both orientations, K₇, random graphs on 6–10 vertices); 143 instances against a second solver; Lemma 4.2 on all subsets of paths with D ≤ 7.
- Referee A, round 3: 6,594 instances from all labelled graphs on up to 5 vertices; Lemmas 4.1–4.3 on random X; both incomparability instances built.
- Referee B: gain identity on 9,081 covers of 400 random instances; checker default run (1,252 graphs, 7,512 instances, 15,024 solves) and eight mutations of a copy.
- Author's checker, final version: 1,252 graphs on 1–7 vertices × 3 random orientations, both constructions (7,512 instances, 15,024 exact solves); 43,690 path subsets; 300 solver-validation instances; six negative controls rejected on every applicable graph.

## Weasel words

None in proof explanations (scanned for equivalent, equivalence, iff, logically the same, clearly,
obviously, trivially, it follows, one can show, similarly, should, likely, WLOG, "exactly when",
"word for word"). "Proved on paper" in the conclusion was replaced.

## Scope conflation

The target proves hardness on the class defined by the §0 readings, which is larger than the
literal all-components reading; it states this and does not claim the literal statement. It
proves restriction 8 for one explicit matching, which is stronger than "for some matching". It
claims nothing about the canonical CRT prefix, ordinary Modular Schur, or fixed-k interval
colouring.

## Lean sorry graph

Not applicable: no Lean declaration is cited. The target says that the Horn files in
lean/ModularSchur do not contain the result.

## Upgrade drift

The first committed version (`ef221c1f4`) labelled rows "PROVEN (pen-and-paper), audit pending".
The label was withdrawn to CONJECTURED in the intermediate revision and is restored here, with
this report as the new evidence.

## Required before the label could be withdrawn or strengthened

- Nothing is required for the pen-and-paper label under the stated readings and Karp's theorem.
- Open and not required: reading Karp 1972 and adding it to the reference registry; a Lean
  formalization of the reduction (O12); an update of findings §2 to point at the new note.

## Addendum 2026-12-18: Lean formalization of the finite content

This addendum does not change the audit above. The audited draft is the one pinned in the header
(SHA-256 `3f6052ce…`). After the audit the target note was edited in two places only: the header
(the sentence "This result is not formalized in Lean" and the Lean status) and the completion
matrix (row O12 replaced by O12a and O12b). No statement or proof step of §§0–8 was changed
(`git diff` of the note shows two hunks). New SHA-256 of the note:
`a957d964a3e28e0b6fbe3f1420a212f34061bf0339c02fdcb116cd591790e09a` (an earlier value,
`330d1ad9…`, was superseded when the registration sentence of the header was updated; that edit
changes no statement or proof step).

- **O12a, PROVEN (Lean), finite content only.** The modules `HornIndepCore`, `HornIndepMatching`,
  `HornIndepThreeVertex`, `HornIndepPaths` and `HornIndepAudit` build with no `sorry`, no
  `native_decide` and no warnings. `HornIndepAudit` prints the axioms of 41 declarations; each is
  `propext`, `Classical.choice`, `Quot.sound`. An independent reader compared the Lean statements
  with the note (instances of §3.1 and §3.2, `Covers`, `Value`, `Slots`, the restrictions,
  restriction 8 with `Paid`, the counts). It found the statements faithful, and it found the
  following differences, now documented in the module docstrings and in the note header:
  restrictions 1 and 3 are stated per block (not for connected components); Lemmas 4.1 and 4.3 are
  merged into one lower-bound argument and Lemma 4.2 for Theorem A is an injection; `Value k` is
  `∃ cover T, |T| + k ≤ |W|`; the orientation and the slot maps are parameters with separate
  existence lemmas (there is no single theorem quantifying over them); restriction 7 is stated for
  ordered pairs and needs the typing lemma for unordered pairs. The reader's prose findings (an
  unproved "they are the b_v" in a docstring, a garbled docstring, "boundary tests" that are
  corollaries of `value_iff`, an audit module covering 12 declarations) were fixed.
- **O12b, open.** Not formalized: the class NP, polynomial size and time of the two maps, the promise
  reading of Theorem A(b), Karp's theorem, restrictions 1 and 3 for connected components. The
  NP-completeness conclusion therefore keeps the label PROVEN (pen-and-paper), conditional on O1.
- **Registration.** The 110 public Lean declarations are registered with proof-blueprint as
  off-spine diagnostics. `proof-blueprint sync` still fails at its mining step on `.olean` files
  from before the Lean upgrade (`ClassicalSchur/ClashTree.olean`, incompatible header), but the
  symbol index it refreshes first already contained the declarations, and `register add` verified
  each against it.

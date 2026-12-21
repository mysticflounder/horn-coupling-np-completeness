# Math Skeptic Audit: NP-completeness of abstract Horn coupling, proof-note rewrite

**Target**: [horn-np-complete-proof-note-2026-12-20.md](horn-np-complete-proof-note-2026-12-20.md)
**Date**: 2026-12-20
**Verdict**: NEEDS WORK (no mathematical error found in Theorems A and B or in any lemma; the blocking items are one sentence that is false as worded, one statement that is ambiguous and needs a scope clause, one cited input whose pinpoint does not carry the claim, one unproved step, and label and Lean-paragraph coverage; each repair is a few words)
**Claims audited**: 30 (15 confirmed, 0 downgraded, 0 upgraded, 0 to restate, 15 to clarify, 0 strengthen candidates)
**Verdict applies to**: SHA-256 `e14eeb71c168fc04b261c4a84a232ea0f5fc3667d0a88eb7cff6544e923284a2`, verified with `shasum -a 256` before and after the audit.
**Out of scope by instruction**: the closing paragraph that begins `{{NEEDS_UPDATE}} Verification status` (lines 438–441).
**No Lean build was run** (not part of this audit; `lake` and `lake-build` were not invoked). Lean claims below are checked by reading only.

Other pins: old note `horn-np-complete-2026-12-18.md` `a957d964a3e28e0b6fbe3f1420a212f34061bf0339c02fdcb116cd591790e09a`;
checker `scripts/check_horn_np_reduction.py` `293136d97c2eccf640f7ba273c927743ad6691de3c5158ad2876fce02a7c3fb0`;
the five Lean files read (full digests in the "What was run" section).

## Summary

**What stands.** Every lemma, proposition and theorem of §§2–6 was re-derived by hand (the steps are
listed under "Hand re-derivation", pen-and-paper) and tested with code written from the note's text
alone. The tests are EMPIRICALLY VERIFIED with the scope listed under "What was run": Δ = α(G) holds on
every instance built; restrictions 1–7 hold in the §0 readings for Theorem A, and the three-vertex form
plus restrictions 2–5, 7 hold for Theorem B; restriction 8 holds for the explicit matching M; the counts
of §3 hold; the incomparability examples behave as stated; Lemma 2.1 (including k > |W| and k ≤ 0) and
Remark 1.1 agree with brute force. The hand re-derivation finds no gap other than those in F1–F7. §4 and §5 are the old audited text. The numbers quoted in §7 match what the checker
prints. The Karp pages cited (93, 94, 103) say what the note says they say. The old result is
neither weakened nor strengthened: Theorem A(a)(b) and Theorem B(a)(b) are unchanged up to one
added clarifying clause.

**Largest overclaim risk.** Three places state something slightly beyond what is shown:
(i) the yes/no map from Independent Set to HC is asserted for the note's own IS definition with "an
integer k", and it fails for k < 0 (F1); (ii) the literal-reading failure is stated for "the instances
of §3" and labelled PROVEN, but it fails for edgeless G (F2); (iii) the Lean paragraph says "All these
declarations print only …" while four declarations the paragraph names have no `#print axioms` line (F6).

**Largest underclaim.** None of substance. The note could state that its Lean `Value k` uses `k : ℕ`
and that the Lean statement therefore covers the k ≥ 0 case, which is the case in which the IS reduction is correct.

**Recommendation.** Make the seven edits in "Required before CERTIFIED". None changes a theorem
statement or a proof step of §§3–6. A re-audit of the revised text needs only a diff against this SHA.

## Diff against the old note (whitespace-normalised, run by section)

Method: both files split at `#`/`##` headings; each section whitespace-normalised; sections compared
as strings; differing sections compared word by word.

- **§4 and §5: identical** after whitespace normalisation (as claimed).
- **§3.3 differs only in (c) and in the added proof of Proposition 2.2** (as claimed). (c): "and d = n"
  became "the support deficiency (the number of M-unmatched outer vertices) is n". Lemma 3.3(a), (b), (d)
  and the proof of (a)–(d) are word for word the old text.
- **Theorem A(a), the "in detail" list (1)–(8), and Theorem B(a)(b) are identical.** Theorem A(b) has one
  added trailing clause: "the reduction maps IS into the class 1–8, and the problem is in NP because HC is" (lines 143–144). The
  clause is correct and is a gloss on the promise sense that was already there.
- **Changes the author's list does not mention** (none changes a mathematical statement):
  - §1, lines 75–76: new sentence "The set W is a cover, so Δ ≥ 0."; HC is tied to the HG of the W[P] note [2], §1.1
    (verified: [2] §1.1 defines HG as "decide whether Δ ≥ g; the parameter is d"); the old parenthetical identity
    |W| − |C| = d − … − (number of paid terminals) is gone; the paid definition is credited to [2], §2 (verified,
    [2] lines 122–125).
  - §3 preamble: the sentence "Both constructions are computed in time polynomial in n + m" moved to the end of §3.2
    and received its argument (this one the author did list).
  - §3.1: "as in the source" deleted after "the root position 0 is excluded"; new counts parenthesis
    "(Σ_v D_v = 2m; each path has 2D_v support terminals and 4D_v support pairs.)" (correct).
  - §2: the old sentence "Restrictions 1–7 are checked in polynomial time … (a path and degree check, an incidence
    count, and one maximum matching per component)" is now Lemma 2.1 with a proof; "likewise checkable" became
    "checkable … in the same way" (line 138; see F5).
  - §6: the paragraph "HC is in NP" moved into Lemma 2.1; the references "(§2)", "NP," became "(Lemma 2.1)"; the
    sentence after "Lemma 5.1 gives (b)" was expanded to say that IS reduces to HC on the instances satisfying 1–8.
  - §7: the finite-check paragraph is word for word the old one plus "The run is `uv run scripts/check_horn_np_reduction.py --max-n 7`;
    it prints PASS." (true; reproduced below). The Lean paragraph moved from the old header to §7; "explicit matching of §5"
    became "of §3"; the plan link and the sentence on 110 declarations registered off-spine were dropped; "Lemmas 4.1 and 4.3
    are merged" became "Lemmas 4.1 and 4.3 and the independent-set extraction of Proposition 4.4 are merged" (this
    matches the Core docstring); "The NP-completeness conclusions rest on the pen-and-paper proof" was added.
- **Dropped from the old note** (bookkeeping or context; none is a hypothesis of a theorem): the status header with
  the two-referee history and the link to the 2026-12-18 report; the links to the August source documents, and the remark
  that the final report's list omits "subdivided"; the "support-isolated" vocabulary remark and the findings-note reading
  of "support terminal"; the December-note links; the "Dictionary" sentence "the December note §2 reads x_w = 1 as an
  omitted outer vertex …"; the sentence that Karp's data "were not re-read" (now replaced by the actual reading); the
  paragraph on the reconstructed replay checkers and the missing original August checker sources; in §8, the pointer
  that the fixed-six interval problem is in P, the Jaumard–Simeone citation (checked only through a zbMATH review),
  "whether the restriction list is new is HEURISTIC", the remark that the August W[2]-hardness argument is not used,
  and the bullet "total deficiency d equals |V|" (the content survives in Lemma 3.3(c)); the §9 completion matrix with its
  O-numbers and "audited" labels; and §10.
- **Reworded with a change of strength.** Old: "the source statement is false for the source's own construction". New: "the statement
  does not hold for the instances of §3" (lines 34–36), with the pointer Lemma 3.3(a), (b). The new wording no longer asserts
  that the August statement is false; it asserts a property of the §3 instances. This is more precise, and it needs the scope
  clause of F2.
- **Provenance label changed.** Old overall label: "PROVEN (pen-and-paper) … conditional on Karp's theorem (O1)". New: PROVEN
  (pen-and-paper) with one cited input from the literature, no "conditional". That is the permitted treatment for a cited published theorem
  once the pages have been read (they now have, see F3); it is a legitimate change of label and is not drift, subject to F3.

## Claim ledger

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| A1 | 79–89 | Remark 1.1: the maximum of Σx_w − Σy_z over 0/1 vectors satisfying the inequalities is Δ | PROVEN (pen-and-paper) | PROVEN (pen-and-paper); 1,500 random general instances brute-forced over all 0/1 vectors agree with Δ | OK |
| A2 | 100–103 | IS is in NP | PROVEN (pen-and-paper), row 1 | same | OK |
| A3 | 103–108 | Karp: CLIQUE is complete (Def. 5 p. 93, Main Theorem item 3 p. 94, Appendix I p. 103); loops; k = 1 | cited input | description exact; NP-hardness in the sense used also needs p. 88 (Def. 3) and p. 92 (Theorem 2, Cook) | CLARIFY (F3) |
| A4 | 109–113 | Clique reduces to IS with the same k | PROVEN (pen-and-paper) | same | OK |
| A5 | 111–113, 345–347 | IS is NP-complete; the map sends yes to yes and no to no | PROVEN (pen-and-paper) | true for k ≥ 0, false as worded for k < 0 | CLARIFY (F1) |
| A6 | 75–76 | W is a cover, so Δ ≥ 0 | none, no table row | PROVEN (pen-and-paper) once the reason is stated (every edge kind contains an outer vertex) | CLARIFY (F7) |
| A7 | 117–135 | Lemma 2.1: restrictions 1–7 polynomial-time checkable; HC ∈ NP, including k > |W|, k ≤ 0 | PROVEN (pen-and-paper) | same; 6,000 random instances against brute-force definitions; every k in [−3, |W|+3] | OK |
| A8 | 137–138 | the three-vertex form of Theorem B is checkable "in the same way" | none | PROVEN (pen-and-paper) once the test is written out; used for NP membership in Theorem B(a) | CLARIFY (F5) |
| A9 | 140–153, 343–350 | Theorem A (a), (b), promise sense | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) once the IS step of F1 is repaired | CLARIFY (F1) |
| A10 | 155–160, 352 | Theorem B (a), (b) | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) once the IS step (F1) and the class check (F5) are repaired | CLARIFY (F1, F5) |
| A11 | 162–167, 250–256 | Proposition 2.2: the two classes are incomparable | PROVEN (pen-and-paper) | same; both examples built and tested | OK |
| A12 | 193–195, 205–206 | counts of §3 (4m + n, 5m, 8m, m; 2n, n + m, 2n, m) | none, no table row | PROVEN (pen-and-paper), arithmetic on the construction (also EMPIRICALLY VERIFIED on 624 instances) | CLARIFY (F7) |
| A13 | 208–211 | both constructions run in polynomial time | PROVEN (pen-and-paper) | same | OK |
| A14 | 218–248 | Lemma 3.3 (a)–(d) | PROVEN (pen-and-paper) | same | OK |
| A15 | 33–40, row at 421 | the §3 instances do not satisfy the literal all-components reading of restrictions 1, 3 (and 2) | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) as "every instance with at least one edge of G has a violating component"; read as "no instance of §3 satisfies it" the statement is false for edgeless G | CLARIFY (F2) |
| A16 | 258–322 | Lemmas 4.1, 4.2, 4.3, Proposition 4.4 | PROVEN (pen-and-paper) | same | OK |
| A17 | 324–339 | Lemma 5.1 | PROVEN (pen-and-paper) | same | OK |
| A18 | 341–353 | proofs of Theorems A and B | PROVEN (pen-and-paper) | PROVEN (pen-and-paper) once F1 and F5 are repaired | CLARIFY (F1, F5) |
| A19 | 357–377 | finite check | EMPIRICALLY VERIFIED | same; reproduced; scope stated | OK |
| A20 | 379–393 | Lean statements and "All these declarations print only propext, Classical.choice, Quot.sound" | PROVEN (Lean) | statements match by reading; axiom output not reproduced; four named declarations have no `#print axioms` line | CLARIFY (F6) |
| A21 | 393–396 | "The Lean route differs from §4 in three places" | none | two differences are in §4, one is in §3.3; a fourth difference exists | CLARIFY (F6) |
| A22 | 396–398 | "Not formalized:" list | none | incomplete list | CLARIFY (F6) |
| A23 | 405–407 | [3] reduces Maximum Independent Set to Horn MaxSAT (Reduction 2) | cited, context | confirmed in the arXiv v1 corpus and a Monash preprint corpus | OK |
| A24 | 408–409 | the W[P] note [2] proves W[P]-completeness of the same problem in the support deficiency | none, no table row | bookkeeping (a statement about the content of [2], which matches [2]'s Theorem; [2]'s own verification status is a placeholder) | CLARIFY (F7) |
| A25 | 411–436 | §9 table | table of labels | rows missing for several body claims; "cited" is not one of the five labels | CLARIFY (F7) |
| A26 | 17–63 | §0 quotation and readings | bookkeeping | quotation verbatim against the August document; readings consistent with Lemma 3.3 | OK |
| A27 | 445–449 | reference [1] (Karp) | bibliographic | acceptable as stated (see O3) | OK |
| A28 | 452–454 | reference [3] | bibliographic | DOI and arXiv id match the library record (see O2) | OK |
| A29 | 5–15 | abstract | statement | matches Theorems A and B; one sentence about the cited input is imprecise | CLARIFY (F4) |
| A30 | whole | fidelity: Theorems A and B keep the old strength; the §0 remark on the August statement is reworded | none | no weakening and no strengthening of a theorem statement; the §0 remark is reworded more weakly and more precisely (see the diff section) | OK |

## Findings

Blocking findings (F1–F7, which include one wording finding, F4) prevent CERTIFIED under the rule "CERTIFIED only if every finding is OK". Observations O1–O10 do not. The ledger marks A9, A10 and A18 CLARIFY because their proofs depend on F1 (and F5 for Theorem B); the proofs themselves were re-derived without a gap.

### F1: IS is defined with "an integer k", and the yes/no map fails for k < 0 (blocking)
- **Pass**: negative
- **Location**: lines 100–101 (definition), 345–347 (use); Lemma 2.1 admits k ≤ 0 at lines 133–134.
- **Quote**: "Given a finite simple graph G = (V, E) and an integer k, is there a set of k pairwise non-adjacent vertices?" and "So the map sends yes-instances of IS to yes-instances of HC and no-instances to no-instances."
- **Stated label**: PROVEN (pen-and-paper).
- **Evidence present**: Proposition 4.4 (Δ = α(G)); the proof at lines 343–350.
- **Actual label**: PROVEN for k ≥ 0. For k < 0 the sentence is false as worded: no set of k vertices exists, so the IS answer is no, while Δ ≥ k holds for every instance, so the HC answer is yes. I ran k from −3 to n + 3 on all 18 graphs with at most 4 vertices, both constructions: 133 of 133 comparisons agree for k ≥ 0 per construction, and all 54 comparisons per construction at k < 0 disagree.
- **Verdict**: CLARIFY (the sentence is false for k < 0 as written; the conclusion of Theorems A and B is not affected).
- **Reason**: The hardness proof uses only Clique instances, whose k is a positive integer in Karp (p. 94), so every instance the chain produces has k ≥ 1. The defect is in the statement of the many-one map on the full domain. The Lean statement avoids it (`k : ℕ`). The defect is inherited from the old note.
- **Path forward**: define IS for integers k ≥ 0 (or positive integers, as in Karp), or define the question as "α(G) ≥ k". Then the sentence at 345–347 is true as written. Line 15 and the table row at 418 need no change.

### F2: the literal-reading sentence is ambiguous between "not all" and "none" (blocking)
- **Pass**: negative
- **Location**: lines 33–40 (also 54–57) and the table row at line 421.
- **Quote**: "the statement does not hold for the instances of §3: the terminals that carry the full triples lie in no support pair, so they are isolated vertices with no outer vertex (Lemma 3.3(a), (b)), and they violate restrictions 1 and 3 on that reading, and restriction 2 if 'support terminal' also means every terminal." Row: "The instances of §3 do not satisfy the literal all-components reading of restrictions 1 and 3 | PROVEN (pen-and-paper)".
- **Stated label**: PROVEN (pen-and-paper).
- **Evidence present**: Lemma 3.3(a), (b): heads are isolated in the support graph.
- **Actual label**: PROVEN (pen-and-paper) for "every instance of §3 built from a graph with m ≥ 1 edges has a component violating the literal reading". Read as "none of the instances of §3 satisfies the literal reading", the sentence is false. For m = 0 there are no heads; every component is then a single outer vertex (A) or a path a_v – s_v – b_v (B), and the literal reading of restrictions 1, 2, 3 holds. My test asserted "literal reading violated for m ≥ 1, satisfied for m = 0" on all 52 isomorphism classes of graphs with 1–5 vertices, both constructions, and it held (heads are isolated vertices with deficiency 0, hence not 1).
- **Verdict**: CLARIFY (add the scope clause).
- **Reason**: "The instances of §3 do not satisfy …" and "the statement does not hold for the instances of §3" can be read as "not every instance" (true as soon as one graph has an edge) or as "no instance" (false for edgeless G). Only the second reading fails; the PROVEN label needs the first reading made explicit. The restriction-2 sentence at lines 36–38 is also not in the table row, which names restrictions 1 and 3 only.
- **Path forward**: "For every instance of §3 with at least one edge, the terminals … violate …"; add restriction 2 (under the stated variant of "support terminal") to the row or drop it from the body.

### F3: the Karp input: pinpoint carries the Karp-sense statement, the NP-hardness step needs two more places (blocking)
- **Pass**: negative
- **Location**: lines 103–113; table rows at 418, 428, 429 and 435; reference [1], lines 445–449.
- **Quote**: "IS is NP-hard by the following argument, which uses one cited theorem. Karp [1] proves that CLIQUE … is complete, that is, in NP and a polynomial-time reduction target of Satisfiability (Main Theorem, item 3, p. 94, with Definition 5, p. 93)."
- **Stated label**: PROVEN (pen-and-paper) for the Clique → IS step; the Clique input cited from [1].
- **Evidence present**: scan pages read by me: p. 88 (Definitions 1–3: L ∝ M if some f ∈ Π satisfies f(x) ∈ M for every x ∈ L and f(x) ∉ M for every x ∉ L; Lemma 1), p. 89, p. 90, p. 91, p. 92 (Theorem 2 (Cook): if L ∈ NP then L ∝ SATISFIABILITY), p. 93 (Definition 5: L is (polynomial) complete if L ∈ NP and SATISFIABILITY ∝ L; Theorem 3; Definition 6; Lemma 2), p. 94 (Main Theorem: "All the problems on the following list are complete"; item 3 "CLIQUE, INPUT: graph G, positive integer k; PROPERTY: G has a set of k mutually adjacent nodes"), p. 103 (Appendix I: "G = (N,A) … finite graphs; N, N′ sets of nodes; A, A′ sets of arcs; … e, {u,v} arcs").
- **Actual label**: The description of Definition 5, item 3 and Appendix I is exact. What the note then concludes ("IS is NP-hard", "IS is NP-complete", Theorem A "NP-complete") is NP-completeness in the usual sense (every language in NP reduces to it). The cited items give "SATISFIABILITY ∝ CLIQUE" (Karp's Definition 5). To reach the usual sense one also needs Theorem 2 (p. 92) and the composition of polynomial-time reductions. Neither is named in the pinpoint, and the note does not say which definition of "NP-complete" it uses. The Clique → IS reduction itself (complement graph, the loop and k = 1 remark) is correct.
- **Verdict**: CLARIFY (the cited input is real and precisely described; the pinpoint is incomplete for the claim made).
- **Reason**: A cited theorem is a legitimate PROVEN input if it exists, says what is claimed and is cited precisely. Here it says what is claimed only together with p. 92 and p. 88; both are in the same paper.
- **Path forward**: add to the pinpoint "Definition 3, p. 88; Theorem 2 (Cook), p. 92", and state "NP-complete" as: in NP, and every language in NP reduces in polynomial time to it (composition of the reductions of Definition 3). I did not search the rest of the paper for a numbered statement of transitivity of ∝; the composition of two polynomial-time functions is a polynomial-time function and can be said in one clause. Karp (p. 92) adds that the theorem as stated by Cook (1971) "uses a weaker notion of reducibility than the one used here, but Cook's proof supports the present statement"; if the note cites Theorem 2 it can cite it as stated by Karp.

### F4: the abstract attributes Independent Set, not Clique, to the literature (blocking, wording)
- **Pass**: negative
- **Location**: line 15; compare lines 103–113 and rows 418, 435.
- **Quote**: "The NP-completeness of Independent Set is taken from the literature."
- **Stated label**: statement of provenance.
- **Evidence present**: the body cites Clique from [1] (Main Theorem item 3) and proves the reduction Clique → IS (PROVEN, pen-and-paper).
- **Actual label**: the input from the literature is the NP-completeness of Clique; the NP-completeness of Independent Set is derived in §1. Karp's list contains NODE COVER (item 5), not Independent Set, and the note does not cite item 5.
- **Verdict**: CLARIFY.
- **Reason**: the abstract and the §9 closing sentence (lines 435–436, which says Clique) disagree on what the literature input is.
- **Path forward**: "The NP-completeness of Clique is taken from the literature [1]."

### F5: Theorem B(a) rests on "in the same way" (blocking)
- **Pass**: negative
- **Location**: line 138; used at 155–158 and 352.
- **Quote**: "The three-vertex form of Theorem B is checkable in polynomial time in the same way."
- **Stated label**: none; the row at 422 covers "restrictions 1 to 7" and does not mention the three-vertex form.
- **Evidence present**: Lemma 2.1 covers restrictions 1–7 of the A class only.
- **Actual label**: PROVEN (pen-and-paper) once written out. For the class of Theorem B (every component is a three-vertex path a – s – b with a ∈ P, s ∈ Z, b ∈ Q, and restrictions 4, 5, 7), one tests that each component containing an outer vertex has three vertices, one in each of P, Z, Q, with the terminal adjacent to both; restrictions 4, 5, 7 are the same counts as in Lemma 2.1. Membership of the restricted problem in NP (needed for "NP-complete" in Theorem B(a)) rests on this step.
- **Verdict**: CLARIFY.
- **Reason**: The step is load-bearing for an NP-completeness claim, is stated without proof, and has the form of a proof by unspecified analogy, which the skill flags. It is also not in the table.
- **Path forward**: add one sentence to Lemma 2.1 (or after it) giving the three-vertex test, and cover it in the Lemma 2.1 row.

### F6: the Lean paragraph (blocking: coverage; the label is not reproduced here)
- **Pass**: negative
- **Location**: lines 379–398; table rows 431–432.
- **Quote**: "All these declarations print only `propext`, `Classical.choice` and `Quot.sound` as axioms (`HornIndepAudit`)."
- **Stated label**: PROVEN (Lean), finite content.
- **Evidence present**: five files read in full (SHA-256 in the "What was run" section). Textual scan: no `sorry`, `admit`, `axiom` declaration, `native_decide`, `unsafe`, `implemented_by` or `extern` in any of them (the only matches for "axiom" are the 41 `#print axioms` lines and docstrings). `git log` (read-only): the five files have not changed since commit `d1d8e2bd1` (2026-12-18 15:43). The 2026-12-18 audit report records, in its Addendum, a build with no `sorry` and no `native_decide`, and an axiom print of 41 declarations; `HornIndepAudit.lean` has 41 `#print axioms` lines now.
- **What I can confirm without a build**: each statement the paragraph attributes to the Lean files is the statement of a declaration:
  `Blocks.lower` and `Blocks.upper` (every cover T has |W| ≤ |T| + α(G); some cover has |T| + α(G) = |W|), instantiated by `Paths.delta_eq` and `ThreeVertex.delta_eq`;
  `Blocks.value_iff_exists_indepSet` (one `↔`: `B.toHC.Value k ↔ ∃ s, G.IsNIndepSet k s`, with `Value k := ∃ T, Covers T ∧ T.card + k ≤ Fintype.card W` and `k : ℕ`) and the Paths and ThreeVertex instances;
  restriction 2 (`support_degree_two`), 4 (`outer_eq_empty`), 5 (`head_in_one_triple`), 6 (`Paths.outer_in_one_triple`, Theorem A only), 7 (`pair_in_one_triple`, stated for ordered pairs), typing (`wellTyped`);
  restrictions 1 and 3 in block-local form (`mem_support` for neighbour sets, `Paths.side_alternates`, `block_deficiency`);
  restriction 8 for the explicit matching (`Paths.restriction_eight`, `ThreeVertex.restriction_eight` with `owners`) and the existential form `restriction_eight_exists`, with `HC.Paid` matching the §1 definition, and the matching maximum (`Blocks.Owners.isMaximumMatching`, `matching_isMaximum`);
  cardinalities (`Paths.card_outer`, `card_sup`, `card_support`, `card_triple`, `card_arcs`; `ThreeVertex.card_outer`, `card_terminals`, `card_support`, `card_triple`); existence of orientations (`exists_orientation`) and slot maps (`Paths.exists_slots`).
  The "not formalized" items (class NP, polynomial size and time, promise reading, Karp's theorem, restrictions 1 and 3 for connected components) are indeed absent from the files.
- **What I cannot confirm without a build**: that the modules compile, that no transitive dependency introduces an axiom beyond the three listed, and the printed axiom output itself. The PROVEN (Lean) label therefore rests on build records I did not produce:
  (a) the 2026-12-18 report's Addendum (41 declarations printed, each with the three core axioms);
  (b) a scratch log by the author, `horn-lake-build.log` in the session scratch directory (dated 2026-12-20 12:37, produced in the `lean` directory of the public checkout; author-supplied, not reproduced), together with the author's `lean-sha-before.txt` in the same directory, whose five Horn Independent Set digests equal the five I computed. I parsed the log: 41 `HornIndepAudit` print lines, each listing only `[propext, Classical.choice, Quot.sound]`; "Build completed successfully (18467 jobs)", "lake build exited 0"; no `sorry`, `error:` or `warning:` text. The log does not itself record the digests of the sources it built, and it sits in a scratch directory that a reboot can clear.
- **Actual label**: PROVEN (Lean) is supported if that earlier build record is accepted for these unchanged files. Items to repair:
  1. "All these declarations print only …" is wider than the audit file. Four declarations that carry statements the paragraph lists have no `#print axioms` line and are not dependencies of a printed declaration: `Paths.outer_eq_empty`, `ThreeVertex.outer_eq_empty` (restriction 4), `ThreeVertex.card_outer` and `ThreeVertex.card_terminals` (cardinalities). Four further named declarations (`Paths.restriction_eight`, `ThreeVertex.restriction_eight`, the two `matching_isMaximum`) have no print line either, but each is a one-line application of declarations that are printed directly or are dependencies of printed ones (`restriction_eight_exists` is built from `Owners.restriction_eight` and `Owners.isMaximumMatching`). Write "the 41 declarations printed by `HornIndepAudit`", or add the four to the audit file and record a build.
  2. Restriction 6 appears in the list "restrictions 2, 4, 5, 6, 7 and the typing" without "for Theorem A only"; `ThreeVertex` has no restriction 6, correctly, since it fails for Theorem B. Likewise the alternation of the sides (`Paths.side_alternates`) has no `ThreeVertex` counterpart; for Theorem B the sides are fixed by `blocks`.
  3. "The Lean route differs from §4 in three places": the third item (restrictions 1 and 3 are local) concerns §3.3, not §4. A fourth difference in §4 also exists: the Lean upper bound is the cover `C_I` of Lemma 5.1 (`Blocks.upper`), and Lemma 4.1's converse (Δ ≥ γ(X) for every X) is not stated in Lean.
  4. "Not formalized" omits Remark 1.1, Lemma 2.1's restriction checking, Proposition 2.2, the Clique → IS reduction, the literal-reading claim, and Lemma 4.1 as stated. These are covered by the sentence "The NP-completeness conclusions rest on the pen-and-paper proof", but the list reads as complete.
  5. The table row at 431 omits the `Value k ↔ ∃ independent set` statement and the existence of orientations and slot maps, both asserted in the body (old row O12a listed existence).
- **Verdict**: CLARIFY.
- **Path forward**: the five edits above; and keep a build record in the repository (or cite one by path) that pins the five SHA-256 values listed under "What was run" next to the 41 printed lines. The author's scratch log above would serve if it is preserved with those digests.

### F7: label coverage of §9 (blocking)
- **Pass**: negative
- **Location**: lines 75–76, 193–195, 408–409, 421, 431, 433.
- **Findings**:
  1. Line 75–76 "The set W is a cover, so Δ ≥ 0." is a mathematical claim used in Lemma 2.1 (line 132), with no reason and no row. The reason is that every edge kind contains an outer vertex.
  2. The counts of §3 (lines 193–195 and 205–206) are unlabelled and not in a row; Lemma 5.1 uses them (size of C_I).
  3. Lines 408–409 "The W[P] proof note [2] proves W[P]-completeness of the same abstract problem in the support deficiency" is a claim about another document, with no label and no row. It is true of [2] as written (its Theorem (a), (b), §1.2), but [2]'s own verification paragraph is a `{{NEEDS_UPDATE}}` placeholder.
  4. Row 433 carries the label "cited, context only; not used", which is not one of the five labels. A cited theorem is either a PROVEN input or not stated as fact.
  5. The restriction-2 half of the literal-reading sentence (lines 36–38) and the `Value k ↔` Lean statement are not in the table (see F2, F6).
- **Verdict**: CLARIFY.
- **Path forward**: add one-clause reasons and rows; label rows 433 and the [2] bullet "PROVEN (cited from [3] / [2]), context only" or reword the bullets so that they state no result.

## Observations (non-blocking)

- **O1** The Lean docstrings (`HornIndepCore` lines 11–13, `HornIndepMatching` line 11, `HornIndepPaths` line 10, `HornIndepThreeVertex` line 10) and the checker docstring (line 6) refer to `docs/proofs/horn-np-complete-2026-12-18.md`, not to the new note. §§3–5 are identical, so the cross-references stay valid by content; the file names are the old note's.
- **O2** [3]: DOI `10.1007/978-3-319-65340-2_56` and arXiv `1705.05335` match the library records (a lookup in the project's document library matched the arXiv id to corpus `msim17-…-arxiv1705-05335v1` and the DOI to `horn-maxsat-epia17-published`). "Reduction 2 (MaxIS ≤P HornMaxSAT)" is confirmed in the arXiv v1 text: "For any (u, v) ∈ E, add a hard clause (¬x_u ∨ ¬x_v). For each u ∈ V, add a soft clause (x_u)." The published corpus is the Monash record page (it carries editors, pp. 681–694, LNCS vol. 10423, the DOI), not the Springer chapter, so the number "Reduction 2" is not confirmed in the published text, only in the arXiv and the Monash preprint corpora (`horn-maxsat-msim-epia17-preprint`). The reference line gives the published title with the arXiv id (the arXiv title differs); it omits the proceedings title, volume and pages. Acceptable as context-only; "(Reduction 2 of the arXiv version)" would be exact.
- **O3** [1] (Karp): the line is acceptable as stated. The scan is 19 pages (pdfinfo), so pp. 85–103 is consistent; printed page numbers are visible on the pages I viewed (88–94, 103); the first scan page (p. 85) is the title page and carries no printed number. The note says editors and publisher were not on the pages read; I checked the scan's pages 1, 4–10, 19 and none carries them, nor the volume title or the year. The summary returned by one web search (it lists Springer, DBLP, BibSonomy and IRISA records; I read the summary, not the records) gives Plenum Press 1972, pp. 85–103, editors R. E. Miller and J. W. Thatcher; it adds that the Springer page also credits J. D. Bohlinger, and that DBLP lists only Miller and Thatcher. The note's disclosure is accurate; nothing is claimed beyond it.
- **O4** §7: "(0 of 46 graphs)" and "(46 of 46)". The checker counts a graph as rejected for `drop_terminal` only if the restriction checks pass and Δ ≠ α, so 46/46 states both; the figure 46 is the number of atlas graphs with 3–5 vertices and at least one edge (checker lines 407–414), which §7 does not say.
- **O5** "Polynomial in n + m" (lines 208–211) counts graph size; the copied threshold k is linear in its bit length. Immaterial.
- **O6** Lines 38–39 "The construction of §3 follows the construction of the August document" is a provenance statement about a document the reader does not have. I checked it against `docs/references/horn-coupling-2026-08-31/…occurrence-simple-path…` §2 (for A) and `…horn-coupling-hardness-theorem…` §2 (for B); it holds. It is bookkeeping and could be tagged as such. The words "designated" and "natural" (line 51) occur in two different August documents (hardness theorem item 5; occurrence-simple §3), not in one.
- **O7** The quotation of the August list (lines 22–31) is verbatim against `modular-schur-occurrence-simple-path-horn-hardness-theorem-2026-08-31.md`, lines 9–18.
- **O8** Lean `Value k` takes `k : ℕ`; the note's HC takes an integer k. The Lean statement is therefore the k ≥ 0 case, which is the case in which the IS reduction is correct (F1).
- **O9** §9 labels the body PROVEN (pen-and-paper). Under the project rule PROVEN requires the adversarial audit, and this report is that audit; the label is stateable only on a CERTIFIED verdict, and the placeholder paragraph (outside this audit) must be updated at that time to cite this report and the audited SHA.
- **O10** Lemma 2.1 treats the edge list as a set; a repeated support pair would change "|K| − 1 edges". The constructions of §3 produce no repeated edge. Immaterial.

## Weasel words

Searched the target, case-insensitively and again with whole-word matching, for the fifteen terms of the task (the project's banned list and the skill's weasel list) and for the near-synonyms immediate, evident, straightforward, simply, likewise, and "same argument".

- Banned list: no occurrence in the target.
- Related phrases: line 138 "in the same way" (F5); line 230 "(a), (b): immediate from §3.1 and §3.2, which introduce each head only in its own triple and never in a support pair" (the reason is in the sentence; fine); line 352 "The same argument with §3.2 in place of §3.1, Lemma 3.3 for B, and Proposition 4.4 and Lemma 5.1 for B" (names every lemma; each of those lemmas has an explicit B case; fine).
- The four multi-word phrases of the task were also searched on whitespace-normalised text, in case a line break split them: none occurs. The target quotes the Lean `↔` only as code (line 388).

## Scope conflation

- The literal-reading claim is a statement about the family of §3 instances and holds only for m ≥ 1 (F2).
- The abstract says Independent Set is cited; the body cites Clique (F4).
- The Lean paragraph proves restrictions 1 and 3 per block, not per connected component; the note says so (line 390–391 and 397–398) and the table row says so. Restriction 6 is Theorem A only (F6).
- The abstract states Theorem B as "NP-completeness when every support component is a path with three vertices". Theorem B(a) also requires restrictions 4, 5, 7. The abstract's class is larger than Theorem B's class, so the abstract statement is implied by Theorem B(a) (NP membership plus hardness on a subclass); it is less specific, not stronger.

## Lean sorry graph

No `sorry` or non-core axiom declaration appears in the five files (textual). No build was run, so the transitive closure is not reproduced here. See F6 for what is and is not confirmed, and the pins below.

## Underclaims

None of substance. (a) The note leaves "Lean `k : ℕ`" unstated (O8). (b) The remark "the proofs below do not use [the exclusion of position 0]" is true and could be a checked remark: allowing position 0 for ρ_out also gives Δ = α(G), restrictions 1–7 and restriction 8 on 24 test instances, and the proofs use only injectivity.

## Strengthen candidates

None.

## Label drift

- Old overall label "PROVEN (pen-and-paper), … conditional on O1" → new "PROVEN (pen-and-paper)" with a cited input. Supported by the page reading, subject to F3. The phrases "conditional on" and "relative to" do not occur in the target (checked on whitespace-normalised text, so a phrase split by a line break would be found); the Karp theorem is treated as a PROVEN input, which the project rule allows for a published theorem that exists, says what is claimed and is cited precisely (F3 concerns the last point).
- Old rows O3–O11 said "audited"; the new rows carry no "audited". The placeholder paragraph (not audited here) states that the rewrite has not been audited. The labels are stateable as PROVEN only after this audit (O9).
- Old O12a/O12b (Lean) → new §9 rows. The Lean row dropped "existence of orientations and slot maps" (F6 item 5).
- No stronger label than the old note's appears anywhere without evidence in the diff.

## Required before CERTIFIED

1. F1: define IS for k ≥ 0 (or positive k), or state the question as α(G) ≥ k.
2. F2: add "with at least one edge" to the literal-reading claim and its table row; align the restriction-2 sentence with the row.
3. F3 and F4: extend the Karp pinpoint to Definition 3 (p. 88) and Theorem 2 (p. 92) and say which definition of NP-complete is used; correct abstract line 15 to Clique.
4. F5: give the three-vertex check (one sentence) and cover it in the table.
5. F6: "the 41 declarations printed by `HornIndepAudit`" (or extend the audit file and re-run); restriction 6 for A only; "§3.3" for the third difference and the fourth difference; widen the not-formalized list; add the `Value k ↔` statement and existence lemmas to the Lean row; keep a build record that pins the five SHA-256 values (the author's scratch log would serve if preserved).
6. F7: reason for "W is a cover"; row for the counts; label or reword the [2] and [3] bullets; replace the label "cited, context only".
7. After the edits, update the placeholder paragraph with this report and the audited SHA.

## Hand re-derivation (steps checked by this referee; PROVEN (pen-and-paper) where no gap was found)

- Remark 1.1: x, y ↦ C is a bijection from 0/1 vectors onto subsets of W ∪ Z. A support-pair inequality fails at a vector only when x_w = 1 and y_z = 0, that is w, z ∉ C; an outer-pair inequality only when x_a = x_b = 1; a triple inequality only when x_a = x_b = 1 and y_z = 0; and in each case it fails whenever C misses every vertex of the edge. The objective is (|W| − |{w : x_w = 0}|) − |C ∩ Z| = |W| − |C|. The feasible set is not empty (x = y = 0, which is C = W).
- Clique to IS, loops and k = 1. Karp's graphs are G = (N, A) with A a set of arcs {u, v} (p. 103). For k ≥ 2 "a set of k mutually adjacent nodes" involves only pairs of distinct nodes, so a loop {u, u} = {u}, if the notation allows one, is never used; deleting all loops leaves a simple graph with the same k-cliques for every k ≥ 2. For k = 1 the answer depends only on whether N is non-empty (or on whether a loop exists, under the other reading), which is computed in polynomial time; the many-one reduction maps such an instance to a fixed IS yes-instance (one vertex, k = 1) or a fixed IS no-instance (one vertex, k = 2). So the reduction from Clique restricted to simple graphs and k ≥ 2 suffices, which is the note's sentence. For a simple graph G, a k-set is a clique of G when every two of its members are adjacent in G, and that is the condition that no two members are adjacent in the complement; so the k-cliques of G are the independent k-sets of the complement, and the complement is computed in O(|V|²) steps.
- Lemma 2.1: a connected graph with |K| − 1 edges is a tree; a tree with maximum degree at most 2 is a path (a single vertex when |K| = 1); its ends are the vertices of degree at most 1; the support graph is bipartite (W against Z), so a path with outer ends alternates outer vertex and terminal, and walking from one end tests the types of consecutive outer vertices. Restriction 3 is a maximum bipartite matching per component; restrictions 2 and 4–7 are counts. HC ∈ NP: a cover has at least 0 vertices, so Δ ≤ |W| and k > |W| is a no-instance; for k ≤ |W| the question is whether some cover has at most |W| − k vertices, and for k ≤ 0 the cover W (size |W| ≤ |W| − k) is a certificate.
- Lemma 3.3: M is a set of support pairs with distinct owners (w_{v,i+1} for the pair of s_{v,i}) and distinct terminals; any matching of the support graph has at most one pair per support terminal and the heads lie in no support pair, so |M| is maximum; the number of M-unmatched outer vertices is (4m + n) − 4m = n for A and 2n − n = n for B. (d): the components are the displayed paths (for D_v = 0 the single vertex w_{v,0}); the component of v has 2D_v + 1 outer vertices and ν = 2D_v, deficiency 1; an even position occurs only as ρ_out of an arc leaving v, an odd position only as ρ_in of an arc entering v, both maps injective, so each outer vertex is in at most one triple; for B the pair {a_u, b_v} comes from the unique arc u → v.
- Lemma 4.1: a cover C with X = W ∖ C contains N(X) and T(X), which are disjoint, so |W| − |C| ≤ γ(X); for any X the set C_X = (W ∖ X) ∪ N(X) ∪ T(X) is a cover of size |W| − γ(X) (no outer pairs).
- Lemma 4.2: maximal runs of consecutive indices have pairwise disjoint neighbourhoods (the terminal s_{v,k} is adjacent only to w_{v,k} and w_{v,k+1}); the four boundary cases give gains −1, 0, 0, +1, the last only for i = 0, j = 2D (|N(R)| = 2D, also for D = 0); so f(Y) = 1 only for Y = W_v and f(Y) ≤ 0 otherwise; Theorem B by direct count.
- Lemma 4.3 and Proposition 4.4: the inequality runs the right way (X′ ⊆ X gives T(X′) ⊆ T(X)); |T(X_S)| = |E(G[S])| because the sets W_v are disjoint and each arc gives one head; choosing one endpoint per edge of G[S] gives F with S ∖ F independent, so |S| − |E(G[S])| ≤ α(G); independent sets give the reverse inequality.
- Lemma 5.1: C_I is a cover (no edge of G lies inside I); its size is 4m + n − |I| for A and 2n − |I| for B; it is minimum by Proposition 4.4; each terminal in C_I is matched, with its owner in a block of I, outside C_I; no head is in C_I.
- §6 and Proposition 2.2: the chain Clique → IS → HC composes; class membership comes from Lemma 3.3(d) and Lemma 2.1; the two examples (one edge; arcs u → v, u → v′) have components of five vertices (A) and a_u in two triples (B).
- §§7 and 8 are not proofs and were checked as described in F6, O2–O4.

## What was run (all read-only on project files; my own checks are EMPIRICALLY VERIFIED with the scope stated per item, and they are not proofs; my scratch directory was deleted at the end)

- `shasum -a 256`: target `e14eeb71c168fc04b261c4a84a232ea0f5fc3667d0a88eb7cff6544e923284a2` (matches the expected value), old note and checker (digests in the header; both match), and the five Lean files:
  `161d39566fdba6215e9af54e8238f5d3c4e5a7965edad7d99143e877f2816544` (Audit),
  `f6e063ebbda1271eb83aa1d4520a22d177b343dad62f4c70aacab9ad781e5541` (Core),
  `c9b4e817131cff93c3df02042abb5bbe231a69fd175f47d07fca46c1c3b09575` (Matching),
  `4fca83cb4cdc157a31a1465500677bcbf745c182429dc75dbc9874d863c079e0` (Paths),
  `e3118025d29c93e8a6751451d8cbad941d09543af9337fdde7e6e7ec91a2ca19` (ThreeVertex).
- Section-by-section whitespace-normalised diff and word-level diffs of both notes (`uv run --no-project python -I`).
- Project checker, run twice (both runs printed the output below and PASS; the foreground run exited 0, the exit status of the first, background, run was not captured): `uv run scripts/check_horn_np_reduction.py --max-n 7` printed
  43690 subsets; 300 random instances; "9 of 400 random instances" for the paid-terminal clauses; controls collide 32/32,
  drop_terminal 46/46, wrong_owners 46/46, swap_typing 46/46, parallel_arc_B 46/46, head_in_support 46/46;
  1252 graphs, 7512 instances, 15024 exact solves; PASS (1 min 27 s). Every number quoted in §7 matches (43,690; 1,252; 7,512; 300; 400; 46/46; six controls).
- My own code, written from the note's text and not from the project checker (`uv run --no-project python -I`):
  - exact minimum-cover solver by branch and bound; validated against brute force over all subsets and against an enumeration of all 0/1 vectors of the integer program of Remark 1.1 on 1,500 random general instances (plus 400 in an earlier run): all agree (Remark 1.1 and the solver);
  - all 52 isomorphism classes of graphs with 1–5 vertices, 6 random orientations and slot maps each, both constructions: 624 instances. Per instance: typing and disjointness; the counts of §3; M consists of support pairs with distinct owners and has the size of a maximum matching (augmenting paths); M-unmatched outer vertices number n; heads and support terminals partition Z; restrictions 1–7 in the §0 readings (B: three-vertex shape and 2, 3, 4, 5, 7); the literal all-components reading is violated for every instance with m ≥ 1 and satisfied for m = 0; Δ = α(G); Δ unchanged after forbidding every paid terminal for M (restriction 8);
  - the same restriction tests through the Lemma 2.1 algorithm (path walk with the alternation test, no size cutoff) on 372 built A-instances (all 52 classes × 6, plus 60 random graphs on 6–9 vertices; largest component 29 vertices); this closes a gap in my first harness, which skipped alternation on components above 8 vertices;
  - Lemma 2.1's algorithm against brute-force definitions of restrictions 1–7 on 6,000 random instances (both outcomes occur for every restriction), and the HC-in-NP certificate logic for every k in [−3, |W| + 3]: all agree;
  - the IS-to-HC yes/no map for k in [−3, n + 3] on the 18 graphs with at most 4 vertices, both constructions: agreement for every k ≥ 0, disagreement for every k < 0 (F1);
  - Lemma 4.2 on all 43,690 subsets of paths with D ≤ 7; Lemma 4.1 (Δ = max γ(X)) on 36 small instances; the variant that allows slot position 0 on 24 instances; the extremal cases stars K₁,₄–K₁,₆ with the centre as tail and as head, C₆, K₃,₃ in two orientations, K₄ with a pendant vertex;
  - Proposition 2.2: both examples built (one-edge graph: components of five vertices, restrictions 1–7 hold; arcs u → v, u → v′: components of three vertices, restriction 6 false, 4, 5, 7 true);
  - own negative controls (path with a terminal removed: restrictions pass 20/20, Δ ≠ α 20/20; head in a support pair rejected 20/20; repeated slot violates restriction 6).
- Karp scan (a scanned copy of the paper, 19 pages by pdfinfo), pages 1, 4–10 and 19 viewed as images.
- Library (a listing, a search, a full-text read and a lookup of the project's document library) for [3]; one web search for the Karp volume's editors and publisher after the library had no bibliographic record.
- Lean files read in full; textual scan for `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`; `git log` (read-only) for the file history. No `lake`, no Lean build.
- Link check: every relative link in the target (the script, the five Lean modules, [2], the old note) names a file that exists. The proofs do not depend on any document outside the note; the August documents are not linked, and nothing the proofs use is only there.

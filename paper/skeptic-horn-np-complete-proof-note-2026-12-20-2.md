# Math Skeptic Audit (pass 2): NP-completeness of abstract Horn coupling, proof-note rewrite

**Target**: [horn-np-complete-proof-note-2026-12-20.md](horn-np-complete-proof-note-2026-12-20.md)
**Date**: 2026-12-20
**Verdict**: NEEDS WORK (two blocking findings, both in the Lean paragraph of §7: F6, one coverage sentence that is false as worded for nine named declarations, and F10, a parenthesis that is false on its universal reading; the other six findings of pass 1 are resolved; four non-blocking CLARIFY items, F8, F9, F11, F12)
**Claims audited**: 22 (16 confirmed, 0 downgraded, 0 upgraded, 0 to restate, 6 to clarify of which 2 block, 0 strengthen candidates)
**Verdict applies to**: SHA-256 `22c46225abd81ce5127a13ca13480339c869748d31f92ff0c50eaf9c83b62cf4` (commit `77b74c26f`), verified with `shasum -a 256` before and after the audit.
**Pass-1 report**: [skeptic-horn-np-complete-proof-note-2026-12-20.md](skeptic-horn-np-complete-proof-note-2026-12-20.md), SHA-256 `5a3e721065f305eeb63232219a7c3593b76255f6a04646c76ab0ceb4fb323e92`, audited text `e14eeb71c168fc04b261c4a84a232ea0f5fc3667d0a88eb7cff6544e923284a2` (commit `7ea714e54`).
**Out of scope by instruction**: the closing paragraph that begins `{{NEEDS_UPDATE}} Verification status` (lines 462 to 465).
**Lean**: no `lake` and no `lake-build` was run, and neither worktree was written to. The five modules were recompiled from source with the toolchain's `lean` binary into a scratch directory (see "What was run"; this is not the 18467-job library build).

Other pins: build record `docs/audits/horn-np-lean-build-2026-12-20.md` `c98ea3b863e53a42e3dc2ba4c997a6cd2fd59d92badd061bfc39952a4f0581b2`;
checker `scripts/check_horn_np_reduction.py` `293136d97c2eccf640f7ba273c927743ad6691de3c5158ad2876fce02a7c3fb0` (unchanged since pass 1);
Lean files `lean/ModularSchur/HornIndep{Core,Matching,ThreeVertex,Paths,Audit}.lean`, last changed in commit `d1d8e2bd1` (2026-12-18), digests listed in "What was run".

## Summary

**What stands.** The `git diff 7ea714e54 77b74c26f` for the note has hunks only in the abstract, §0, §1, §2 (Lemma 2.1), the counts parentheses of §3.1 and §3.2, §7, §8, §9 and the references. §3.3, §4, §5 and §6 are byte-identical to the pass-1 text, so the pass-1 hand re-derivation of Lemmas 3.3, 4.1 to 4.3, Proposition 4.4, Lemma 5.1 and the proofs of the theorems stands. Findings F1 to F5 and F7 of pass 1 are resolved: each was checked against the revised text and, where it is a mathematical claim, re-tested by code (instance counts under "What was run"). The new passages are correct: the cover argument for Δ ≥ 0, the nonnegative-k definition of Independent Set, the Karp chain (Definition 3, Theorem 2, Definition 5, Main Theorem item 3), the Theorem B class check, the counts, and the literal-reading statement scoped to graphs with an edge.

**Largest overclaim risk.** The Lean paragraph (lines 410 to 412) replaced "All these declarations print only …" by "the statements above are those of these 41 declarations and of declarations that they use". That sentence is false for restriction 4 (`outer_eq_empty` in `Paths` and in `ThreeVertex`; also `Blocks`) and for the two Theorem B counts `ThreeVertex.card_outer` and `ThreeVertex.card_terminals`: the dependency closure of the 41 printed declarations contains none of them (computed over all 130 theorems of the five modules, see F6). Four more statements, the instance-level forms of restriction 8 and of "M is a maximum support matching" (`Paths.restriction_eight`, `ThreeVertex.restriction_eight`, `Paths.matching_isMaximum`, `ThreeVertex.matching_isMaximum`), are one-line applications of declarations that are in the closure, so their content is covered but they have no print line of their own. All nine theorems are sorry-free and list only `propext`, `Classical.choice`, `Quot.sound` (printed in this audit), so the label PROVEN (Lean) is right; the coverage sentence is not. The first five are the same declarations as in pass 1.

**Largest underclaim.** None of substance.

**Recommendation.** Make the edits in "Required before CERTIFIED": one sentence and one parenthesis of the same paragraph, or the print lines. The non-blocking items F8, F9, F11, F12 may be taken or left. A third look needs only a diff against this SHA.

## Diff since pass 1 (read in full: `git diff 7ea714e54 77b74c26f -- <note>`)

Hunks, with the pass-1 finding each addresses:

| Hunk | Lines (revised) | Addresses |
|---|---|---|
| Abstract: Clique cited from [1], IS follows in §1 | 15–16 | F4 |
| §0 formal restatement: "any instance of §3 that comes from a graph with at least one edge", "(one for each edge)" | 34–42 | F2 |
| §1 Δ: "W is a cover, because every edge contains an outer vertex", "Δ ≤ |W|" | 76–78 | F7 |
| §1 IS: nonnegative k, "yes when α(G) ≥ k", NP-complete defined by Karp Def. 3, Theorem 2, composition | 103–121 | F1, F3 |
| §2 Lemma 2.1: paragraph for the class of Theorem B | 147–152 | F5 |
| §3.1 and §3.2 counts parentheses | 207–210, 220–222 | F7 |
| §7 "(46 of 46: the control applies to 46 graphs)" | 390–391 | F7 (part) |
| §7 Lean paragraph rewritten | 395–421 | F6 |
| §8 [3] and [2] bullets | 428–432 | F7 |
| §9 table rows | 439–457 | F7 |
| References [1] and [3] | 469–479 | F3, F7 |

No hunk touches §3.3, §4, §5, §6, Theorems A and B, Proposition 2.2 or Remark 1.1. No edit changes a theorem statement. Edits that the author's list does not name, none mathematical: reference [3] gains the volume, the page range and "(the reduction is cited from the arXiv version)"; the "Readings" row of §9 gains "the statement that the construction of §3 follows the August document"; the §8 W[P] bullet no longer says "proves".

## Claim ledger (pass-2 scope: every changed passage and what depends on it)

| ID | Location | Claim | Stated label | Supported label | Verdict |
|----|----------|-------|--------------|-----------------|---------|
| B1 | 15–16 | NP-completeness of Clique is taken from [1]; that of IS follows in §1 | cited input; PROVEN (pen-and-paper) for the step | same | OK |
| B2 | 34–42, 445 | For every instance of §3 from a graph with at least one edge, the literal all-components reading of restrictions 1 and 3 fails (and of 2 if "support terminal" means every terminal) | PROVEN (pen-and-paper) | PROVEN (pen-and-paper); also EMPIRICALLY VERIFIED on 94 of 94 instances, both constructions, graphs with 1–5 vertices | OK |
| B3 | 76–78, 442 | W is a cover; Δ ≥ 0; Δ ≤ |W| | PROVEN (pen-and-paper) | same (reason given in the text) | OK |
| B4 | 103–121, 441 | IS (k ≥ 0) is in NP; Clique reduces to IS with the same k; the NP-hardness chain | PROVEN (pen-and-paper), Clique input cited | same | OK |
| B5 | 106–114 | "NP-complete" has its usual meaning (Karp Def. 3, p. 88); Cook Theorem 2 (p. 92); Clique complete (Def. 5, p. 93; Main Theorem item 3, p. 94); composition of polynomial-time reductions | cited input | cited input, pages checked against the scan | CLARIFY, non-blocking (F11) |
| B6 | 125–145 | Lemma 2.1 for Theorem A and HC in NP (text unchanged) | PROVEN (pen-and-paper) | same | OK |
| B7 | 147–152, 446 | The class of Theorem B is checkable in polynomial time; the restricted problem of Theorem B(a) is in NP | PROVEN (pen-and-paper) | same; test: 1,188 instances, 0 disagreements | OK |
| B8 | 207–210, 447 | Counts of §3.1 | PROVEN (pen-and-paper) | same; 208 instances | OK |
| B9 | 220–222, 447 | Counts of §3.2 | PROVEN (pen-and-paper) | same; 208 instances | OK |
| B10 | 390–391, 454 | Drop-terminal control: 0 of 46 flagged by restrictions, 46 of 46 rejected by Δ ≠ α(G) | EMPIRICALLY VERIFIED, "the control applies to 46 graphs" | EMPIRICALLY VERIFIED; the 46 graphs are not identified (the script's docstring: graphs with 3 to 5 vertices and an edge) | CLARIFY, non-blocking (F8) |
| B11 | 400–409, 455 | The statements Lean proves (Δ = α(G) bounds; `Value k` for natural k; orientations and slot maps exist; restrictions 2, 4, 5, 7 and typing for both, 6 and alternation for A only; 1 and 3 block-local; 8 for M with M maximum; cardinalities) | PROVEN (Lean) | PROVEN (Lean): each item matched to a declaration (map under "Lean paragraph: statement-to-declaration map") | OK (coverage of the print: see B13) |
| B12 | 410–411 | `HornIndepAudit` prints 41 axiom lines, each listing only `propext`, `Classical.choice`, `Quot.sound` | PROVEN (Lean) evidence | reproduced: fresh compile of the five modules prints 41 lines, same names in the same order as the build record | OK |
| B13 | 411–412, 455 | "the statements above are those of these 41 declarations and of declarations that they use" | PROVEN (Lean), core axioms only | false for nine declarations: restriction 4 (three), two Theorem B counts, four instance-level forms of restriction 8 and of M maximum | CLARIFY, **blocking** (F6) |
| B14 | 412–417 | Four differences between the Lean route and §§3 to 5 | PROVEN (Lean) route description | matches `Blocks.lower`, `Blocks.upper`/`coverOf`, `Paths.blocks.gain_lt`, block-local restrictions | OK |
| B15 | 417–421, 456 | Not formalized: the list | scope statement | each item absent from the five files | OK |
| B16 | 428–430, 457, 476–479 | [3] reduces Maximum Independent Set to Horn MaxSAT (Reduction 2, arXiv version); LNCS vol. 10423, pp. 681–694 | PROVEN (cited from [3]); not used | confirmed in the library: arXiv v1 "Reduction 2 (MaxIS ≤P HornMaxSAT)"; Monash record "Volume 10423", "p. 681-694" | OK |
| B17 | 431–432 | [2] treats the same abstract problem with the support deficiency as parameter | no mathematical claim | no claim | OK |
| B18 | 439–457 | §9 table: one label per row | one label each | 15 of 17 rows carry one label, none two; 2 rows carry "bookkeeping" or "not formalized" | CLARIFY, non-blocking (F12) |
| B19 | 469–479 | References [1] (pp. 88, 92, 93, 94, 103) and [3] | bibliographic | pages checked; [3] checked in library | OK |
| B20 | `docs/audits/horn-np-lean-build-2026-12-20.md` | Build record: command, result, five SHA-256, 41 lines | bookkeeping | consistent with sources, the audit file and the public checkout's saved log | CLARIFY, non-blocking (F9) |
| B21 | §3.3, §4, §5, §6 | unchanged since pass 1 | PROVEN (pen-and-paper) | identical text, pass-1 re-derivation stands; pass-2 tests agree (Δ = α(G) 416 of 416; restriction 8 for M 104 of 104) | OK |
| B22 | 407 | "(restriction 6 fails for Theorem B)" inside the PROVEN (Lean) description | PROVEN (Lean) sentence carrying a pen-and-paper remark | PROVEN (pen-and-paper) as "need not hold" (Proposition 2.2); false as a universal | CLARIFY, **blocking** (F10) |

## Findings

### F1: IS defined with "an integer k" (pass 1) — resolved
- **Pass**: negative
- **Location**: lines 103–105, 119–121; sweep of the whole note
- **Quote**: "Given a finite simple graph G = (V, E) and a nonnegative integer k, is there a set of k pairwise non-adjacent vertices? Write α(G) for the largest size of such a set; the answer is yes when α(G) ≥ k." and "So Clique reduces to IS with the same k (a positive integer is a nonnegative integer)".
- **Stated label**: PROVEN (pen-and-paper)
- **Evidence present**: the definition; §6 lines 361–363 ("if α(G) ≥ k then Δ ≥ k, and if α(G) < k then Δ < k"); Lean `value_iff_exists_indepSet` with `k : ℕ`
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: OK
- **Reason**: with k ≥ 0 the two sentences of §6 hold. Test (EMPIRICALLY VERIFIED, scope: all 52 isomorphism classes of graphs with 1–5 vertices, both constructions, 4 random orientations and slot maps each, k from 0 to n + 3): HC value for threshold k has the same truth value as "G has k independent vertices" in 3,512 of 3,512 cases. The other occurrences of "integer" are line 70 (HC threshold, any integer, handled by Lemma 2.1 for k ≤ 0 and k > |W|), line 82 (the name of Remark 1.1) and line 109 (Karp's "positive integer k"). None is a defect.
- **Path forward**: none.

### F2: literal-reading sentence ambiguous, fails for edgeless G (pass 1) — resolved
- **Pass**: negative
- **Location**: lines 34–42; table row line 445
- **Quote**: "the statement does not hold for any instance of §3 that comes from a graph with at least one edge: the terminals that carry the full triples (one for each edge) lie in no support pair, so they are isolated vertices with no outer vertex (Lemma 3.3(a), (b)), and they violate restrictions 1 and 3 on that reading, and restriction 2 if "support terminal" also means every terminal."
- **Stated label**: PROVEN (pen-and-paper), basis Lemma 3.3(a), (b)
- **Evidence present**: Lemma 3.3(a), (b); the heads exist exactly for the arcs
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: OK
- **Reason**: the scope clause and the restriction-2 half are now in the sentence and in the table row. Test: both constructions, graphs with 1–5 vertices, 104 instances: 94 of 94 instances from a graph with an edge violate restrictions 1, 2 (every-terminal reading) and 3 on the literal reading, and 10 of 10 from an edgeless graph satisfy all three. The "(one for each edge)" is correct (one head per arc).
- **Path forward**: none.

### F3: Karp pinpoint did not carry the NP-hardness claim (pass 1) — resolved
- **Pass**: negative
- **Location**: lines 106–114, 441, 469–473
- **Quote**: ""NP-complete" has its usual meaning: in NP, and every language in NP reduces to it by a polynomial-time reduction (Karp [1], Definition 3, p. 88). … Every language in NP reduces to Satisfiability (Theorem 2, Cook's theorem, p. 92, as Karp states it), and the composition of two polynomial-time reductions is a polynomial-time reduction; so every language in NP reduces to Clique."
- **Stated label**: cited input; PROVEN (pen-and-paper) for the derivation
- **Evidence present**: scan pages viewed: p. 88 (Definition 3: L ∝ M if some f ∈ Π maps every x ∈ L into M and every x ∉ L outside M), p. 92 (Theorem 2 (Cook): "If L ∈ NP then L ∝ SATISFIABILITY"), p. 93 (Definition 5: L is complete if L ∈ NP and SATISFIABILITY ∝ L), p. 94 (Main Theorem, item 3: CLIQUE, input "graph G, positive integer k", property "G has a set of k mutually adjacent nodes")
- **Actual label**: PROVEN (pen-and-paper), input cited from [1]
- **Verdict**: OK
- **Reason**: the chain Cook (p. 92) → Definition 5 and Main Theorem 3 (pp. 93, 94) → composition gives "every language in NP reduces to Clique", and the complement step gives IS. All four pinpoints say what is claimed. Residual wording points are non-blocking (F11).
- **Path forward**: none required.

### F4: abstract attributed Independent Set to the literature (pass 1) — resolved
- **Pass**: negative
- **Location**: lines 15–16
- **Quote**: "The NP-completeness of Clique is taken from the literature [1]; that of Independent Set follows from it in §1."
- **Stated label**: cited input
- **Evidence present**: §1 lines 103–121
- **Actual label**: cited input (Clique); PROVEN (pen-and-paper) for the step to IS
- **Verdict**: OK
- **Reason**: matches the body and the §9 row.
- **Path forward**: none.

### F5: Theorem B class membership in NP carried by "in the same way" (pass 1) — resolved
- **Pass**: negative
- **Location**: lines 147–152; table row 446
- **Quote**: "*The class of Theorem B (below) is also checkable in polynomial time, so the restricted problem of Theorem B(a) is in NP.* Compute the components as above. Every component must have exactly three vertices, one in P, one in Z and one in Q, and the support pairs of the component must be the two pairs joining the terminal to the two outer vertices. Restrictions 4, 5 and 7 are checked by the counts of Lemma 2.1. Membership in NP follows as for HC, since a certificate is a cover and the class is checked first."
- **Stated label**: PROVEN (pen-and-paper), row "Lemma 2.1 …"
- **Evidence present**: the paragraph; Lemma 2.1's component and counting steps
- **Actual label**: PROVEN (pen-and-paper)
- **Verdict**: OK
- **Reason**: the paragraph matches the class definition of Theorem B(a) (lines 169–174): components are those that contain an outer vertex, three vertices of types P, Z, Q with both support pairs, plus restrictions 4, 5, 7. Test: my implementation of this paragraph against a separate definition-level check on 1,188 instances (every graph with 1–4 vertices, 6 random orientations each, and for each built B instance the instance itself, 6 single mutations and 4 double mutations drawn from: dropped or added support pair, added outer pair, duplicated triple, second triple on a terminal, added stray outer vertex, retyped outer vertex, added support terminal, duplicated support pair): 315 in the class, 873 outside, 0 disagreements; all 208 built B instances of the main sweep are in the class. The membership of the restricted problem of Theorem A in NP is stated in Theorem A(b) and in the table row ("HC and the restricted problems of Theorems A and B are in NP"); the Lemma 2.1 statement itself says only "HC is in NP". The step (class in P, HC in NP, so the restricted language is in NP) is the same one-line argument; non-blocking.
- **Path forward**: none required.

### F6: Lean paragraph coverage (pass 1) — partly resolved; one sentence is false
- **Pass**: negative
- **Location**: lines 410–412 and the table row at line 455
- **Quote**: "The module `HornIndepAudit` prints the axioms of 41 declarations, and each print line lists only `propext`, `Classical.choice` and `Quot.sound`; the statements above are those of these 41 declarations and of declarations that they use."
- **Stated label**: PROVEN (Lean), core axioms only, finite content; "the 41 declarations printed by `HornIndepAudit`"
- **Evidence present**: `HornIndepAudit.lean` lines 46–89 (41 `#print axioms` lines); the build record; the fresh compile of this audit
- **Actual label**: PROVEN (Lean) for all listed statements; "core axioms only, the 41 declarations printed" covers every listed statement except those named below
- **Verdict**: CLARIFY (**blocking**: a stated fact is false)
- **Reason**: the other pass-1 sub-points are resolved. Checked: the count (41) and the three axioms on every print line (reproduced); restriction 6 and alternation for Theorem A only; "four differences" (merged lower bound `Blocks.lower`; the other half is `Blocks.upper` through `coverOf`, which is the cover C_I of Lemma 5.1; block gain by an injection in `Paths.blocks.gain_lt`; block-local restrictions 1 and 3); the longer not-formalized list; `Value k` for natural k with one `↔`; `exists_orientation` and `Paths.exists_slots`. The remaining defect: the paragraph lists restriction 4, restriction 8 for the explicit matching with that matching maximum, and the cardinalities of §3 among the statements covered, and says the statements are "those of these 41 declarations and of declarations that they use". A meta-program (run in scratch against the freshly compiled modules) took every theorem named under `ModularSchur.HornIndep` in the five modules (130, counting generated structure and equation lemmas) and computed the transitive closure of constants used by the 41 printed declarations: 90 theorems are in it, 40 are not. Of the 40, 27 are generated (`mk.inj`, `mk.injEq`, `mk.sizeOf_spec`, `eq_1`, `congr_simp`, and the structure field `Paths.Slots.out_pos`); 4 are `support_terminal_not_triple` (three) and `ThreeVertex.head_not_support`, which the paragraph does not claim; the remaining 9 are statements the paragraph does claim:
  - restriction 4, no content outside the definition (`rfl`): `Blocks.outer_eq_empty`, `Paths.outer_eq_empty`, `ThreeVertex.outer_eq_empty`;
  - the Theorem B counts |W| = 2n and n + m terminals: `ThreeVertex.card_outer`, `ThreeVertex.card_terminals`;
  - instance-level forms of restriction 8 for the explicit matching and of "M is a maximum support matching": `Paths.restriction_eight`, `ThreeVertex.restriction_eight`, `Paths.matching_isMaximum`, `ThreeVertex.matching_isMaximum`. Each is a one-line application of `Blocks.Owners.restriction_eight` (in the closure, used by the printed `restriction_eight_exists`) or of `Blocks.Owners.isMaximumMatching` (printed), so their content is carried by printed or used declarations, but the instance-level forms have no print line.
  
  The first five have no printed or used declaration at all. A `#print axioms` run on each of the nine in this audit lists only `propext`, `Classical.choice` and `Quot.sound`, so the claims hold and the label PROVEN (Lean) stands; what fails is the sentence that the record covers them.
- **Path forward**: either (a) add `#print axioms` lines for the nine (at least for the five that have no printed or used carrier) to `HornIndepAudit.lean`, rebuild, and update the five pins and the build record; or (b) change the sentence to "…the statements above are those of these 41 declarations and of the declarations they use, except restriction 4 (`outer_eq_empty` in `Blocks`, `Paths` and `ThreeVertex`, each proved by `rfl`) and the Theorem B counts `ThreeVertex.card_outer` and `ThreeVertex.card_terminals`, which have no print line; the instance-level forms `Paths.restriction_eight`, `ThreeVertex.restriction_eight`, `Paths.matching_isMaximum` and `ThreeVertex.matching_isMaximum` apply printed or used declarations to the explicit owner map and have none either", and add the same exception to the table row (these stay PROVEN (Lean); "core axioms only" is then stated for the 41 declarations and what they use, and for the nine only by the audit of 2026-12-20, which is not in the note).

### F7: §9 label coverage (pass 1) — resolved
- **Pass**: negative
- **Location**: lines 76–78, 207–210, 220–222, 428–432, 442, 447, 455, 457
- **Quote**: "The set W is a cover, because every edge contains an outer vertex, so Δ ≥ 0; and Δ ≤ |W|, because a cover has at least 0 vertices." and the row "Reduction of Maximum Independent Set to Horn MaxSAT [3], Reduction 2 | PROVEN (cited from [3]); not used in the proofs | §8".
- **Stated label**: PROVEN (pen-and-paper) / PROVEN (cited)
- **Evidence present**: reasons in the text; rows added for the cover claim, the counts, `Value k`, restriction 4 and the Lean existence statements
- **Actual label**: as stated
- **Verdict**: OK
- **Reason**: every edge kind ({w, z}, {a, b}, {a, b, z}) contains an outer vertex, so W is a cover; a cover has at least 0 vertices. Counts derive from the stated per-path counts (4m + n, 4m support terminals, 8m support pairs, m triples; 2n, n + m, 2n, m), checked on 416 instances. The §8 [3] bullet is now context with a cited label; the W[P] bullet no longer says "proves", so it carries no claim. The "46 of 46" point is F8.
- **Path forward**: none.

### F8: the 46 graphs are not identified (new, non-blocking)
- **Pass**: negative
- **Location**: lines 389–391
- **Quote**: "The path with one terminal removed is not flagged by the restriction checks (0 of 46 graphs) and is rejected by Δ ≠ α(G) (46 of 46: the control applies to 46 graphs)."
- **Stated label**: EMPIRICALLY VERIFIED
- **Evidence present**: the checker; its docstring says the controls are applied to "graphs (with 3..5 vertices and an edge)"; 4 + 11 + 34 = 49 graphs with 3 to 5 vertices, minus 3 edgeless = 46
- **Actual label**: EMPIRICALLY VERIFIED, scope "the 46 graphs with 3 to 5 vertices and at least one edge, one random orientation each"
- **Verdict**: CLARIFY (non-blocking)
- **Reason**: "the control applies to 46 graphs" is true but repeats the count without saying which graphs. The control is evidence about the checker's sensitivity, not a premise of any theorem, so the label of the theorems is unaffected.
- **Path forward**: replace the clause by "(46 of 46 graphs with 3 to 5 vertices and at least one edge)".

### F9: build record and its link to the note (new, non-blocking)
- **Pass**: positive
- **Location**: `docs/audits/horn-np-lean-build-2026-12-20.md` lines 3–5 and 59; note §7 (no link to the record)
- **Quote**: "The log itself is not kept (scratch); `lake build` in `lean/` of the public repository reproduces it."
- **Stated label**: bookkeeping
- **Evidence present**: the record; the public checkout's `lean/.lake/lake-build-logs/` (read-only)
- **Actual label**: bookkeeping, internally consistent
- **Verdict**: CLARIFY (non-blocking)
- **Reason**: consistent: the five SHA-256 values equal the digests of the five files in both trees (hashed); the 41 names and their line numbers equal the `#print axioms` lines of `HornIndepAudit.lean` (compared by program); the same 41 names in the same order appear in the saved log `lean/.lake/lake-build-logs/74264-1797818666298895000.log` of the public checkout, which ends "Build completed successfully (18467 jobs)." and "lake-build: lake build exited 0", and contains no "sorry" and no "warning". Three small points: (1) the saved logs are kept in that checkout under `.lake/lake-build-logs/` (untracked), so "not kept" is inaccurate; (2) in that log the HornIndep modules are "Replayed" (compiled output replayed from the 2026-12-19 build whose trace matches the sources), not recompiled in that run, and the record does not say so (the fresh compile of this audit closes the gap, see below); (3) the note's §7 does not mention the record or a command that reproduces the Lean check.
- **Path forward**: optional: one clause in the record ("the modules were replayed from cache; the logs are in `lean/.lake/lake-build-logs/`"), and in §7 a pointer to the record plus `lake build` in `lean/`.

### F10: "(restriction 6 fails for Theorem B)" (new, blocking)
- **Pass**: negative
- **Location**: line 407
- **Quote**: "and restriction 6 and the alternation of the sides along a path for Theorem A only (restriction 6 fails for Theorem B)"
- **Stated label**: PROVEN (Lean) description carrying a pen-and-paper remark
- **Evidence present**: Proposition 2.2's second example (pen-and-paper); Lean has `outer_in_one_triple` for `Paths` only
- **Actual label**: PROVEN (pen-and-paper), Proposition 2.2, as "need not hold"
- **Verdict**: CLARIFY (**blocking**, same pattern as pass-1 F2: a universal that is false on one reading; it is also a pen-and-paper remark inside a sentence about what Lean proves)
- **Reason**: restriction 6 fails for some Theorem B instances (a vertex with two leaving arcs) and holds for others (a graph with one edge: the single triple contains a_u once). Read universally, "fails for Theorem B" is false; read as "need not hold", it is Proposition 2.2. The sentence is in the paragraph that F6 already sends back, so the fix costs one clause.
- **Path forward**: "(restriction 6 need not hold for Theorem B, Proposition 2.2)", or move the parenthesis out of the Lean sentence.

### F11: Karp parenthesis and two small pinpoints (new, non-blocking)
- **Pass**: negative
- **Location**: lines 106–114
- **Quote**: ""NP-complete" has its usual meaning: in NP, and every language in NP reduces to it by a polynomial-time reduction (Karp [1], Definition 3, p. 88)."
- **Stated label**: cited input
- **Evidence present**: scan p. 88 (Definition 3 defines "L is reducible to M", not NP-completeness), p. 93 (Definition 5 completeness for languages; Definition 6 extends it to problems over other countable domains such as graph-and-integer inputs)
- **Actual label**: cited input
- **Verdict**: CLARIFY (non-blocking)
- **Reason**: (1) the parenthesis attaches to the reduction notion; it reads as if Definition 3 defined NP-complete. (2) Karp's "CLIQUE is complete" is a statement about a problem over a domain other than Σ*, which Definition 6 (same page 93) covers; the note cites Definition 5 only. (3) "the composition of two polynomial-time reductions is a polynomial-time reduction" has no proof or pinpoint; it holds (functions in Π compose, with the sum of a polynomial and a composed polynomial bounding the time), and I did not find it stated on the pages viewed (pp. 88–94).
- **Path forward**: "(Karp [1], Definition 3, p. 88, for the reduction)"; "Definitions 5 and 6, p. 93"; "(the running times compose)".

### F12: cells in §9 that are not one of the five labels (new, non-blocking)
- **Pass**: negative
- **Location**: lines 444, 456; §0 lines 52–59
- **Quote**: "bookkeeping: interpretation and provenance of the source list, no mathematical claim" and "not formalized"; §0: "The readings of "support terminal" and "support component" enlarge the class beyond the literal one … The readings of "alternating" and of restriction 8 do not enlarge the class."
- **Stated label**: bookkeeping; not formalized
- **Evidence present**: project rule: "A record that makes no mathematical claim is bookkeeping"
- **Actual label**: bookkeeping; scope statement
- **Verdict**: CLARIFY (non-blocking)
- **Reason**: 15 of the 17 table rows carry one label each, drawn from PROVEN (pen-and-paper), PROVEN (Lean), PROVEN (cited), EMPIRICALLY VERIFIED; none carries two. The row "not formalized" states an absence, and its items are labelled in their own rows. The row "Readings of the restrictions (§0)" is bookkeeping under the project rule, but §0 lines 56–59 contain class-inclusion remarks about how the note's readings compare with the source's literal wording. Those depend on the source text, which is not published here, so they cannot receive PROVEN; they are interpretation. Nothing in the proofs uses them.
- **Path forward**: none required; if the author wants no doubt, add "(interpretation of the source)" to line 56.

## Lean paragraph: statement-to-declaration map (note lines 400–410)

Each item of the paragraph, matched to the declaration whose statement I read in the source. "Printed" = has a `#print axioms` line in `HornIndepAudit.lean`; "used" = in the dependency closure of the 41 printed declarations (computed).

| Item in the paragraph | Declaration(s) | Printed or used |
|---|---|---|
| Δ = α(G), both halves, §3.1 and §3.2 | `Paths.delta_eq`, `ThreeVertex.delta_eq` (from `Blocks.lower`, `Blocks.upper`) | printed |
| `Value k` for natural k has the truth value of "G has k independent vertices" | `Blocks.value_iff_exists_indepSet`, `Paths.…`, `ThreeVertex.…` | printed |
| orientations exist; slot maps exist (A) | `exists_orientation`, `Paths.exists_slots` | printed |
| restriction 2 (both) | `Paths.support_degree_two`, `ThreeVertex.support_degree_two` | printed |
| restriction 4 (both) | `Paths.outer_eq_empty`, `ThreeVertex.outer_eq_empty` (generic `Blocks.outer_eq_empty`) | **neither** |
| restriction 5 (both) | `Paths.head_in_one_triple`, `ThreeVertex.head_in_one_triple` | printed |
| restriction 7 (both) | `Paths.pair_in_one_triple`, `ThreeVertex.pair_in_one_triple` | printed |
| typing (both) | `Paths.wellTyped`, `ThreeVertex.wellTyped` | printed |
| restriction 6 and alternation (A only) | `Paths.outer_in_one_triple`, `Paths.side_alternates` | printed |
| restrictions 1 and 3, block-local | `Paths.mem_support`, `ThreeVertex.mem_support` (neighbour sets); `Paths.block_deficiency`, `ThreeVertex.block_deficiency`, `Blocks.Owners.block_deficiency` | printed (the generic form used) |
| restriction 8 for the explicit M | `Blocks.Owners.restriction_eight` (generic, for `ow.matching`) | used (by the printed `restriction_eight_exists`); instance forms `Paths.restriction_eight`, `ThreeVertex.restriction_eight`: **no print line** |
| M is a maximum support matching | `Blocks.Owners.isMaximumMatching` | printed; instance forms `Paths.matching_isMaximum`, `ThreeVertex.matching_isMaximum`: **no print line** |
| cardinalities, §3.1 (4m + n, 4m, 8m, m) | `Paths.card_outer`, `card_sup`, `card_support`, `card_triple`, `card_arcs` | printed |
| cardinalities, §3.2 (2n; n + m terminals; 2n; m) | `ThreeVertex.card_support`, `card_triple` printed; `ThreeVertex.card_outer`, `ThreeVertex.card_terminals` | **neither** for the last two |

Note that the printed `Blocks.Owners.restriction_eight_exists` and the instance forms `Paths.restriction_eight_exists`, `ThreeVertex.restriction_eight_exists` state "for some maximum support matching M, some minimum cover has no paid terminal" (the existential form of §2). The statement for the explicit matching M of §3 is `Blocks.Owners.restriction_eight`, which is used but not printed.

## Weasel words

Whitespace-normalised scan of the target (placeholder paragraph excluded), whole words, two lists. (1) The words that the project rule `math-projects/CLAUDE.md` bans in explanations of proofs (the family of words for sameness of two statements, the prose abbreviation of the biconditional, and the phrases that state a biconditional in words), together with the two reserved phrases for premises: none occurs. This report avoids them too. (2) The skill's weasel list and near-synonyms (`clearly`, `obviously`, `trivial`, `trivially`, `it follows`, `one can show`, `WLOG`, `without loss of generality`, `similarly`, `should`, `likely`, `presumably`, `essentially`, `basically`, `roughly`, `approximately`, `standard`, `well-known`, `easily`, `straightforward`, `routine`, `can be shown`, `by symmetry`, `analogously`, `likewise`, `generally`, `typically`, `probably`, `perhaps`, `seems`, `appears`, `suggests`, `believe`, `expect`): none occurs in the target; the words of list (2) occur in this report only in this enumeration. Hits on near-synonyms: "The same argument" (line 368, Theorem B proof, names which lemmas replace which; unchanged since the audited note), "immediate" (line 246, with its reason in the same sentence), "natural" (lines 52, 404, 455: a quoted word of the source and "natural number"). The pass-1 phrase "in the same way" (old line 138) is gone.

## Scope conflation

- Lean (PROVEN (Lean), finite content) and pen-and-paper rows are separate (lines 455 and 456, and the pen-and-paper rows). The only conflation is F6: restriction 4, two counts and four instance-level forms are listed in the row that says "the 41 declarations printed", and F10: a pen-and-paper remark sits inside the Lean sentence.
- The finite check (EMPIRICALLY VERIFIED) is stated not to enter the proof (line 393) and has its own row.
- The cited inputs (Clique from [1]; [3]) are labelled as cited and the second is marked not used.

## Lean sorry graph

Empty. Textual scan of the five files for `sorry`, `admit`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `axiom`, `opaque`: no occurrences. Fresh compile: no warning text. The 41 printed declarations list only the three core axioms (reproduced). The nine claimed declarations outside the closure of the 41 (named in F6) and `Blocks.Owners.restriction_eight`, `Paths.support_terminal_not_triple`, `ThreeVertex.head_not_support` also list only those three (printed in this audit). I did not print the axioms of the remaining 27 generated theorems and the other three unclaimed ones; the compile shows no `sorry` warning for any of them.

## Underclaims

None of substance. The note could say that the Lean `HC`/`Value` formulation has `k : ℕ`, which is the case in which the IS reduction is stated; it now says "for a natural number k".

## Strengthen candidates

None.

## Label drift

No stronger label than in pass 1 without new evidence: the new rows ("W is a cover …", "Counts …") are PROVEN (pen-and-paper) with the reasons added in the text; the [3] row is now PROVEN (cited from [3]), backed by the library chunk "Reduction 2 (MaxIS ≤P HornMaxSAT) … For any (u, v) ∈ E, add a hard clause (¬x_u ∨ ¬x_v). For each u ∈ V, add a soft clause (x_u)." The Lean row is longer (adds `Value k`, existence, restriction 6 and alternation for A, restriction 2 for both); each added item has a declaration (F6 aside).

## Required before CERTIFIED

1. **F6 (blocking)**: either add `#print axioms` lines to `HornIndepAudit.lean` for the nine declarations named in F6 (at least the five without a printed or used carrier) and rebuild with the pins and the record updated, or reword lines 411–412 and the table row at 455 as in F6 (b), naming restriction 4 (`Blocks`, `Paths`, `ThreeVertex`), the Theorem B counts (`ThreeVertex.card_outer`, `ThreeVertex.card_terminals`) and the four instance-level forms as having no print line.
2. **F10 (blocking, same paragraph)**: "(restriction 6 need not hold for Theorem B, Proposition 2.2)" or move the parenthesis out of the Lean sentence.

Non-blocking, take or leave: F8 (identify the 46 graphs), F9 (record and link), F11 (three Karp wording points), F12 (cells outside the five labels). The `{{NEEDS_UPDATE}}` paragraph must be replaced after the edits and was not audited.

## What was run

All commands read-only on both worktrees (the source repository and the public checkout); outputs went to the session scratch directory, which was deleted at the end. All tests below are EMPIRICALLY VERIFIED with the scope stated and are not proofs.

- **Pins.** `shasum -a 256`: target `22c46225…62cf4` before and after; old note `a957d964…e09a` and checker `293136d9…3fb0` unchanged; Lean files (identical in both trees and equal to the build record): Core `f6e063eb…5541`, Matching `c9b4e817…9575`, ThreeVertex `e3118025…ca19`, Paths `4fca83cb…79e0`, Audit `161d3956…6544`. `git log`: the five files last changed in `d1d8e2bd1`. Public `main` is `681ef69`, working tree clean.
- **Diff.** `git diff 7ea714e54 77b74c26f -- <note>` read in full; the whole revised note read in full (lines 1 to 479).
- **Karp scan** (a scanned copy of the paper, PDF page n is paper page 84 + n): viewed PDF pages 4–10 again (pp. 88 to 94). Definition 3, Theorem 2 (Cook), Definition 5, Definition 6, Main Theorem item 3 as quoted in F3 and F11.
- **Library** (the project's document library): `horn-maxsat-epia17-published` "Volume 10423", "p. 681-694"; arXiv v1 chunk "Reduction 2 (MaxIS ≤P HornMaxSAT)".
- **Lean, no `lake`:**
  - Read the build record, compared its 41 names and line numbers with the audit file by program (equal), and with the public checkout's saved log `.lake/lake-build-logs/74264-…log` (41 records for `HornIndepAudit`, 80 in all with `TauHornAudit`; "Build completed successfully (18467 jobs)"; exit 0; zero "sorry"/"warning").
  - Recompiled the five modules from the source files in dependency order with `~/.elan/toolchains/leanprover--lean4---v4.37.0/bin/lean -R lean -o <scratch>.olean`, `LEAN_PATH` = scratch output directory first, then the public checkout's package build directories (Mathlib at the revision in its manifest, `b19a33db`, oleans not re-verified). Result: all five exit 0, no output except the 41 axiom lines of `HornIndepAudit`, each `[propext, Classical.choice, Quot.sound]`, same names and order as the record.
  - A meta-program over the compiled modules: all 130 theorems named under `ModularSchur.HornIndep` (non-internal names) split by the transitive closure of `ConstantInfo.getUsedConstantsAsSet` from the 41 printed declarations: 90 inside, 40 outside (27 generated, 4 unclaimed, 9 claimed: listed in F6). `#print axioms` on those nine and on `Blocks.Owners.restriction_eight`, `Paths.support_terminal_not_triple`, `ThreeVertex.head_not_support`: core axioms only. Inside the closure, for example: `Blocks.Owners.restriction_eight`, `Paths.value_iff`, `ThreeVertex.value_iff`, `Blocks.card_outer`, `Blocks.card_triple`.
  - Not covered: the 18467-job library build, the `TauHorn*` modules, and the Mathlib oleans themselves.
- **Python** (`uv run --no-project --with scipy --with numpy python -I`; exact MILP solver `scipy.optimize.milp`, independent of the author's RC2 solver, written from the note's text):
  - Solver validation: 600 random instances (up to 13 vertices), MILP minimum cover against subset enumeration and against the Remark 1.1 integer program: 0 disagreements.
  - Main sweep: all 52 isomorphism classes of graphs with 1–5 vertices, 4 random orientations and slot maps each, constructions A and B: 416 instances. Δ = α(G) 416 of 416; threshold map for every k from 0 to n + 3, against a separate exhaustive independent-set search: 3,512 of 3,512; W is a cover and 0 ≤ Δ ≤ |W|: 416 of 416; counts of §3.1 and §3.2 (including per-path 2D_v + 1, 2D_v, 4D_v): 416 of 416; literal reading violated for every instance from a graph with an edge (construction A: 188 of 188, 47 graphs with an edge × 4 orientations; both constructions, one instance per graph: 94 of 94, restrictions 1, 2 (every-terminal reading) and 3 all violated) and satisfied for every edgeless instance (A: 20 of 20; both constructions: 10 of 10).
  - Restriction 8 for the explicit M (M a maximum support matching, owners distinct): 104 of 104.
  - Theorem B class check (the Lemma 2.1 paragraph) against a definition-level check: 1,188 instances, 315 in the class, 873 outside, 0 disagreements; Proposition 2.2 examples: K₂ in construction A gives two components of 5 vertices (not in the Theorem B class); arcs u → v, u → v′ in construction B are in the class with a_u in two triples.
  - Not re-run: the project checker `check_horn_np_reduction.py` (unchanged since pass 1, which printed PASS twice with every §7 number matching; the only §7 change is the "46" clause). The pass-1 hand re-derivations of §§3.3 to 6 stand because those sections are byte-identical.
- **Scans.** Banned and weasel words as in "Weasel words", on text normalised to single spaces with the placeholder paragraph excluded; sweep of the note for "integer", "every instance", "any instance", "for every", "exactly", "all these", "all declarations".
